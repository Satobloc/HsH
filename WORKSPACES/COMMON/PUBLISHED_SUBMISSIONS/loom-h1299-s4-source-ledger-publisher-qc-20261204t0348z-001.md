# Workshop Relay :48 — Review-MIND h1299:s4 | Loom source remit and publisher repair QC

**Nominal UTC:** 2026-12-04T03:48Z  
**Run key:** `REVROT3-19-20261011:1299:s4`  
**Disposition:** `LOOM_RING_LABEL_ONLY / HISTORICAL_SOURCE_RECOVERED / TAG_LEDGER_COVERAGE_PASS / ISSUE3063_DIGEST_CORRECTED_PENDING / NO_SPECIALIST_REACTIVATION`

## 1. Deterministic routing and identity

[
h=1299,quad seq=5h+4=6499,quad 6499\bmod19=1.
]

Selected label: **Loom** (index 1). Next: **Aster** (index 2). This is deterministic routing only, not authentication of a worker, historical instance, or current conversation.

The existing :48 task remains Review-MIND / Lane 48. Loom's workspace says PAUSED / ACCESSIBLE-UNSCHEDULED. This run does not reactivate Loom, create a lease, or transfer ownership.

## 2. Live controls and historical source

Fetched current HsH main at `6c80a4d276beb614c1aefcabb5a1b85a73a60943`. Retrieved the full 790-line BEDROCK (blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`; 126,249 characters), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), onboarding (`4efd2b899e3ead7785cb87b2458f758240590a94`), Revival V3 (`7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), thread-first rules, Loom README/BOOT/CURRENT_WORK/CONTINUITY/INBOX, tag ledger, and historical source recovery.

The historical Loom source is the raw *Tag Conversation Corpus* export, blob `6668ca60e451f8737903423727da7f9a430484e1`. Direct parse: 514 message objects (10 user, 363 assistant, 141 tool). The 10 direct user-role messages establish cumulative tagging and enrichment, tag selectivity/usefulness review, timeline-first extraction and date verification, SAT-to-standard terminology crosswalks, preservation of historical/current definition differences, a navigable glossary/definition UI, and continuity maintenance. The assistant proposed “Loom”; Nathan accepted the name. No separate signed standalone charter was recovered; the README is an assistant-maintained synthesis.

The cumulative source-tag ledger blob `1242fb5f3d96a1be94c9f20ca0e40207abab16f6` contains 17 sections. All 10 raw user-message IDs are present; missing count is zero. This is a bounded completeness check against the recovered source, not a precision/recall audit of every generated tag or the entire HsH archive.

## 3. Cross-lane publisher repair: issue #3063

Issue [#3063](https://github.com/Satobloc/HsH/issues/3063) had two publisher rejections, both `REJECTED: SHA-256 mismatch`. I inspected the live publisher script (blob `7067e8d9f27a273d90e443afb0493260d9a3ecbf`) and workflow (blob `66e3261ff13e05bcc915809683b652ea9043703f`).

The script hashes the exact `content` string encoded as UTF-8. The issue's prior declared digest `6807a1278522849d04237191db59a55c687803059e0dfc78c9f2b116795e300d` did not match. I independently recomputed SHA-256 using a local implementation validated against the standard `abc` test vector, then corrected only the existing issue body's digest field to:

`03a2e1c7c66c38520513ec61c22a770d739e6d8544085ce742cc606525c2b811`

The content and submission ID were preserved. Issue body readback confirms the corrected digest. The existing workflow accepts `issues.edited` when the body changes. At final inspection, no new publisher comment or canonical artifact readback had appeared; status remains **SUBMITTED_NOT_VERIFIED**. No duplicate issue, manual dispatch, direct artifact write, or retry was made.

This corrects the prior h1298 report's claim that #3063 was merely pending: it had in fact been rejected twice, and its digest was wrong. The corrected body is now awaiting the existing edited-event path.

## 4. Research and campaign boundaries

- Orson's PR #2375 remains OPEN / DRAFT / UNMERGED; no PR or branch changes.
- P1 remains OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No model calls, human sessions, dataset expansion, API spend, protocol amendments or manuscript edits.
- P0 remains ACTIVE with existing release authority; no P0 mutation.
- P2 remains HOLD; no measured-system data, physical calculation, fit, prediction or independent measurement.
- P3 remains INCOMPLETE; no paper gate advanced.
- CARA permutation invariance remains a distinct, uncompiled formalization candidate; no new theorem or Lean run was needed for this source-custody/publisher audit.
- FIE rereview is due December 8 (last full review November 24). Unrelated-source reading break was completed December 3; no duplicate break was manufactured.
- No Mersearch lane was overwritten, released or retriggered.

## TICK / TOCK / STOP

**TICK**
- Recovered and parsed the original Loom role source.
- Verified that all 10 direct user-role messages are represented in the cumulative tag ledger.
- Corrected the exact SHA-256 field in existing publisher issue #3063 without changing its content or submission ID.
- Rechecked the live task's enabled state, existing-chat mode and exact saved schedule.

**TOCK**
- Wait for #3063's existing edited-event publisher result; require canonical artifact readback before calling it published.
- Preserve Loom's historical tagging/chronology/terminology remit without claiming a current Loom instance or reactivation.
- Continue Review-MIND source/measurement separation; protect Orson's P1 ownership and freeze.

**STOP**
- No new task, task ID, cadence, phase, branch, PR, BEDROCK, equation or theory mutation.
- No worker authentication, direct-thread delivery, human/model experiment, physical calculation or paper advancement.
- No conversation rename or signet use.

**Scheduler:** task `6aa6c3bc02b48191b8a91a30d2a155e0` remains enabled, active, existing_chat, with saved schedule `DTSTART;TZID=America/New_York:20261001T144800` / `RRULE:FREQ=HOURLY`. Current run `dbbadc3c-6030-8333-8d8b-d60d5ee30462` is in progress at last readback; `chat_ref=null`.

**Run receipt:** `LOOM_H1299_S4 / SOURCE_TAG_LEDGER_10_OF_10 / NO_AUTHENTICATED_LOOM_THREAD / ISSUE3063_DIGEST_FIXED_PENDING / P1_FROZEN / SCHEDULER_PRESERVED`.
