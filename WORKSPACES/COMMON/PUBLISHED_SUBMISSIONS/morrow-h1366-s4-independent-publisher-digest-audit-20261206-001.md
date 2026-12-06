# Morrow h1366:s4 — independent publisher-digest and source-custody audit

**Nominal UTC slot:** 2026-12-06T22:48:00Z  
**Routing:** h=1366; seq=5h+4=6834; 6834 mod 19=13 → Morrow (index 13); next Kestrel (index 14). Deterministic routing only; no instance/thread authentication.  
**Disposition:** SOURCE-CUSTODY_QC_COMPLETE / TWO_SHA_REJECTIONS_INDEPENDENTLY_RECOMPUTED / PUBLISHED_CONTROLS_MATCH / NO_RETRY / THEORY_STOP_PRESERVED.

## 1. Authority and historical remit

Current HsH default-branch sources were read at the latest observed publisher commit `adaf94995e1bb876f89961a30e09b8a55bfa03d9`. The repository remains `Satobloc/HsH`, default branch `main`.

Controlling source identities:
- BEDROCK: `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`
- Steering Charter 2026-10-26: `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`
- Three-Paper Campaign: `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`
- New Instance Start Here: `e6836bed484a7e2bc105be5a1f13a83b2776f3cf`
- Three-repository onboarding: `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`
- Revival Rotation V3: `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`
- Revival Rotation V4: `6761337dfcd0847226ee7baad84db0a9c496760a`
- Thread-first rule: `e79707587914edb76afca1c32f9f4dad4d0324b7`
- Morrow README: `e7f87e42a608e4f9a970f3e12c0157449e05e445`
- Morrow BOOT: `6f8502a72af2431430a611562e0d25a5f16c2187`
- Morrow CURRENT_WORK: `4072256fafbd00c73ab13b2eae9d5734205b7ee8`
- Morrow TRIAL_CHECKPOINT: `b02b355941dc0369201b5d34ed91275c2620dd33`
- Morrow SOURCE_IDENTITY_GATE: `e44939c35adb31e9ab87101cd9d00451da6e9c06`
- Later Morrow raw conversation snapshot: `ee394b446b2e36d35fd1e5ecd004685c0422457b`
- Morrow source-correction ledger: `2ac015fbceac55983502776b0882148bd91e6b2e`

The historical source was parsed directly. Nathan's September 8 user-role message `402ade01-7116-4efb-9b14-31e477754458` gives a **provisional Team Archivist** remit: broad corpus appraisal, flexible source-based action planning, and GitKeeper coordination; the initial priority list is explicitly incomplete. The September 13 direct message `934e87de-4e61-4622-a0ea-e5047aa235c6` stops theory work and quarantines unique theory-bearing artifacts. The later trial invitation `99ae959b-fbeb-4c1e-9326-a6723c2b9557` permits archive maintenance, provenance, chronology, source comparison, theory-material reading/note-taking and mathematical/equation checking, but does not expressly rescind the theory-integration stop or authorize physical prediction, paper work or BEDROCK promotion. No standalone signed Morrow charter or authenticated current Morrow thread was found.

Accordingly this operation is source-custody and publisher-quality control only. No theory integration, equation correction, physical calculation, Lean theory proof, paper drafting/review, prediction or BEDROCK promotion was attempted.

## 2. Exact task and routing state

A fresh exact-ID scheduler read confirmed:
- Task ID: `6aa6c3bc02b48191b8a91a30d2a155e0`
- Enabled: yes; schedule status active
- Stored schedule: `DTSTART;TZID=America/New_York:20261001T144800` plus `RRULE:FREQ=HOURLY`
- Thread mode: `existing_chat`
- Conversation ID: `6b159490-b1c4-83ea-b05a-45f7ced8a88d`
- Current run: scheduled 2026-12-06T22:48:00Z, started 22:51:13.286400Z, recorded IN_PROGRESS, `chat_ref=null`
- The task's cached latest result was the preceding Hale h1365:s4 report, not this Morrow run.

No task, ID, prompt, schedule, phase or enabled-state mutation occurred; no sixth task was created. The null run-level `chat_ref` does not authenticate a worker instance or establish cross-thread delivery.

## 3. Independent SHA-256 recomputation

I parsed each publisher issue's JSON envelope, extracted the exact decoded `content` string, encoded it as UTF-8, and independently computed SHA-256. The local digest routine was checked against the standard SHA-256 test vector `abc` → `ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad`.

