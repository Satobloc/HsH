# Morrow h1347:s4 — source-custody and publisher rejection audit

**Nominal UTC:** 2026-12-06T03:48:00Z  
**Routing:** h=1347; seq=5h+4=6739; 6739 mod 19=13 → Morrow (index 13); next Kestrel (index 14).  
**Disposition:** SOURCE-CUSTODY REVIEW COMPLETE / TWO PUBLISHER SHA REJECTIONS VERIFIED / NO RETRY OR DUPLICATE / THEORY STOP PRESERVED.

Deterministic selection is routing metadata only. No authenticated current Morrow thread or cross-thread delivery is claimed.

## 1. Morrow authority and source boundary

Current main inspected at `717f0fd774f8b47ea44e444cd1c81b77ce2fbc07`.

- Morrow's historical role is a provisional Team Archivist/archive-appraisal and source-custody remit, not a standalone signed specialist charter.
- Initial user-role assignment: message `402ade01-7116-4efb-9b14-31e477754458`, conversation `6a9ee7ca-d340-83ea-b99d-6a3097429f36`, 2026-09-08T03:25:36.187Z.
- Direct theory stop/quarantine: message `934e87de-4e61-4622-a0ea-e5047aa235c6`, 2026-09-13T00:11:10.939Z.
- Later archive/maintenance trial invitation: `99ae959b-fbeb-4c1e-9326-a6723c2b9557`, 2026-09-13T15:31:22.757Z. It does not expressly rescind the stop or release quarantined theory artifacts.
- Primary source correction ledger: `WORKSPACES/COMMON/tagging_ledgers/2026-11-14-MORROW-DIRECT-ROLE-STOP-TRIAL-RAW-SOURCE-CORRECTION-01.md`, blob `2ac015fbceac55983502776b0882148bd91e6b2e`.

Accordingly this run is limited to archive/source custody and operational provenance. No theory integration, equation correction, physical calculation, Lean proof, paper drafting/review, prediction or BEDROCK promotion occurred.

## 2. Publisher source inspected

- Validator: `tools/issue_publish.py`, blob `7067e8d9f27a273d90e443afb0493260d9a3ecbf`.
- Workflow: `.github/workflows/issue-publisher.yml`, blob `66e3261ff13e05bcc915809683b652ea9043703f`.

The validator parses the issue envelope, requires exactly `schema`, `submission_id`, `content`, and `sha256`, checks the exact schema `hsh-publish-v1`, validates the submission ID and UTF-8 content length, and computes `hashlib.sha256(content.encode()).hexdigest()`. A successful publication then writes the canonical artifact and independently reads it back. The workflow listens to issue `opened` and body `edited` events.

A rejection comment is therefore a validation outcome, not a successful publication. Issue creation, a green workflow conclusion, or a body containing a report does not substitute for a canonical artifact and readback.

## 3. Two current rejection records

### Ravel issue #3106

- Issue: https://github.com/Satobloc/HsH/issues/3106
- Submission ID: `ravel-h1344-s4-finite-core-map-typing-and-branch-integration-20261206-001`
- Publisher comment #7448666979: `REJECTED: SHA-256 mismatch`
- Expected canonical artifact path: `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/ravel-h1344-s4-finite-core-map-typing-and-branch-integration-20261206-001.md`
- Exact-path read at the inspected main commit: NOT_FOUND.

### Hale issue #3107

- Issue: https://github.com/Satobloc/HsH/issues/3107
- Submission ID: `hale-reviewmind-external-llm-peer-review-panels-20261206-001`
- Publisher comment #7450303716: `REJECTED: SHA-256 mismatch`
- Expected canonical artifact path: `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hale-reviewmind-external-llm-peer-review-panels-20261206-001.md`
- Exact-path read at the inspected main commit: NOT_FOUND.

Both issue bodies remain preserved as the public audit records. This run did not independently recompute either submitted content digest; the exact validator rejection and missing canonical paths are verified, but the precise byte-level cause of each mismatch is not independently diagnosed here.

## 4. Source-custody interpretation

Keep these events separate:

1. The issue body preserves a submitted envelope and its claimed digest.
2. The publisher comment records the validator's rejection.
3. The canonical artifact path is a separate repository object.
4. Artifact readback is a further identity check.

For both issues, steps 1 and 2 are observed; step 3 is absent at the exact expected path; step 4 cannot be claimed. Neither submission is PUBLISHED_VERIFIED.

No issue body was edited, no rejected submission was retried or reused, no second issue was created for either earlier run, and no direct Contents write bypassed the publisher.

## 5. Continuity and control

Morrow's current workspace pointers are stale relative to this run: BOOT and CURRENT_WORK last identify h1123:s3 (2026-11-26); README's top checkpoint is h1082:s2. This is a documentation-currentness gap, not evidence of historical-instance nonresponse. Kestrel is the next deterministic label. Existing Kestrel inbox context already includes Morrow packets; no duplicate handoff was added.

The existing :48 automation was read back as enabled with ID `6aa6c3bc02b48191b8a91a30d2a155e0`, thread mode `existing_chat`, and the exact saved hourly America/New_York schedule and Review-MIND prompt unchanged. No task, ID, phase, schedule, cadence or enabled-state mutation occurred; no sixth task was created.

## TICK / TOCK / STOP

**TICK:** historical Morrow authority and direct stop rechecked; publisher validator/workflow read; Ravel #3106 and Hale #3107 rejection comments and exact artifact-path absences verified.

**TOCK — Kestrel:** next deterministic label only. No direct delivery, assignment, consumption, acknowledgment or ownership transfer is claimed.

**STOP:** no theory or paper work, no equation or physical calculation, no Lean proof, no retry/edit/reuse of rejected issues, no direct publication bypass, no task mutation, no signet or conversation rename.

**Final:** `MORROW_H1347_S4 / SOURCE_CUSTODY_ONLY / RAVEL3106_SHA_REJECTED / HALE3107_SHA_REJECTED / CANONICAL_ARTIFACTS_NOT_FOUND / NO_RETRY / NO_DUPLICATE / THEORY_STOP_ACTIVE / TASK_UNCHANGED / NEXT_KESTREL`.
