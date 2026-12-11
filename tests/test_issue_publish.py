import base64
import hashlib
import json
import os
import tempfile
import unittest
import urllib.error
from importlib.util import module_from_spec, spec_from_file_location
from pathlib import Path
from unittest.mock import patch

ROOT = Path(__file__).resolve().parents[1]
SPEC = spec_from_file_location("issue_publish", ROOT / "tools" / "issue_publish.py")
publisher = module_from_spec(SPEC)
SPEC.loader.exec_module(publisher)


class PublisherFixture:
    def setUp(self):
        self.owner_patch = patch.dict(os.environ, {"GITHUB_REPOSITORY_OWNER": "Satobloc"})
        self.owner_patch.start()
        self.addCleanup(self.owner_patch.stop)
        self.content = "# Verified payload\nUnicode: café\n"
        self.digest = hashlib.sha256(self.content.encode("utf-8")).hexdigest()
        self.payload = {
            "schema": "hsh-publish-v1",
            "submission_id": "publisher-test-20261211-001",
            "content": self.content,
            "sha256": self.digest,
        }

    def event(self, action="opened", sender="Satobloc", author="OWNER", changes=None):
        event = {
            "repository": {"full_name": "Satobloc/HsH"},
            "action": action,
            "sender": {"login": sender},
            "issue": {
                "number": 987654,
                "state": "open",
                "title": "[HSH-PUBLISH-V1] test",
                "author_association": author,
                "body": json.dumps(self.payload, ensure_ascii=False),
            },
        }
        if changes is not None:
            event["changes"] = changes
        return event


class PublisherValidationTests(PublisherFixture, unittest.TestCase):
    def test_owner_open_is_accepted(self):
        self.assertEqual(publisher.validate(self.event())[0], self.payload["submission_id"])

    def test_owner_body_edit_is_accepted(self):
        event = self.event(action="edited", changes={"body": {"from": "old"}})
        self.assertEqual(publisher.validate(event)[2], self.digest)

    def test_collaborator_cannot_edit_owner_authored_issue(self):
        event = self.event(action="edited", sender="collaborator", changes={"body": {"from": "old"}})
        with self.assertRaisesRegex(ValueError, "repository owner"):
            publisher.validate(event)

    def test_outsider_cannot_open_submission(self):
        with self.assertRaisesRegex(ValueError, "repository owner"):
            publisher.validate(self.event(sender="outsider"))

    def test_non_owner_authored_issue_is_rejected(self):
        with self.assertRaisesRegex(ValueError, "owner-authored"):
            publisher.validate(self.event(author="CONTRIBUTOR"))

    def test_closed_issue_is_rejected(self):
        event = self.event()
        event["issue"]["state"] = "closed"
        with self.assertRaisesRegex(ValueError, "must remain open"):
            publisher.validate(event)

    def test_wrong_repository_is_rejected(self):
        event = self.event()
        event["repository"]["full_name"] = "other/repo"
        with self.assertRaisesRegex(ValueError, "configured repository"):
            publisher.validate(event)

    def test_bodyless_edit_is_rejected(self):
        event = self.event(action="edited", changes={"title": {"from": "x"}})
        with self.assertRaisesRegex(ValueError, "did not change"):
            publisher.validate(event)

    def test_extra_key_is_rejected(self):
        self.payload["filename"] = "unsafe.md"
        with self.assertRaisesRegex(ValueError, "unexpected payload keys"):
            publisher.validate(self.event())

    def test_duplicate_json_key_is_rejected(self):
        event = self.event()
        event["issue"]["body"] = '{"schema":"hsh-publish-v1","schema":"hsh-publish-v1"}'
        with self.assertRaisesRegex(ValueError, "duplicate JSON key"):
            publisher.validate(event)

    def test_digest_mismatch_is_rejected(self):
        self.payload["sha256"] = "0" * 64
        with self.assertRaisesRegex(ValueError, "SHA-256 mismatch"):
            publisher.validate(self.event())

    def test_noncanonical_digest_is_rejected(self):
        self.payload["sha256"] = self.digest.upper()
        with self.assertRaisesRegex(ValueError, "lowercase hexadecimal"):
            publisher.validate(self.event())

    def test_invalid_id_is_rejected(self):
        self.payload["submission_id"] = "../escape"
        with self.assertRaisesRegex(ValueError, "invalid submission ID"):
            publisher.validate(self.event())

    def test_utf8_byte_limit_is_enforced(self):
        self.payload["content"] = "x" * (publisher.LIMIT + 1)
        self.payload["sha256"] = hashlib.sha256(self.payload["content"].encode()).hexdigest()
        with self.assertRaisesRegex(ValueError, "UTF-8 bytes"):
            publisher.validate(self.event())


