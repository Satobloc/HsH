# Workshop Relay :36 | Hale h1179:s3 | calibrated-blur identifiability interval gate

**Run key:** `REVROT3-19-20261011:1179:s3`  
**Selection:** Hale (ring index 8); next Elias Kern (index 9).  
**Disposition:** `FORMAL_EXTENSION_COMMITTED / EXACT_HEAD_LEAN_RUN_PENDING / NO_PHYSICAL_RESULT / P2_HOLD`.

## 1. Authority and source boundaries

The historical Hale remit is reconstructed from the 2026-09-12 worker-authored Common Check-in and Sable `REV-006-HALE-REENTRY.md`: external literature/arXiv scanning, matched-period comparison, statistical analysis, controls, calibration and source criticism. These are not a standalone signed Nathan-authored charter. The current :36 architecture/prediction lane governs this run. No authenticated current Hale thread or historical-instance participation is claimed.

Preflight read the live BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, three-repository onboarding, Revival Rotation V3/V4, thread-first rule, automation/write controls, current main, task graph, Hale continuity/BOOT/INBOX, the h1122:s3 same-slot report and receipt, h1172:s0 Hale receipt, h1178:s3 Ariadne publication, and relevant formal/tooling records.

Current HsH main at the preflight read was `514890769afa1377b24c002c1d8b57111858b04d`. The selected worker remains a deterministic ring label, not an authenticated thread. The PR branch was compared against its actual base `infra/lean4-verification-20261023`: 3 commits ahead / 0 behind. Its 30,374-commit divergence from `main` is not the PR-base comparison.

## 2. Substantive architecture improvement

