#!/usr/bin/env python3
"""Publish one validated owner-authored issue payload to a fixed HsH directory."""
import base64
import hashlib
import json
import os
import re
import sys
import urllib.error
import urllib.request
from pathlib import Path

PREFIX = "[HSH-PUBLISH-V1]"
REPO = "Satobloc/HsH"
ROOT = "WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS"
LIMIT = 45000
PAYLOAD_KEYS = {"schema", "submission_id", "content", "sha256"}
ID_PATTERN = re.compile(r"[A-Za-z0-9][A-Za-z0-9._-]{0,79}\Z")
SHA256_PATTERN = re.compile(r"[0-9a-f]{64}\Z")


def api(method, path, payload=None):
    request = urllib.request.Request(
        "https://api.github.com" + path,
        data=json.dumps(payload).encode("utf-8") if payload is not None else None,
        method=method,
        headers={
            "Accept": "application/vnd.github+json",
            "Authorization": "Bearer " + os.environ["GITHUB_TOKEN"],
            "X-GitHub-Api-Version": "2022-11-28",
            "User-Agent": "hsh-issue-publisher-v1",
        },
    )
    with urllib.request.urlopen(request, timeout=30) as response:
        data = response.read()
        return json.loads(data) if data else {}


def comment(number, body):
    api("POST", f"/repos/{REPO}/issues/{number}/comments", {"body": body})


def _unique_object(pairs):
    result = {}
    for key, value in pairs:
        if key in result:
            raise ValueError(f"duplicate JSON key: {key}")
        result[key] = value
    return result


def validate(event):
    if event.get("repository", {}).get("full_name") != REPO:
        raise ValueError("publisher event is not from the configured repository")
    action = event.get("action")
    if action not in {"opened", "edited"}:
        raise ValueError("unsupported issue event")
    if action == "edited" and "body" not in event.get("changes", {}):
        raise ValueError("edited event did not change the issue body")

    owner = os.environ.get("GITHUB_REPOSITORY_OWNER", "")
    sender = event.get("sender", {}).get("login", "")
    if not owner or sender.casefold() != owner.casefold():
        raise ValueError("only the repository owner may submit or edit a publisher payload")

    issue = event.get("issue") or {}
    if issue.get("state") != "open":
        raise ValueError("publisher issue must remain open")
    if issue.get("author_association") != "OWNER":
        raise ValueError("only an owner-authored issue is accepted")
    if not isinstance(issue.get("title"), str) or not issue["title"].startswith(PREFIX):
        raise ValueError("not a publisher issue")

    body = issue.get("body")
    if not isinstance(body, str) or not body:
        raise ValueError("issue body must contain the JSON envelope")
    payload = json.loads(body, object_pairs_hook=_unique_object)
    if not isinstance(payload, dict):
        raise ValueError("payload must be a JSON object")
    if set(payload) != PAYLOAD_KEYS:
        raise ValueError("unexpected payload keys")
    if payload["schema"] != "hsh-publish-v1":
        raise ValueError("invalid schema")

    submission_id = payload["submission_id"]
    if not isinstance(submission_id, str) or not ID_PATTERN.fullmatch(submission_id):
        raise ValueError("invalid submission ID")

    content = payload["content"]
    if not isinstance(content, str):
        raise ValueError("content must be a UTF-8 text string")
    try:
        content_bytes = content.encode("utf-8")
    except UnicodeError as exc:
        raise ValueError("content is not valid UTF-8 text") from exc
    if not 1 <= len(content_bytes) <= LIMIT:
        raise ValueError(f"content must contain 1..{LIMIT} UTF-8 bytes")

    declared_digest = payload["sha256"]
    if not isinstance(declared_digest, str) or not SHA256_PATTERN.fullmatch(declared_digest):
        raise ValueError("sha256 must be 64 lowercase hexadecimal characters")
    digest = hashlib.sha256(content_bytes).hexdigest()
    if declared_digest != digest:
        raise ValueError("SHA-256 mismatch")
    return submission_id, content, digest, issue["number"]


def decode_contents_api_content(value):
    if not isinstance(value, str):
        raise ValueError("GitHub Contents API returned missing base64 content")
    compact = "".join(value.split())
    try:
        return base64.b64decode(compact, validate=True)
    except ValueError as exc:
        raise ValueError("GitHub Contents API returned invalid base64 content") from exc


def publish(submission_id, content, digest, number):
    path = f"{ROOT}/{submission_id}.md"
    url = f"/repos/{REPO}/contents/{path}"
    content_bytes = content.encode("utf-8")
    try:
        existing = api("GET", url)
    except urllib.error.HTTPError as exc:
        if exc.code != 404:
            raise
        existing = None

    if existing is not None:
        existing_bytes = decode_contents_api_content(existing.get("content"))
        if existing_bytes != content_bytes:
            raise ValueError("submission ID collision; refusing overwrite")
        comment(number, f"PUBLISHED (idempotent): `{path}`, sha256 `{digest}`.")
        return

    response = api("PUT", url, {
        "message": f"Publish HsH submission {submission_id} from issue #{number}",
        "content": base64.b64encode(content_bytes).decode("ascii"),
        "branch": "main",
    })
    found = api("GET", url)
    found_bytes = decode_contents_api_content(found.get("content"))
    if found_bytes != content_bytes:
        raise RuntimeError("repository readback mismatch")
    readback_digest = hashlib.sha256(found_bytes).hexdigest()
    if readback_digest != digest:
        raise RuntimeError("repository readback digest mismatch")
    commit_sha = response.get("commit", {}).get("sha", "UNKNOWN")
    comment(number, f"PUBLISHED: `{path}`; commit `{commit_sha}`; sha256 `{digest}`. Readback verified.")


def main():
    event = json.loads(Path(os.environ["GITHUB_EVENT_PATH"]).read_text(encoding="utf-8"))
    issue = event.get("issue") or {}
    number = issue.get("number")
    try:
        submission_id, content, digest, number = validate(event)
        publish(submission_id, content, digest, number)
    except (ValueError, KeyError, TypeError, json.JSONDecodeError, UnicodeError) as exc:
        print("REJECTED:", exc, file=sys.stderr)
        if number is not None and isinstance(issue.get("title"), str) and issue["title"].startswith(PREFIX):
            comment(number, "REJECTED: " + str(exc))
        return 1
    return 0


if __name__ == "__main__":
    sys.exit(main())
