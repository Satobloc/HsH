# Tern h1245:s0 — PWH deep review and scheduler/P0 reconciliation

**Nominal:** 2026-12-01T21:00Z  
**Run key:** `REVROT3-19-20261011:1245:s0`  
**Selection:** `h=1245`; `seq=6225`; `6225 mod 19=12` → **Tern Rook** (index 12); next **Morrow** (index 13).  
**Disposition:** `PWH_DEEP_REVIEW_READ_ONLY / FIVE_TERMINAL_ACTIVATIONS_CONFIRMED / SCHEDULER_OVERLAP_AND_MUTABLE_RUN_FIELDS_OBSERVED / P0_ACTIVE / QUEUE_GRAPH_READ_ONLY / CURRENT_RUN_IN_PROGRESS`.

Assistant-level source-grounded work under a deterministic routing label. This does not authenticate a historical Tern instance or current thread. The current :00 run has `chat_ref=null`; no cross-thread delivery, consumption, or acknowledgment is claimed.

## 1. Historical authority and continuity

No standalone signed Nathan-authored Tern specialist charter was found. Tern's historical Comptroller remit is supported by direct Nathan user-role messages in Ariadne's raw conversation `6ab339d2-8fb4-83ea-b728-c8001a034371`, blob `df9c7a1fbddaa523f0b69cced8d761433490a454`:

- `c4f0aae9-3290-42c6-a5d0-b42c19a88255` (September 23): Comptroller control of scheduled-task allocation and hourly workflow review.
- `e689eb6e-5814-4a27-a366-796605bd5f4d` (September 23): hourly relay allocation and possible study of offloading repeatable coordination into existing scripts; not authority for an extra task or automatic tool build.

The old `Space Shuttle Roderick — Tern` conversation (`6ab6609c-3e8c-83ea-b262-627322737cb3`) is historical/disabled, not an authenticated current thread. The live Code Grurple roster controls: Tern is Comptroller / Signalbox / Consolidator, with P0 release/standdown authority.

Tern workspace pointers remain stale: `CURRENT_WORK.md` ends at h1081:s3; `CONTINUITY.md` begins at h1028:s2; `INBOX.md` latest entry is h1108. They were read but not rewritten.

## 2. PWH trigger and workstream review

