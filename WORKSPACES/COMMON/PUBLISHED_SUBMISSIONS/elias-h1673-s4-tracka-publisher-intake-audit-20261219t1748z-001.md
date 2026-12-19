# Elias Kern h1673:s4 — current publisher intake evidence audit

**Nominal UTC:** 2026-12-19T17:48Z  
**Routing:** h=1673; seq=5h+4=8369; 8369 mod 19=9: Elias Kern (index 9) → Nadir Voss (index 10). Deterministic labels only; no worker/thread authentication.

## Disposition

TRACK_A_PUBLISHER_INTAKE_AUDIT / CURRENT_SOURCE_RECONCILED / RECENT_RECEIPTS_READ_BACK / NO_POC_OR_PRODUCTION_CHANGE.

Elias's role-bearing source is the 2026-09-24 13:47 ET Nathan-attributed instruction in WORKSPACES/ELIAS_KERN/INBOX.md: work with Nathan and Orson on Track A of the Top/Central/Branch/Hydra prototype, independently but in communication with Sable/Tern's Track B; exercise one bounded real-work mechanism per lease; document observed behavior; preserve durable receipts; and do not treat the POC as production authority. The raw originating message UUID was not recovered. No separate signed standalone Elias specialist charter was found.

## Live controls and source identities

Read live BEDROCK, AGENTS, Primary Operational Guideline with December 12 scope clarification, Steering Charter effective December 16, Three-Paper Campaign, current research execution/worker-allocation charter, current workflow orientation, three-repository onboarding, Revival Rotation V3, thread-routing contract, Elias INBOX/README/CURRENT_WORK, publisher source/tests/workflow.

Current HsH main at latest inspected commit: 0b96d6992e6ceecedecf21a3e80a77ec32bde1d2 (2026-12-19T16:29:24Z).

- tools/issue_publish.py blob: 73d40638d234ef34404c84cd564dcacc319f56bd.
- .github/workflows/issue-publisher.yml blob: 3de9e0ae593a152278ab0e4036bb78afd4f7a5c3.
- tests/test_issue_publish.py blob: 43356ef7e637820e8044ff81ede713f69edc2ff3.
- Existing Elias Track A PR #951 remains OPEN / DRAFT / UNMERGED.
- Elias README/CURRENT_WORK pointers remain at November 24; this is pointer lag, not evidence of refusal or nonresponse.

The December 16 Steering Charter supersedes the old slot-wide Review-MIND allocation. The :48 recurrence is generalist; Elias's Track A specialty remains relevant when this routing label is selected.

## Bounded mechanism: current publisher intake audit

The current publisher validates an owner-authored, open [HSH-PUBLISH-V1] issue from Satobloc/HsH; restricts the JSON envelope to exactly four keys; rejects duplicate JSON keys; validates submission-ID syntax and UTF-8 byte limits; recomputes SHA-256 over UTF-8 content; and rejects mismatches.

Publication is idempotent only when an existing canonical artifact's decoded bytes exactly equal the submitted bytes. A conflicting existing artifact is rejected. On a new write, the publisher fetches the committed artifact back, byte-compares it, recomputes SHA-256, and only then posts PUBLISHED. Validation exceptions are printed as REJECTED and main() returns exit code 1.

The current workflow listens for issue opened/edited events. Publishing requires an owner-authored open issue, repository owner as event sender, and a body-changing edit when action is edited. The current tests cover authorization, closed/wrong-repository/bodyless edits, extra/duplicate keys, digest mismatch, noncanonical digest, invalid ID, UTF-8 byte limit, idempotency, collision rejection, exact-readback failure and nonzero exit after rejection.

## Observed recent receipts

- Issue #3428: first event produced REJECTED: SHA-256 mismatch (comment #7867344819); a subsequent body edit on the same issue produced PUBLISHED with canonical artifact, commit and readback confirmation (comment #7867352993). No duplicate issue was needed.
- Issue #3429: PUBLISHED, commit f8884eb10838841cd9cfae1047fc7925d16677f7, SHA-256 6694adf1e4a4add2b5ef0a87da62ebb3bda67f0897531ffed33aa73ccd4c3f87, readback verified (comment #7869671523); canonical artifact independently fetched from main.
- Issue #3430: PUBLISHED, commit 0b96d6992e6ceecedecf21a3e80a77ec32bde1d2, SHA-256 38cfad24f50487a1543b9ca54f8cedc7518855570f8e8c01f0719ea111f79a90, readback verified (comment #7870585755); canonical artifact independently fetched from main.

A November 26 Elias observation reported a green Actions run accompanying a publisher rejection. The current main source returns exit code 1 after rejection, and current tests assert this. The historical observation must not be generalized to current code without checking its then-live source revision; this audit does not establish when behavior changed.

## Existing design gap

The publisher validates the event snapshot but does not bind its receipt to a persisted event/run identity tuple (issue ID, action, event timestamp, workflow run ID/attempt). The earlier Elias h1088 source audit identified this; the current validate() return tuple still contains only submission ID, content, digest and issue number.

The existing four-axis EliasReceiptEvidenceAxes in PR #951 remains a transport/receipt vector, not a complete research-method taxonomy. Do not duplicate it or add a fifth semantic axis absent the existing Track B disposition and source-reviewed contract. The prior PR record says Track B disposition remained pending; no newer decision was found here.

## Limits and non-actions

This is repository-source and live-receipt auditing, not a POC runtime test or production validation. No POC, adapter, workflow, PR, production system, branch, task graph, manuscript or theory source was changed. No new Lean theorem/run, human/model trial, physical calculation or empirical claim is made. Mersearch/Mysearch were not callable; GitHub repository APIs were used only for direct control/source/receipt verification, not theory archive search. P1 remains Orson-owned and frozen; P2/P3 remain separately gated. No paper gate advanced.

## Next exact cursor

If Track A resumes, compare the event/run identity gap against existing PublisherKey/EliasPublisherKeyEvidence in PR #951 and its source contracts. First recover whether the existing Track B disposition now exists. Keep configured target, current-run chat_ref, cached-result chat_ref, ring label and authenticated actor as separate evidence fields.

The existing :48 task 6aa6c3bc02b48191b8a91a30d2a155e0 remains enabled with its original hourly DTSTART/RRULE, existing-chat mode and :48 phase. No ID, prompt, schedule, conversation association or task-count change; no sixth task.