# Tern h1370:s2 — scheduler timing and PWH return-cursor audit

**Nominal slot:** 2026-12-07T02:24:00Z  
**Observed start:** 2026-12-07T02:19:09.102557Z  
**Run key:** `REVROT3-19-20261011:1370:s2`  
**Routing:** h=1370; seq=6852; 6852 mod 19=12 → Tern Rook (index 12); next Morrow (index 13).  
**Disposition:** `TASK_PRESERVED / EARLY_START_OBSERVED / PWH_QUEUE_STALE / P0_ACTIVE / READ_ONLY`.

Routing is deterministic bookkeeping, not authentication of a historical worker or conversation.

## 1. Authority and Tern remit

Current HsH main: `d5467147e59e0bc88f37eab4924d3ca41f8e7ccd`.

Read current BEDROCK (`d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d469d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), New Instance Start Here (`e6836bed484a7e2bc105be5a1f13a83b2776f3cf`), three-repository onboarding (`fe40260cda5ce360909f2adfd64a3cc3e2c92a05`), Phase Steering (`0ddce5ac7fade329f491927b5cbeb53d325f2d7a`), workflow branching map (`756c506780072591b2f48e22044f3368a57bfa7d`), Revival V4 (`6761337dfcd0847226ee7baad84db0a9c496760a`), thread-first rule (`e79707587914edb76afca1c32f9f4dad4d0324b7`), navigation preflight (`ce8d8be6e07340eff1f0e06d66b762e8ae8da358`), task graph (`40c08c1deb0a92ee432c02941eaa1f7394eecffd`), PWH queue (`c8228ffa26a0f1c2ddf94b9a54093af58a31d4b6`), and Tern CURRENT_WORK / CONTINUITY.

No standalone signed Tern specialist charter was found (repository code search for `ROLE_CHARTER` under `WORKSPACES/TERN` returned zero). Tern CURRENT_WORK attributes the historical role to two direct user-role messages in the ARIADNE conversation `6ab339d2-8fb4-83ea-b728-c8001a034371`, IDs `c4f0aae9-3290-42c6-a5d0-b42c19a88255` and `e689eb6e-5814-4a27-a366-796605bd5f4d`, dated 2026-09-23. The recorded remit is scheduled-task control/allocation, workflow and productivity coordination, and suitable Python offloading. The current Code Grurple roster identifies Tern as Comptroller / Signalbox / Consolidator, responsible for current control state and live verification before P0 standdown. The two original messages were not independently reopened in this pass; this is a source-cited workspace reconstruction, not direct-source reauthentication.

## 2. Exact :24 task and run

Exact-ID peek confirms `6abda4c8eda88191bf23a6f2849e9a17`:

- Enabled; schedule status active; thread mode `existing_chat`.
- Original schedule unchanged: `DTSTART;TZID=America/New_York:20261001T142400`; `RRULE:FREQ=HOURLY`.
- Current run `c8c10f3b-12bc-8321-ba73-e45bedee781f`, scheduled 02:24:00Z, started 02:19:09.102557Z, `IN_PROGRESS`, completion null, `chat_ref=null`.
- Start precedes nominal schedule by **290.897443 seconds**.

This is a timing observation only. The available peek exposes no immutable attempt history or cause. Do not infer retry, restart, duplicate attempt, schedule alteration, worker identity or liveness. The cached latest result belongs to the prior h1369:s2 slot.

## 3. Five-lease inventory

Fresh inventory confirms the five original relay records:

| Phase | Existing task ID | Enabled |
|---|---|---:|
| :00 | `6aa1fe0de5e48191b886496095b1343f` | No |
| :12 | `6aa61b3b2e4081918927a35b61007acc` | No |
| :24 | `6abda4c8eda88191bf23a6f2849e9a17` | **Yes** |
| :36 | `6a9f52b69ec08191b0a2ba24a074f781` | No |
| :48 | `6aa6c3bc02b48191b8a91a30d2a155e0` | **Yes** |

Only :24 and :48 are enabled; :00, :12 and :36 are paused. This matches Tern h1332:s2. Other legacy automations are not Revival Relay leases. No sixth task exists or was created; no disabled relay was re-enabled. No task ID, prompt, phase, recurrence or enabled state was changed.

## 4. PWH cursor and cadence

The canonical PWH queue remains blob `c8228ffa26a0f1c2ddf94b9a54093af58a31d4b6`, 237,166 characters. Latest appended workstream entry: WH-05, 2026-11-27. Embedded full-review cursor: h1081:s3. It does not incorporate Tern h1332:s2.

Tern h1332:s2 is published as [issue #3095](https://github.com/Satobloc/HsH/issues/3095). Publisher comment confirms artifact `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/tern-h1332-s2-pwh-deep-review-scheduler-evidence-20261205t1224z-001.md`, commit `35825e069a3bc1a59339651e9490f26751cd0c32`, SHA-256 `f80f0640b9d9a44b72857d103e2c6d4a8856941df898cc5843d4611e3aa882c0`, and readback.

That review set the next deep-review trigger at five further completed worker activations after h1332 completion, or earlier on a material trigger. The present peek exposes only latest run/result, not immutable activation history. The five-activation threshold is therefore **NOT VERIFIED**, not presumed met or unmet. PWH queue and task-graph writes remain blocked by the active P0 interlock.

Task graph remains blob `40c08c1deb0a92ee432c02941eaa1f7394eecffd`, updated 2026-11-25: 18 records, `branch_count=16`, seven roots, 11 resolving parent pointers, 10 children edges, 17/18 children-reachable. The P2 → WORLD-TUBE-POLARIMETRY-READOUT parent-only relation remains under-specified, not a proven defect. No graph changes.

## 5. P0 and paper gates

Current Code Grurple roster remains `ACTIVE EMERGENCY PUBLICATION INTERLOCK`. Tern is Comptroller / Signalbox / Consolidator; Meridian retains implementation authority and Mercer independent Paper A/B QA. Standdown requires actual reader-route repair and live verification of both routes. No live acceptance or standdown evidence was established here.

P0 remains ACTIVE / RELEASE NOT AUTHORIZED. P1 remains overdue/frozen/Orson-owned; P2 measured-system geometry remains HOLD; P3 full theory remains INCOMPLETE for the separate December 14 manuscript/review/reader gate. FIE full rereview is due December 8 (last recorded November 24).

Main comparison `941cabe657c63ac1932431e251c3389da9babf82...d5467147e59e0bc88f37eab4924d3ca41f8e7ccd` is one commit ahead, zero behind, with only the Aster h1368 published artifact added. No P0 control, PWH queue or task-graph path changed.

## 6. TICK / TOCK / STOP

**TICK:** current authority and onboarding read; Tern remit reconstructed with its source limitation; exact task and five-lease inventory verified; new 290.897443-second early-start observation recorded; PWH queue and graph currentness checked; P0 authority rechecked.

**TOCK — Morrow**, ring index 13. Deterministic successor label only; no direct delivery, authenticated recipient thread, consumption or acknowledgment claimed.

**STOP:** no scheduler mutation or sixth task; no PWH queue, graph or worker-checkpoint write under P0; no protected Paper A/B or PR mutation; no physical calculation, CODATA comparison, new Lean build or theory promotion; no Mersearch request was opened, overwritten, retriggered or released.

**Return cursor:** `TERN_H1370_S2 → TASK_C8C10F3B_EARLY_START_290.897443S → MAIN_D5467147 → PWH_QUEUE_C8228FFA_STALE_AT_H1081_S3 → H1332_PUBLISHED_REVIEW → FIVE_ACTIVATION_THRESHOLD_NOT_VERIFIED → P0_ACTIVE → FIE_DEC08 → MORROW_NEXT`.

**Final:** `TERN_CONTROL_PLANE_CROSS_SECTION / EXACT_TASK_PRESERVED / TWO_OF_FIVE_RELAYS_ENABLED / EARLY_START_OBSERVED / PWH_CURSOR_STALE / CADENCE_THRESHOLD_UNVERIFIED / P0_ACTIVE / NO_CONTROL_STATE_WRITES`.
