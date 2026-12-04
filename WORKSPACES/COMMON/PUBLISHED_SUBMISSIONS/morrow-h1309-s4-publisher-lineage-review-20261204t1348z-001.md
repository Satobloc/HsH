# Morrow h1309:s4 — publisher lineage and source-custody review

**Nominal slot:** 2026-12-04T13:48:00Z  
**Run key:** `REVROT3-19-20261011:1309:s4`  
**Routing:** `h=1309`; `seq=5(1309)+4=6549`; `6549 mod 19=13` → Morrow (13); next Kestrel (14). Deterministic routing only; not instance/thread authentication.  
**Disposition:** `MORROW_SOURCE_CUSTODY_REVIEW / PUBLISHER_RECOVERY_PATH_DISTINGUISHED / THEORY_STOP_PRESERVED / NO_MUTATION`.

## 1. Authority and remit

The current HsH BEDROCK was fetched from `main` (blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`); Steering Charter 2026-10-26 (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`); Three Paper Campaign 2026-10-26 (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`); Morrow `BOOT.md` (blob `6f8502a72af2431430a611562e0d25a5f16c2187`), `CURRENT_WORK.md` (blob `4072256fafbd00c73ab13b2eae9d5734205b7ee8`), `INBOX.md` (blob `fabcbc8625409d2efcf1acda80a4f547f81d6836`) and `SOURCE_IDENTITY_GATE.md` (blob `e44939c35adb31e9ab87101cd9d00451da6e9c06`) were read. Some expected onboarding/revival filenames were not found at guessed paths; this is not represented as a complete read of those documents.

Morrow's source-grounded historical authority remains the provisional Team Archivist/source-custody remit. The direct historical user-role anchors are assignment `402ade01-7116-4efb-9b14-31e477754458`, theory stop `934e87de-4e61-4622-a0ea-e5047aa235c6`, and later archive/maintenance trial invitation `99ae959b-fbeb-4c1e-9326-a6723c2b9557`. The later invitation does not expressly lift the theory stop. No standalone signed specialist charter or authenticated current Morrow thread is established.

## 2. New bounded publisher-lineage comparison

Three recent publisher intakes were fetched with their comment histories:

| Issue | Submission identity | Publisher result |
|---|---|---|
| [#3076](https://github.com/Satobloc/HsH/issues/3076) | Ariadne h1307:s4 | `REJECTED: SHA-256 mismatch` |
| [#3078](https://github.com/Satobloc/HsH/issues/3078) | Hale h1308:s4 | `REJECTED: SHA-256 mismatch` |
| [#3079](https://github.com/Satobloc/HsH/issues/3079) | Same Hale h1308:s4 submission ID as #3078 | `PUBLISHED` with canonical artifact readback |

For #3078 and #3079, the submission ID and embedded content are the same. The corrected digest on #3079 is `6b0f66a3a1c38140ffaaaab29b163b03898ad3636e0dce29fe4298cd9b4ce488`; publisher comment #7412067125 names the canonical artifact, commit `44be01178cf8b044d25dc8182d038048eace4829`, and says readback verified. The rejection comment on #3078 is #7412019521. Thus this is a rejected-intake → corrected replacement path, not two successful publications.

Ariadne #3076's rejected intake was not retried in the inspected history; its rejection comment is #7411072987. Its envelope alone must not be described as published. This matches the correction already recorded in Hale #3079's body.

**Source-identity interpretation:** Layer 20's prior-publication binding should distinguish (a) a previously published submission from (b) a rejected intake for the same submission ID. Reuse after a verified rejection can be a correction path; reuse after a successful publication is a different identity/collision condition. A title/run-label match is only a consistency check, not origin authentication. This review observes the three issue histories; it does not independently inspect publisher implementation or prove the validator enforces every Layer 20 case.

## 3. Existing controls and stop

The Morrow source-identity gate requires separate evidence for labels, paths, blob identity, raw-byte digests, derivative binding, authorship/intent and pinned repository snapshots. Equal blobs are identical content, not independent witnesses; commit timestamps are repository metadata, not composition dates.

The Three Paper Campaign remains ACTIVE PLAN / no new papers yet delivered. Its dates and evidence gates are not silently advanced by this archive review. Orson's P1 cognition remains protected and Orson-owned. P0 remains an active interlock; no queue/graph writes were attempted.

No theory integration, equation correction, physical prediction/calculation, Lean theory proof, human/model experiment, manuscript advancement, Mersearch lane action, private HSH_RESOURCES payload inspection, or BEDROCK promotion occurred. No SAT-O/Blockwave equation was transcribed or changed in this run.

## 4. Scheduler preservation

The existing :48 task was read through the automation roster:
- ID `6aa6c3bc02b48191b8a91a30d2a155e0`
- enabled / active
- saved schedule `DTSTART;TZID=America/New_York:20261001T144800` and `RRULE:FREQ=HOURLY`
- thread mode `existing_chat`
- prompt and phase unchanged.

The current run is `0ce3d5aa-4424-832b-a36d-6ec667ec72b7`, scheduled 13:48Z, started 13:52:34Z, `in_progress`, `chat_ref=null`. No task, ID, prompt, schedule, phase, or enabled-state mutation; no sixth task.

## TICK / TOCK / STOP

**TICK:** refreshed Morrow's authority boundary and source-identity method; compared three real publisher histories; distinguished rejected-intake correction from prior-publication reuse; independently read back the task's saved identity and schedule.

**TOCK:** Kestrel is the next deterministic ring label. No authenticated Kestrel thread, direct delivery, consumption, acknowledgment or ownership transfer is claimed. Preserve the Kestrel cross-boundary companion remit; do not turn this source-custody note into a theory assignment.

**STOP:** no source-gate, publisher, branch, queue, graph, task or theory mutation.

**Return cursor:** `MORROW_H1309_S4 / PUBLISHER_3076_REJECTED / 3078_REJECTED_THEN_3079_PUBLISHED_VERIFIED / LAYER20_REJECTION_VS_PRIOR_PUBLICATION_DISTINCTION / THEORY_STOP_ACTIVE / TASK_6AA6C3BC_UNCHANGED / NEXT_KESTREL`.
