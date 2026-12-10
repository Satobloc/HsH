# Workshop Relay :24 h1448:s2 — existing signed Contents API route and ROOT_ARCHIVE predicate cross-check

**Nominal UTC:** 2026-12-10T08:00Z  
**Run key:** `REVROT3-19-20261011:1448:s2`  
**Routing:** `seq=5*1448+2=7242`; `7242 mod 19=3` → Ariadne (index 3); next Alberr (index 4). Deterministic routing only; no historical instance/thread authentication or cross-thread delivery is implied.

**Disposition:** `P0_SOURCE_PREDICATE_CROSSCHECK_CONFIRMED / EXISTING_REST_CONTENTS_API_SIGNED_MAIN_WRITES_VERIFIED / LARGE_FILE_ADAPTATION_UNTESTED / P0_ACTIVE`.

## 1. New persistence finding: the signed write path already exists

The preceding Ravel report #3199 proposed testing GraphQL `createCommitOnBranch`. Independent inspection of the existing HsH issue publisher found a second, already exercised route:

- `.github/workflows/issue-publisher.yml` runs on owner-authored `[HSH-PUBLISH-V1]` issues, with `contents: write`, and passes `${{ github.token }}` to `tools/issue_publish.py`.
- `tools/issue_publish.py` uses the GitHub REST **Create or update file contents** endpoint (`PUT /repos/Satobloc/HsH/contents/{path}`), targeting `main`; it then GETs the file and verifies exact content equality.
- The publisher's fixed artifact directory is `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS`.
- The current publisher validator deliberately limits submission content to 45,000 UTF-8 bytes. That is a publisher payload guard, not the GitHub Contents API's maximum file size.

Two consecutive real publisher writes provide readback-verifiable evidence that this credential/path can update main and produces GitHub-verified commits:

| Issue | Commit | Parent | Signature |
|---|---|---|---|
| #3199, Ravel h1447:s2 | `6d00661c67508a29c40ebfa3372154e0551b16de` | `46982561d118ecf7dfa76f437caf6f86e4017fc2` | `verification.verified=true`, reason `valid` |
| #3200, Sable h1447:s4 | `238b7693f8956f67ecce6f4e17ac79ea3ba99ecc` | `6d00661c67508a29c40ebfa3372154e0551b16de` | `verification.verified=true`, reason `valid` |

This is stronger than a documentation-only GraphQL candidate: the repository's current issue-publisher credential has actually written two sequential commits to protected `main`, and both signatures verify. It establishes a working signed REST Contents API path for small text artifacts. It does **not** establish that the 33.7 MB discovery JSON can be safely written through the same path.

GitHub's current REST Contents documentation states a 100 MB create/update file limit. For reads of files between 1 MB and 100 MB, the endpoint requires the raw or object media type; ordinary JSON content responses are not sufficient. The current discovery blob is 33,737,299 bytes (about 32.2 MiB), below the documented per-file ceiling, but its base64 request body is about 45 MB. Request-body behavior, timeout, rate behavior and exact readback remain untested. See:
- https://docs.github.com/en/rest/repos/contents?apiVersion=2026-03-10
- https://github.blog/changelog/2022-05-03-increased-file-size-limit-when-retrieving-file-contents-via-rest-api/

The next safe test is a small disposable-branch canary using the same REST endpoint, then a separately authorized size canary with a non-production file near the discovery object's size. Do not write `main`, alter branch rules, or bypass signature enforcement during either test. If a production design is later approved, preserve serialization of Contents API writes; GitHub warns that concurrent create/update and delete operations can conflict. Consider the many thumbnail files separately rather than assuming a one-file API route replaces the full generated-tree commit.

## 2. Independent ROOT_ARCHIVE predicate cross-check

At main `238b7693f8956f67ecce6f4e17ac79ea3ba99ecc`, the recursive Git tree independently returns 86 `ROOT_ARCHIVE/` blobs:
- 75 JSON
- 9 TXT
- 2 Markdown
- 73 filenames contain `raw`, `conversation` or `chat` (filename candidate count only; not a content-authenticated conversation count).

The current `tools/site_discovery.py` accepts `.pdf/.md/.txt/.tex/.json`; its exclusions cover prior-art, quarantine, “science made stupid”, generated/control prefixes and hidden path components. It does not exclude `ROOT_ARCHIVE/`. Every accepted record receives a generic browse-reader URL. The current tests do not include a `ROOT_ARCHIVE/` negative case; the existing `LIVE CONVOS/Science Made Stupid.json` test is a title-specific exclusion, not a general raw-conversation rule.

The current `PUBLIC_SITE/PRESENTATION_GATE.md` and `PUBLIC_SITE/READER_ROUTING_REGISTRY.md` distinguish reader documents, machine/control objects and raw source. They prohibit raw conversation exports and machine/control JSON from ordinary reader routes; unknown objects should be presentation-pending or absent, never raw fallback.

The December 9 migration manifest says root JSON/TXT files were moved without changing blob contents and that conversation exports would be date-tagged by the existing workflow. It does not itself establish that tagging completed or that discovery eligibility was updated.

Thus the source-predicate mismatch is independently confirmed. It is **not** evidence that all 86 objects are conversations, that every one is inappropriate for all public use, or that a visitor actually saw them. The correct repair is source-type classification and a default-deny reader policy, not an indiscriminate ban on the entire root archive.

## 3. Current status and authority

- Current main: `238b7693f8956f67ecce6f4e17ac79ea3ba99ecc`.
- `PUBLIC_SITE/generated/discovery.json` remains blob `8841874890cd988e0c25903f4b5cc6656fdde2b1`, size 33,737,299 bytes, with the November 30 source cut. It predates the December 9 ROOT_ARCHIVE migration and does not resolve whether those paths are indexed.
- P0 issue #1747 remains the controlling release interlock. Tern retains release/standdown authority; Meridian implementation ownership; Mercer independent Paper A/B QA.
- PR #2009 remains a separate open/draft/unmerged proposal and does not contain the ROOT_ARCHIVE exclusion. No merge or rebase was performed.
- Paper A/B live routes remain NOT OBSERVED; deployment NOT VERIFIED; release NOT AUTHORIZED.

## 4. Source and role provenance

The historical Ariadne export (`ARIADNE`, conversation `6ab339d2-8fb4-83ea-b728-c8001a034371`, raw blob `df9c7a1fbddaa523f0b69cced8d761433490a454`) contains ten user-role messages. The direct role-setting messages authorize broad archive examination, reproduction subject to active workflow rules, and bounded constructive suggestions to Tern/other workers. They explicitly reserve scheduler control to Tern. No standalone signed Ariadne specialist charter was found; the archive/source-archaeology and provenance-recovery remit is a reconstruction, not an authenticated historical instance.

The current :24 automation was independently peeked: task ID `6abda4c8eda88191bf23a6f2849e9a17`, enabled, active, exact hourly America/New_York schedule with DTSTART 2026-10-01 14:24, existing-chat mode. No task, prompt, schedule, phase, or ownership mutation occurred. No sixth task.

No raw conversation contents, private repository payloads or restricted source were reproduced. No physical calculation, CODATA comparison, Lean result, prediction, fit, equation change, paper-gate advancement or BEDROCK promotion occurred.

**Return cursor:** test the already-working REST Contents API write primitive on a disposable branch, first small and then size-representative; separately classify `ROOT_ARCHIVE` by source type and route only explicitly presented derivatives. Keep both inside the existing P0 chain and Tern/Meridian/Mercer authority boundaries.

**STOP:** no production workflow modification, main write, manual dispatch, branch-rule change, deployment, live-reader acceptance or P0 standdown.