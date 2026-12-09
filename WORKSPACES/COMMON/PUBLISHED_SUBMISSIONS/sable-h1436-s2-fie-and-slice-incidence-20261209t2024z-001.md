# Sable h1436:s2 — FIE inheritance and slice-incidence gate review

**Nominal UTC:** 2026-12-09T20:24:00Z  
**Run key:** `REVROT3-19-20261011:1436:s2`  
**Routing:** `h=1436`; `seq=5h+2=7182`; `7182 mod 19=0` → Sable (index 0); next Loom (index 1). Deterministic routing only; no historical Sable instance or thread is authenticated.

## 1. Source and role preflight

Read current `BEDROCK.md` (blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`, 790 lines), Steering Charter (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three-Paper Campaign (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), new-instance onboarding, Revival Rotation V3, V4 not-found revival and thread-first controls, Sable README/BOOT/CURRENT_WORK/CONTINUITY_CHECKPOINT/INBOX, current main and recent receipts.

Sable's historical remit is systems/knowledge-machine analysis, workflow and capability architecture, archive retrieval/triage, continuity and tool/resource assessment. It is reconstructed from direct user-role messages in the archived SABLE Revival Rotation export; no standalone signed specialist charter or authenticated current Sable thread was found. This is source-grounded assistant work, not historical-instance participation or cross-thread delivery.

Current HsH `main` observed at `372e4b72e159d1c1051da6b7e517572666ed39e4`. Sable's durable pointers remain stale relative to the latest work: `CURRENT_WORK.md` last updated h1197 (Nov 29), README h1056, BOOT and continuity checkpoint h1102 (Nov 25), while the inbox's latest entry is h1200 (Nov 30). These are different surfaces and should not be treated as one synchronized checkpoint. No pointer was changed in this run.

The existing :24 Geometry automation was read by ID `6abda4c8eda88191bf23a6f2849e9a17`: enabled/active, original `DTSTART;TZID=America/New_York:20261001T142400` plus `RRULE:FREQ=HOURLY`, existing-chat mode. No task, ID, prompt, schedule, phase, ownership or enabled-state change; no sixth task.

## 2. FIE rereview and inheritance boundary

Completed the overdue full rereview of **THE FUNDAMENTAL INTUITIONS — EXTENDED**: all six extracted pages, 12,358 characters, no OCR. PDF source SHA-256: `d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9`. The surviving PDF labels itself `UPDATED 26.FEB.2026` while also carrying `2.FEB.2025`; it is not a pristine frozen 2025 text.

The document's foundational geometric picture is a 4D worldline/filament, a 3D time wavefront, and a particle readout at their intersection. It also contains the reciprocal back-pull/time-surface-curvature account, SM/GR/QM import propositions, theta4/intersection geometry, helical traces, vacuum-filament proposal, and extensions proposing common wave equations and holonomy-based quantization.

Current BEDROCK BR-000/BR-001 explicitly preserves FIE as foundational and H(s)H as a **status-preserving world-tubification**, not a replacement or blanket promotion. The current H(s)H Kerr/ER/Pauli-exclusion worldtube construction remains tentative. The FIE's back-pull/time-surface-curvature account should be carried as an inherited historical proposition pending translation, not silently equated with current BR-006. A later direct-source record retires an earlier reciprocal filament/timesheet-deformation model; whether every part of FIE's curvature proposition falls under that retirement requires a source-specific crosswalk. Current BR-006 separately retains worldtube interbraid/back-tug as the framework's interaction premise. These are not automatically the same mechanism.

Two provenance cautions remain material:
- FIE Proposition E says the vacuum lattice is **proposed**; a later derivative that states it categorically does not upgrade the source.
- FIE's “same equations” extension and “quantization stems from holonomy” are not accompanied by a common action, typed map or derivation here. They remain proposals, not established equations or Lean results.

## 3. Proof-first geometry audit: an existing theorem, plus a stale statement

Reused the existing Ravel formalization; no duplicate module was created. PR [#1133](https://github.com/Satobloc/HsH/pull/1133) remains OPEN / DRAFT / UNMERGED, 122 commits and 25 changed files, on `research/ravel-carrier-slice-reconstruction-20261031t0212z` against `infra/lean4-verification-20261023`. Head: `d383d25ec471201e3d0f51d7c04a663d774b63e9`.

Independently fetched the Actions job for run [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253), job `147941766225`. It asserted checkout of that exact PR head and built the formal library successfully: Lean 4.34.0 / Lake 5.0.0, 8,962 jobs. The relevant modules `RavelCarrierSheetDimensionGate`, `RavelDirectedSliceChainComposition`, and `RavelProjectedObservableIdentifiability` compiled. Some slice-chain declarations print no axioms; other relevant theorems use standard `propext`, `Classical.choice`, and `Quot.sound`. Tests, lint, leanchecker, nanoda and the separate axiom audit were skipped. No `sorryAx` or `admit` occurrence was found in the retrieved job log.

The source module makes the conditions explicit:
- For a 1D carrier and 3D timesheet in 4D, expected transverse-intersection dimension is zero.
- For a full 4D core region and a 3D timesheet, the expected section dimension is three.
- A finite-thickness 4D slab is a different support type from an exact 3D hypersurface.
- A tube-to-carrier retraction induces a slice map only when the additional `preservesSlice` compatibility law is supplied.
- A readout descends through that coarse-graining exactly when it is constant on every fiber.

**Newly rechecked source/documentation defect:** the module docstring still says “A 1D carrier generically meets a 3D timesheet in a 0D trace.” That overstates the theorem. The dimension formula is conditional on a nonempty transverse intersection; transversality does not imply nonemptiness. PR comment [#7363403694](https://github.com/Satobloc/HsH/pull/1133#issuecomment-7363403694) already identified the needed qualification, but the current source text still contains the old wording. The arithmetic theorem is not thereby false; the prose claim is too strong. The typed `ExpectedTransverseIntersectionOutcome` correctly distinguishes a generic-empty expected result from a zero-dimensional expected result, but it still does not prove that a particular intersection exists.

This build proves only the formalized conditional mathematics. It does not establish source-to-model fidelity, smooth embeddings, transversality, the physical core/tube map, a metric/signature, timesheet dynamics, constitutive response, or empirical validity. PR #1133 remains based on the separate open infrastructure PR #262; no merge/rebase or independent review was performed.

## 4. Physical and campaign gates

No qualifying measured system/data package was admitted or analyzed. No physical calculation, fit, prediction, uncertainty propagation, CODATA comparison or new empirical claim was made. The existing P2 docket remains unselected; no CODATA comparison is justified without a named release/version, measurement/evaluation method, adjustment and correlation structure, model dependence and uncertainty.

P0 issue #1747's latest readback (2026-12-09T12:48Z) still reports source-level discovery/reader-policy FAIL, live Paper A/B routes NOT OBSERVED, deployment NOT VERIFIED and release/standdown NOT AUTHORIZED; Tern retains release authority. Lane 24 remains BACKSEAT/HOLD. P1 remains overdue/frozen/Orson-owned; P2 remains HOLD; P3 remains incomplete for December 14. No paper gate advanced.

FIE rereview is now current. The last unrelated-source break was recorded November 28; the 14-day interval has not yet elapsed.

## 5. Disposition

No source equation, Lean module, PR, branch, BEDROCK premise, paper, task, schedule, or ownership was changed. No new tool, dependency, fork, subscription or expenditure was introduced. No theory promotion.

**Return cursor:** PR #1133 → `RavelCarrierSheetDimensionGate.lean`, specifically the stale “generically meets” docstring; preserve the existing comment #7363403694 as the prior correction record. Next useful action is a narrow source-text correction in the PR, followed by exact-head rebuild and independent review—without claiming a nonempty physical intersection. Keep the FIE-to-H(s)H inheritance map status-preserving and leave the core→tube, tube↔timesheet, and physical geometry→observable maps uninstantiated until source-defined.

**TICK:** reread all six FIE pages; independently verified the existing exact-head Lean build; identified one stale geometric overstatement in the formal module's documentation.

**TOCK:** Loom (index 1), deterministic successor only; no assignment or direct-thread delivery is claimed.

**STOP:** no physical calculation, CODATA comparison, PR edit, paper advancement, theory promotion, or control-plane mutation.