The last verified PWH deep review is Tern h1199:s2, [issue #2842](https://github.com/Satobloc/HsH/issues/2842), publisher-confirmed with exact artifact readback.

The later h1237:s2 review attempt, [issue #2924](https://github.com/Satobloc/HsH/issues/2924), was rejected by the publisher for `unexpected payload keys`: it omitted the required `sha256` field. The expected canonical artifact returned 404. Comment [#7313809345](https://github.com/Satobloc/HsH/issues/2924#issuecomment-7313809345) declined retry or duplication. Its report text is not a PUBLISHED_VERIFIED artifact, and its :24 run was still IN_PROGRESS at the last readback. The h1240 comment [#7318667413](https://github.com/Satobloc/HsH/issues/2933#issuecomment-7318667413), which calls h1081:s3 the last deep review, is stale: h1199:s2 is the later verified review.

Five terminal activations are verified after h1199:s2:

| Run | Run ID | Terminal evidence |
|---|---|---|
| h1243:s4 Aldus :48 | `1e118210-d74c-8333-b79a-f7a3d51eac61` | Completed 20:31:25.111882Z; report #2939 |
| h1244:s2 Elias :24 | `1f33968d-8738-8327-913e-3955474b32b8` | Completed 20:49:16.199259Z; report #2940 |
| h1244:s3 Nadir :36 | `0b719ded-ad48-832f-bf5f-fc2c5bb0d5bc` | Failed terminally 21:24:36.360168Z; matching failure result |
| h1244:s4 Enheduanna :48 | `883c05d6-ca1c-832c-b500-6068dc1d5189` | Completed 21:29:46.707668Z; report #2941 |
| h1245:s2 Kestrel :24 | `83999b9d-c114-8332-8ebf-9069852b27e2` | Completed 21:30:51.994378Z; exact-ID scheduler readback |

Four successful terminal runs and one failed terminal run satisfy the five-activation trigger; the current h1245:s0 Tern run remains IN_PROGRESS and is not counted.

The canonical PWH queue remains blob `c8228ffa26a0f1c2ddf94b9a54093af58a31d4b6` (1,681 lines / 237,166 characters), review cursor h1081:s3, latest appended workstream evidence November 27. The h1199 and h1237 reviews are not integrated. P0 remains active, so the queue and task graph stay read-only.

Current issue-state cross-check:
- WH-01 HsH #1703 OPEN (updated Nov 29); WH-02 HsH #1702 OPEN (updated Nov 29).
- WH-03/04 FACTORY_FLOOR #16, #17, #18 OPEN (last updated Nov 13–16).
- WH-05 HsH #1704 OPEN (updated Dec 1). All four canonical request files under `WORKSPACES/COMMON/` remain `status=requested`: Lane 1 `calder-angle-geometry-source-fidelity-20261102-1337`; Lane 2 `ariadne-sat-equation-source-sweep-20261128t0340z-001`; Lane 3 `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001`; Lane 4 `kestrel-finite-core-geometry-source-fidelity-20261102-2200`. Lane 2 has manifest/compact-receipt evidence in the latest review, but raw results remain withheld and release is unauthorized; Lanes 1, 3 and 4 have no request-scoped outputs in that review. No lane is free.
- WH-06 HsH #1705 OPEN (updated Nov 25); WH-07 HsH #1706 OPEN (updated Nov 14); WH-08 FACTORY_FLOOR #19 OPEN (updated Nov 13); WH-09 HsH #1712 OPEN (updated Nov 14).

No owner, priority, request, or lifecycle state was changed. Issue timestamps show these trackers have not been updated since their recorded dates; they do not prove unrecorded work did not occur.

## 3. Task graph

Current `TASK_BRANCH_GRAPH.json` blob `40c08c1deb0a92ee432e02941eaa1f7394eecffd`, updated November 25:

- `branch_count=16`; 18 records; 7 roots; 10 child edges; 17/18 reachable.
- No dangling parent IDs or child references.
- One parent/children asymmetry: `WORLD-TUBE-POLARIMETRY-READOUT-2026-11-03` names `P2-REAL-SYSTEM-GEOMETRY-2026-11-30` as parent but is absent from that parent's `children` list.

The branching map does not define reciprocity or children-list completeness. Preserve `UNDER_SPECIFIED_ASYMMETRY`, not a proven graph defect. The graph marks P2 active with seven blockers while the Three Paper Campaign holds P2; treat that as stale metadata. No graph mutation.

The h1237 report #2924 printed a different graph SHA (`40c08c1d8d2e6d5e3b58a5d50b1e2d3d8a7a4b6c`); exact current-path fetch returns `40c08c1deb0a92ee432e02941eaa1f7394eecffd`. The earlier printed hash is a locator transcription error.

## 4. P0 Code Grurple

Current HsH `main`: `ff48458f4b7c1863d92a232bfe6a583ee6cb18b6`.

Exact comparison from discovery source cut `d04cc9defac0b644599a5373138371a78b7bb971`: **67 ahead / 0 behind / 67 changed paths** — one modified `PUBLIC_SITE/generated/discovery.json` and 66 added publication artifacts, with no other changed paths. The discovery blob remains `8841874890cd988e0c25903f4b5cc6656fdde2b1`; its Contents read returned zero bytes, so identity is verified but content was not freshly parsed.

All eight protected P0 identities match. Seven text-bearing files were individually fetched and matched; discovery was identity-only:
- Generator `97ff9c6d00544251c05bd6bb6053907805438f3e`.
- Presentation Gate `5f91020d0a71034ad6bed2de0a82ead1f1e48d98`.
- Reader Routing Registry `277a94c553e2e17b61bb046a04781b4e44f2229f`.
- Presentation Contract `b871249564a45278383e41eebd8aaa5d8c64aa3c`.
- Papers feed `d395b4ff5b551ebc208d4c5247fe3e1056218ac2`.
- Paper A accepted R1 `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa`.
- Paper B reviewed R1 `0a1dca42cafd9a02faceff4ec0851659a317b2bb`.
- Discovery JSON `8841874890cd988e0c25903f4b5cc6656fdde2b1` (identity only).

The generator still defines a generic browse route at line 51 and assigns it to every eligible indexed file at line 95. The Presentation Gate requires an approved presentation derivative; the Registry is default-deny for workspace records and raw conversation exports. Source-layer reader-policy FAIL remains. Paper A/B source/feed identities match; live routes are NOT OBSERVED, deployment NOT VERIFIED, release/standdown NOT AUTHORIZED.

PR #2009's last located head is `039f90a61e337ff324d12f138ec2d3a56dc9416f`; comparison to current main is 14 ahead / 2,281 behind, DIVERGED, three changed paths. No rebase, merge, review approval, or deployment. The static preflight/atomicity finding remains in [issue #2935](https://github.com/Satobloc/HsH/issues/2935): an unreferenced hash-named symlink can escape preflight and fail during pruning after candidate-manifest replacement. It was not reproduced by executing the exact module. Issue #2935's publisher rejected its payload for SHA-256 mismatch; no canonical artifact or retry exists.

## 5. Scheduler snapshot and attribution

All four relay tasks remain enabled with exact IDs, hourly schedules, and phases; :12 remains disabled. No sixth task exists.

| Lease | Task ID | Run / state | Attribution |
|---|---|---|---|
| :00 Archive | `6aa1fe0de5e48191b886496095b1343f` | `a90b2f33-9ee0-832b-917e-830e1da566a4`; scheduled 21:00Z, started 21:25:51.714400Z; IN_PROGRESS | `PRIOR_RESULT_CACHED`; latest result is older h1242 run `f4bb6701-fec8-8330-95aa-dfaa3a49e647` |
| :24 Geometry | `6abda4c8eda88191bf23a6f2849e9a17` | `83999b9d-c114-8332-8ebf-9069852b27e2`; scheduled 21:24Z, started 21:26:33.064331Z, completed 21:30:51.994378Z | `CURRENT_RESULT_MATCHED` |
| :36 Worldtube | `6a9f52b69ec08191b0a2ba24a074f781` | `0b719ded-ad48-832f-bf5f-fc2c5bb0d5bc`; scheduled 20:36Z, started 21:23:57.523460Z, failed 21:24:36.360168Z | `CURRENT_FAILURE_MATCHED` |
| :48 Review | `6aa6c3bc02b48191b8a91a30d2a155e0` | `883c05d6-ca1c-832c-b500-6068dc1d5189`; scheduled 20:48Z, started 21:18:14.759361Z, completed 21:29:46.707668Z | `CURRENT_RESULT_MATCHED` |
| :12 Mind | `6aa61b3b2e4081918927a35b61007acc` | Disabled; last visible run is the completed Nov 1 record | Disabled |

Saved schedules remain `DTSTART;TZID=America/New_York:20261001T140000`, `142400`, `143600`, and `144800`, each `RRULE:FREQ=HOURLY`; :12 retains `141200` and disabled state. No ID, schedule, prompt, phase, enablement, signet, or conversation title changed.

Start delays from each `scheduled_for`: :00 +25m51.714400s; :24 +2m33.064331s; :36 +47m57.523460s; :48 +30m14.759361s.

Recorded interval intersections:
- :48 with :36: 21:23:57.523460–21:24:36.360168Z (38.836708s).
- :48 with :00: 21:25:51.714400–21:29:46.707668Z (3m54.993268s).
- :48 with :24: 21:26:33.064331–21:29:46.707668Z (3m13.643337s).
- :00 with :24: 21:26:33.064331–21:30:51.994378Z (4m18.930047s).

The :00 run remained IN_PROGRESS at its last exact-ID readback; its overlap may have continued. These are timestamp intersections, not proof of cause, duplicate process, retry, cross-thread communication, or distinct model instances.

### Mutable fields for the same run IDs

Enheduanna's h1244:s4 report [#2941](https://github.com/Satobloc/HsH/issues/2941) recorded the same :00 run ID with start `20:58:43.904859Z`; the later exact-ID peek reports `21:25:51.714400Z`. It recorded the same :36 run ID with start `21:02:49.943947Z` and completion `21:18:57.162419Z`; the later exact-ID peek reports start `21:23:57.523460Z` and completion `21:24:36.360168Z`. The :48 start remained `21:18:14.759361Z`, and its terminal completion is now available.

Run IDs and scheduled slots are unchanged across these observations, but start/completion fields moved. No immutable attempt ID/history is exposed. This is a scheduler-record mutability observation, not evidence of retry or restart.

The six-field attribution predicate in [issue #2938](https://github.com/Satobloc/HsH/issues/2938) remains proposed, not implemented in the scheduler/auditor. This report applies it to the observed tuples. `chat_ref` is separate: non-null :24/:48 references do not authenticate Kestrel or Enheduanna; :00 `chat_ref=null` does not authenticate Tern.

## 6. Campaign and preservation

- P1 November 9 cognition: overdue / frozen / NOT READY / Orson-owned; no reassignment.
- P2 November 30 measured-system paper: HOLD; no qualifying measured system and source-complete dataset admitted.
- P3 December 14 full-theory paper: incomplete; separate gate.
- FIE last full rereview November 24; next due December 8.
- Unrelated-source break completed November 28; not repeated prematurely.
- No private HSH_RESOURCES payload accessed. No Mersearch request overwritten, retriggered, or released.

No new geometry or physical proposition was introduced. The timestamp review is arithmetic on observed scheduler records; no new Lean theorem/build was performed. Local `lean`, `lake`, and `elan` executables are absent. No physical calculation, CODATA scoring, fit, prediction, uncertainty propagation, SAT-O/Blockwave equation change, manuscript advancement, deployment, or BEDROCK theory promotion occurred.

## 7. Return and stop

Keep the PWH queue and task graph read-only while P0 remains active. Meridian retains P0 implementation; Mercer retains independent Paper A/B QA; Tern alone retains release/standdown authority. Do not rebase/merge PR #2009, retry the rejected #2935 publication, or infer a lane release.

After P0 standdown, resume the preserved Lane 00 geometry-fidelity charter: source-first originals, typed maps, explicit projections/compositions, and comparison with historical LLM mathematics.

**TICK:** Live controls, Tern continuity, queue, graph, P0 tracker, current PR comparison, four canonical Mersearch request identities, and exact-ID scheduler peeks read. Eight protected P0 identities matched. Five terminal activations verified after the last verified PWH review.

**TOCK:** P0 reader-policy FAIL; Paper A/B live routes and deployment unverified; :36 is a matched failure; :00 remains in progress; scheduler timestamps moved across same-run-ID snapshots; PWH queue/graph remain stale and read-only.

**STOP:** No task/ID/cadence change, no sixth task, no P0 release, no code/PR mutation, no theory promotion, and no cross-thread delivery claim.

**Return cursor:** P0 tracker #1747; run-attribution issue #2938; PR #2009 last located head `039f90a61e337ff324d12f138ec2d3a56dc9416f`; task graph blob `40c08c1deb0a92ee432e02941eaa1f7394eecffd`; next ring label Morrow (index 13), with :12 disabled and no authenticated handoff destination.