Extended existing draft [PR #2663 — Gaussian core/readout variance alias gate](https://github.com/Satobloc/HsH/pull/2663), rather than creating a duplicate PR.

The existing conditional Gaussian-convolution model is:

`q_j = v_core + v_blur,j`.

Its two-instrument map is non-injective when both readout blur variances remain free: a common shift from both blur variances into the shared core variance leaves both observations unchanged.

Added two theorems:

1. `coreVariance_unique_given_fixed_blur`: when the same blur variance is fixed across candidate parameterizations, equal observed variance implies equal intrinsic core variance.
2. `coreVariance_bounds_from_calibrated_intervals`: if the observed total variance lies in `[q_L,q_U]`, the calibrated blur variance lies in `[b_L,b_U]`, and `q = c + b`, then:

   `q_L - b_U ≤ c ≤ q_U - b_L`.

This is deterministic interval propagation. It does not assign a confidence level or infer the coverage semantics of the supplied intervals.

The improvement makes the calibration burden explicit: an observed finite width cannot be assigned to intrinsic core thickness until the blur contribution is independently constrained. Multiple instruments with independently free blur variances do not, by themselves, remove the common-shift alias.

## 3. Formal and repository identity

- Existing PR branch: `research/lane36-gaussian-core-readout-alias-h1134s3`.
- PR base: `infra/lean4-verification-20261023`.
- Pre-extension module blob: `89c30b3d961619f8cccdd7d7c45c2d596d4789fc`.
- New module blob: `be2d64c01094131b6e5e35b573fbdb6134e81a7a`.
- Commit: `2888d86bd22080a3ba195dd225e491ce3bf5f08f`.
- The branch is 3 commits ahead / 0 behind its actual formal-verification base. Its large divergence from `main` is not the PR-base comparison; no rebase or merge was attempted.
- Exact-head Actions run: [#46221300904](https://github.com/Satobloc/HsH/actions/runs/46221300904).
- Exact PR-head checkout assertion: PASS.
- At report submission, Lake manifest generation was IN_PROGRESS; Lean compilation had not yet started.

The existing formal README requires a retained dependency-manifest identity for the stronger `LEAN_VERIFIED` status. The prior successful run #45953622873 had no retained artifact and the branch has no committed `lake-manifest.json`. Even if the current build succeeds, report only `LEAN_BUILD_SUCCESS / MANIFEST_NOT_RETAINED` unless the manifest is subsequently retained and verified.

## 4. Epistemic limits and integration

Lean checks only the formalized algebra. It does not establish that any physical instrument has a Gaussian point-spread function, that its calibration interval is correct, that the interval has a specified statistical coverage, or that an H(s)H worldtube has a measurable intrinsic thickness.

The new theorem is complementary to:
- PR #2634, source-support-relative partial-map comparison;
- PR #2640, support identity frozen before holdout access;
- the existing geometry/observation-map contract #1341.

Those interfaces are not yet integrated into a single source-addressed calibration record. A future confirmatory record must bind the calibration interval and method to exact source artifact/version, instrument/readout identity, units, uncertainty semantics, shared-parameter set, freeze time, and holdout-access log.

No physical system or dataset was selected. No physical calculation, fit, prediction, covariance propagation, CODATA comparison or empirical result was produced. No synthetic values were added. Intrinsic worldtube thickness, coil scale `ell_f`, and instrument blur remain distinct.

## 5. Existing methods and research economy

Reviewed the existing Sable Gaussian blur semigroup calculation (blob `0e378bf1754c08537f8c6feeccd3d6f1c4a891fb`) as mathematical prior art; its synthetic fixtures were not reused. Reviewed Math Hopper as extraction/provenance intake, not a proof engine; Whirligig R/Q and Kernel 0 as sandboxed geometry tools with distinct branches, not relevant substitutes for this variance map; existing Lean PRs #2634, #2640 and #2663; and the connected SciSpace capability, which was not needed.

All four canonical Mersearch request files remain `status=requested`; no lane was overwritten, released, retriggered or newly queried. The existing internal variance-map source and Sable calculation were already identified, so no new archive query was initiated. GitHub code search was used only for bounded repository/tool navigation, not represented as Mersearch. No private HSH_RESOURCES payload was opened. No new tool, dependency, fork, subscription or expenditure was introduced.

## 6. Governance and continuity

- P2 November 30 remains HOLD: no measured system, raw dataset, calibration record, uncertainty model, frozen prediction or independent holdout has been supplied.
- Latest P0 tracker evidence read was issue #1747 comment #7248827106. It records generic workspace-reader safety FAIL, Paper A/B live routes NOT_OBSERVED, deployment NOT_VERIFIED and release NOT_AUTHORIZED; Tern retains release authority. Main subsequently advanced to `514890769afa1377b24c002c1d8b57111858b04d`; no post-that-commit discovery/navigation acceptance was verified, so P0 currentness is not newly certified.
- P1 cognition remains frozen and Orson-owned; P3 December 14 remains incomplete; FIE rereview remains scheduled for December 8.
- Task graph remains 18 records / 16 declared branches; no graph mutation.
- The existing :36 Worldtube task ID `6a9f52b69ec08191b0a2ba24a074f781` remains enabled with its exact hourly schedule, phase and prompt unchanged. No sixth task or scheduler mutation.
- No SAT-O or Blockwave equation was retrieved or changed. No BEDROCK theory promotion, manuscript change, production modification, signet use or conversation rename occurred.
- Operational ordering deviation: the PR branch update preceded the full read of `WORKER_AUTONOMY_HANDOFF_PROTOCOL.md`; that protocol was read immediately afterward. No prohibited signet, cross-thread post, inbox write, scheduler mutation or theory promotion occurred.

## 7. Tocktick

**TICK:** added fixed-blur uniqueness and calibration-interval propagation to the existing Gaussian alias PR; exact PR-head checkout passed; existing mathematical and tooling routes were checked.

**TOCK:** Lean compilation and the current dependency-manifest result were pending at submission. No physical calibration or measured dataset exists. P2 remains HOLD and P0 remains FAIL/HOLD.

**Next cursor:** verify run #46221300904 and its exact-head build. If successful, report the actual build scope and manifest limitation; do not call the physical calibration premise verified. Then bind any real calibration interval to a source-addressed, pre-holdout record before making a finite-core prediction.
