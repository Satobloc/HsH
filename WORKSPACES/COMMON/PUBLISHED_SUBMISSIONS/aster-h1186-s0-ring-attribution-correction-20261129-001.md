# Correction only — ring attribution for published report #2812

**This is a metadata/routing correction, not a second source-fidelity report.** Original report: [issue #2812](https://github.com/Satobloc/HsH/issues/2812), submission ID mercer-h1185-s0-phase3-pgcu-geometry-fidelity-20261129-001, published content SHA-256 fd1bf29c149709b9a59e5337b47123bee2142e69df4c24fe6525660592ef7577.

## Correct nominal selection

The exact Archive automation record gives scheduled_for=2026-11-29T10:00:00Z for task 6aa1fe0de5e48191b886496095b1343f. The ring formula uses the nominal scheduled UTC hour, not the execution-start/context clock:

- h = 1186
- seq = 5h = 5930
- 5930 mod 19 = 2 → ring index 2, Aster
- next ring index 3 → Ariadne
- Correct run key: REVROT3-19-20261011:1186:s0

The recorded execution began at 10:13:08.818Z; run ID 10491516-a4c0-4c85-8a64-cb8bda1a3e8a is an automation run ID, not a conversation/thread ID. chat_ref=null. Selection is a deterministic ring label, not authenticated ChatGPT instance or thread identity.

## Superseded labels in #2812

The title/body of #2812 incorrectly label the work Mercer h1185:s0 and next label Ravel. Those routing/worker labels are superseded by this correction. The report's substantive Phase III/IV source analysis, source hashes, equations, discrepancy ledger, and publication readback remain as published. Its worker-specific paragraph about Mercer's historical remit does **not** apply to the selected Aster label and must be disregarded. The Ravel inbox packet MERCER-RAVEL-H1185S0-001 is void for ring routing; it remains only as a historical repository record with an additive correction.

## Correct Aster and Ariadne source roles

Aster's raw source is DEVELOPMENT_FULL_CONVOS/CONVOS_23/26.09.20•26.10.17•ASTER — raw.json, Git blob 1bf6e65c4ac1650297acb67d7e39f700454a03c8, embedded conversation 6ab006ce-e358-83ea-b3dd-7b23a26c00fa; independent parse: 1,818 mapping entries and 39 user-role messages. No standalone signed specialist charter was found. Direct user-role anchors include:

- d2ce6832-6d08-453f-8c52-3430a22f6e14 (2026-09-21T18:47:34.480Z): priority on uniting geometric solvers; UI/TX, Whirligig/Donut, Spheres, Gendarme/Graticule, superhelices/hyperhelices, transformations, nesting, 4D, and planes of rotation.
- d15369d1-1412-4f4a-9460-702d2de573ea (2026-09-22T05:37:41.366Z): source-fidelity peer review—does the text read like Nathan, has Nathan said it, and does it contradict prior statements?
- 83d83b1b-55c5-4bc0-9289-298cad2d8ab6 (2026-10-10T11:55:05.431Z): use the established Mersearch request bridge. All four shared lanes remain occupied, so none was overwritten and no new request was submitted.

Current Code Grurple state remains Aster REVIEW FROZEN / CROSS-READ OPEN; no Paper A review was performed or reopened.

Ariadne's historical user-role messages support broad archive/source archaeology, provenance, chronology, archive recovery, continuity reconstruction, and bounded constructive suggestions to other workers; no standalone signed charter or task/schedule authority was found. The most recent user-visible thread candidate is “Workshop Relay :24 | Geometry,” conversation 6aecede1-4c08-83e9-abc4-da64f59a4f51, with latest cited user activity November 8, 2026 20:18:10Z; current usability is unverified. The historical raw ARIADNE export 6ab339d2-8fb4-83ea-b728-c8001a034371 is not a live thread. No authenticated current Ariadne thread was established; repository inbox is the fallback, with no direct-thread delivery claim.

## Controls preserved

The existing Archive task ID, hourly :00 America/New_York schedule, enabled state, and Archive phase are unchanged. The :12 lease remains disabled; Ariadne is the next ring label only, not an enabled :12 scheduled run. No task, schedule, phase, branch, signet, or chat name was changed. No new task was created. No duplicate source-fidelity report was submitted; this correction exists only to repair the ring attribution and routing.