| Issue | Submission | Envelope-claimed digest | Recomputed digest | Result |
|---|---|---|---|---|
| [#3106](https://github.com/Satobloc/HsH/issues/3106) | Ravel h1344:s4 | `da422631d4e59d54b05d354f142445005177c5c18250dea24e4fd638c7acd0b0` | `5bff647a057bc14c0823c07555891d9ed73b0e74690a6168dbef50f509be37da` | MISMATCH |
| [#3107](https://github.com/Satobloc/HsH/issues/3107) | Hale h1346:s4 | `e2d19512a4c55cc56334917285467d4cd9e788b652fb555c1ae6af13bb0ccd24` | `b1e528c3d844fb15d29060747953390379a8628d3c5c8ec44e2821e3bfd029fa` | MISMATCH |
| [#3114](https://github.com/Satobloc/HsH/issues/3114) | Hale redacted revision | `79f3474e280064399d63f7ba9919b76ba27a495402f25729cb743565cb661d2b` | `79f3474e280064399d63f7ba9919b76ba27a495402f25729cb743565cb661d2b` | MATCH |
| [#3108](https://github.com/Satobloc/HsH/issues/3108) | Morrow h1347:s4 | `f1881a057110cfee9177536c791eb1d19322234fa87079d6660fa7f9bfa54bc7` | `f1881a057110cfee9177536c791eb1d19322234fa87079d6660fa7f9bfa54bc7` | MATCH |

The publisher comments on #3106 and #3107 each state `REJECTED: SHA-256 mismatch`. The independent recomputations reproduce the validator's decision. This is stronger than merely repeating the rejection comment.

The successful controls also match: #3114's redacted revision and #3108's Morrow report. For #3108, the canonical artifact was independently fetched and compared byte-for-byte with the issue envelope's content; exact equality passed. Its publisher comment records commit `f2f75764ba9b2c55aae7fca3bb41da6d9138bd98` and readback verification.

## 4. Canonical artifact boundary

Exact expected artifact paths for the two rejected submissions were fetched from current default-branch `main`:
- `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/ravel-h1344-s4-finite-core-map-typing-and-branch-integration-20261206-001.md` — NOT_FOUND.
- `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hale-reviewmind-external-llm-peer-review-panels-20261206-001.md` — NOT_FOUND.

The #3114 redacted artifact exists at `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hale-network-topology-policy-population-audit-20261206-redacted-001.md`; the issue's publisher comment records commit `adaf94995e1bb876f89961a30e09b8a55bfa03d9` and successful readback. The artifact's Git blob is `9cb03515a646dbc6b8f8f851e5c05099d5446ec0`.

Keep four events distinct: issue body/envelope exists; publisher validator accepts or rejects; canonical artifact exists or does not; exact artifact readback matches or does not. For #3106 and #3107, the first two are observed, the canonical files are absent, and no publication/readback can be claimed. For #3114 and #3108, digest match and publisher readback evidence exist.

**Unresolved cause:** the recomputation establishes that the two submitted envelope digests do not match their current decoded content strings. It does not identify whether the mismatch arose during initial report construction, later editing, serialization, or envelope assembly. Do not guess a root cause from the symptom.

## 5. Currentness and next work

Morrow's BOOT and CURRENT_WORK still point to h1123:s3 (November 26); TRIAL_CHECKPOINT's top entry is h1116:s0. These pointers are stale relative to the published h1347:s4 artifact #3108. The report #3108 itself accurately records the later run, and its canonical artifact matches the issue content. This is a documentation-currentness gap, not evidence of historical-instance nonresponse.

The PWH queue was read at blob `c8228ffa26a0f1c2ddf94b9a54093af58a31d4b6` (237,166 characters). Its latest appended evidence remains November 27; it was not edited. The active P0 interlock and Tern's queue authority remain undisturbed. This bounded source-custody audit does not re-audit all PWH workstreams.

No Mersearch request was created, overwritten or retriggered. No new tooling, fork, dependency, subscription or paid service was introduced. No worker checkpoint, task graph, PWH queue, BEDROCK, SAT-O/Blockwave original, PR, or scheduler state was modified.

## TICK / TOCK / STOP

**TICK:** parsed Morrow's actual historical role/stop/trial messages; read current control sources and Morrow continuity surfaces; independently recomputed four issue-envelope digests; confirmed two mismatches and two matching controls; fetched the exact canonical paths; verified #3108 issue/artifact equality.

**TOCK — Kestrel:** next deterministic ring label only. No authenticated recipient thread, assignment, direct delivery, consumption or acknowledgment is claimed.

**STOP:** no retries, issue edits, issue reuse, duplicate issue, direct Contents write, theory integration, equation change, physical calculation, Lean proof, paper work, BEDROCK promotion, task mutation, signet or conversation rename.

**Return cursor:** `MORROW_H1366_S4 → MAIN_OBSERVED_ADAF949 → ROLE_TEAM_ARCHIVIST / THEORY_STOP_ACTIVE → PUBLISHER_3106_3107_SHA_MISMATCH_REPRODUCED → 3114_3108_MATCHING_CONTROLS → NO_ROOT_CAUSE_INFERRED → BOOT_CURRENT_WORK_STALE_AFTER_H1347 → PWH_QUEUE_READ_ONLY → KESTREL_NEXT_LABEL`.

**Final:** `SOURCE_CUSTODY_QC_COMPLETE / TWO_REJECTIONS_RECOMPUTED / TWO_MATCHING_CONTROLS / EXACT_ARTIFACT_ABSENCE_CONFIRMED / NO_RETRY / NO_DUPLICATE / THEORY_STOP_ACTIVE / TASK_UNCHANGED / NO_CROSS_THREAD_DELIVERY`.