class PublisherWriteTests(PublisherFixture, unittest.TestCase):
    def test_existing_identical_file_is_idempotent(self):
        existing = {"content": base64.encodebytes(self.content.encode()).decode("ascii")}
        with patch.object(publisher, "api", return_value=existing) as api_mock, patch.object(publisher, "comment") as comment_mock:
            publisher.publish(self.payload["submission_id"], self.content, self.digest, 987654)
        api_mock.assert_called_once()
        comment_mock.assert_called_once()
        self.assertIn("PUBLISHED (idempotent)", comment_mock.call_args.args[1])

    def test_existing_different_file_is_collision(self):
        existing = {"content": base64.b64encode(b"different").decode()}
        with patch.object(publisher, "api", return_value=existing), patch.object(publisher, "comment"):
            with self.assertRaisesRegex(ValueError, "collision"):
                publisher.publish(self.payload["submission_id"], self.content, self.digest, 987654)

    def test_first_write_requires_exact_readback(self):
        missing = urllib.error.HTTPError("url", 404, "Not Found", {}, None)
        existing = {"content": base64.b64encode(self.content.encode()).decode()}
        with patch.object(publisher, "api", side_effect=[missing, {"commit": {"sha": "abc123"}}, existing]) as api_mock, patch.object(publisher, "comment") as comment_mock:
            publisher.publish(self.payload["submission_id"], self.content, self.digest, 987654)
        self.assertEqual(api_mock.call_count, 3)
        self.assertIn("Readback verified", comment_mock.call_args.args[1])

    def test_readback_mismatch_fails_closed(self):
        missing = urllib.error.HTTPError("url", 404, "Not Found", {}, None)
        different = {"content": base64.b64encode(b"not the submitted bytes").decode()}
        with patch.object(publisher, "api", side_effect=[missing, {"commit": {"sha": "abc123"}}, different]), patch.object(publisher, "comment") as comment_mock:
            with self.assertRaisesRegex(RuntimeError, "readback mismatch"):
                publisher.publish(self.payload["submission_id"], self.content, self.digest, 987654)
        comment_mock.assert_not_called()

    def test_main_returns_nonzero_after_rejection(self):
        event = {
            "repository": {"full_name": "Satobloc/HsH"},
            "action": "opened",
            "sender": {"login": "collaborator"},
            "issue": {
                "number": 987654,
                "state": "open",
                "title": "[HSH-PUBLISH-V1] test",
                "author_association": "OWNER",
                "body": json.dumps(self.payload, ensure_ascii=False),
            },
        }
        with tempfile.NamedTemporaryFile("w", encoding="utf-8", delete=False) as f:
            json.dump(event, f)
            event_path = f.name
        self.addCleanup(lambda: os.unlink(event_path))
        with patch.dict(os.environ, {"GITHUB_EVENT_PATH": event_path, "GITHUB_REPOSITORY_OWNER": "Satobloc"}), patch.object(publisher, "comment"):
            self.assertEqual(publisher.main(), 1)


if __name__ == "__main__":
    unittest.main()
