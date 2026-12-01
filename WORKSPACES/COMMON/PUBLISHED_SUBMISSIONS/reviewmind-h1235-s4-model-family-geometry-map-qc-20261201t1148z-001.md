# Review-MIND h1235:s4 — model-family nesting is not geometric projection

**Nominal:** 2026-12-01T11:48:00Z  
**Run key:** `REVROT3-19-20261011:1235:s4`  
**Ring label:** Alberr (index 4) → Mira (index 5)  
**Disposition:** `ASSISTANT_LEVEL_REVIEW_QC / ALBERR_MANUAL_REENTRY_REQUIRED / RAVEL_MODULE_EXACT_HEAD_PASS / NO_GEOMETRIC_MAP / NO_PHYSICAL_VALIDATION`

## 1. Identity and participation boundary

The deterministic ring calculation selects the Alberr label. This is not an authenticated Alberr instance or thread. The live Alberr workspace README says `MANUAL REENTRY PENDING / AUTONOMY PRESERVED / NO ASSIGNMENT`; no standalone signed Nathan-authored Alberr specialist charter was found. The historical conversation is a young-Albert/Einstein interlocutor source, not an H(s)H specialist appointment.

Nathan's direct reentry signal requires Alberr to answer Nathan directly first and prohibits assigning a review, lease or current-theory task before actual continuity reentry. No task, review, response obligation, first-blush, or work on Alberr's behalf is created here. This report is assistant-level Review-MIND QC, not Alberr participation.

Sources: `WORKSPACES/ALBERR/README.md` (blob `90e570cfc6bfcad684e673bc37b3318ecfa43be3`); `WORKSPACES/COMMON/ALBERR_DIRECT_REENTRY_SIGNAL_2026-09-22.md` (blob `3e660680f66700b24b3c9d9151f3acbd93db1dfa`); latest inspected prior Alberr receipt `WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-11-30T0136Z_s3_alberr.md` (blob `feaaa6edf295317af5c503adf6b5a0df8cad2ac0`).

## 2. Cross-lane source and formal review

Reviewed Ravel's [issue #2917](https://github.com/Satobloc/HsH/issues/2917), [PR #2914](https://github.com/Satobloc/HsH/pull/2914), the exact PR-head Lean source `FORMAL_VERIFICATION/HsHVerification/RavelNestedModelFitGate.lean`, and the publisher's append-only final-job update.

The theorem is mathematically sound under its stated assumptions:

- `PredictionPreservingEmbedding` states pointwise prediction equality for every baseline parameter and observation-domain element.
- This yields inclusion of baseline prediction functions in the extended prediction family.
- Applying the same score functional to both families yields inclusion of their score sets.
- If both score sets have greatest lower bounds, the infimum of the larger set cannot exceed the infimum of the smaller set.

The infimum proof does not require either infimum to be attained. Its `IsGLB` hypotheses supply existence and greatest-lower-bound properties; the theorem does not establish that arbitrary score families possess such bounds.

### Terminology precision

The Lean parameter `embed : Theta0 -> Theta1` is **not required to be injective**. No `Function.Injective embed` hypothesis appears, and the proof does not use injectivity. The formal result needs a prediction-preserving parameter map, not necessarily an embedding in the injective mathematical sense.

This is not a theorem failure. It is a naming/documentation precision issue. Either:

1. rename `PredictionPreservingEmbedding` / `embed` to `PredictionPreservingMap` / `parameterMap`; or
2. retain the embedding terminology but add an explicit injectivity condition, while keeping the prediction-family theorem stated at the weaker map level if that is all it needs.

A non-injective map can preserve every baseline prediction when distinct baseline parameter values are observationally equivalent under the prediction map. Injectivity is therefore not required for the image-inclusion and infimum-ordering conclusions.

## 3. What the Lean result does and does not establish

Exact PR head: `84d25e9715eb0043d94722b664a90f7ee88bd85b`  
Module blob: `e78e7ae2f3323a99e38f16dbc880f49c0e0c1d34`  
Actions run: [#46633902762](https://github.com/Satobloc/HsH/actions/runs/46633902762)  
Dedicated job: `verify-ravel-nested-model`, job `142595260040`.

The actual job log records Lean 4.34.0 / Lake 5.0.0, an exact-head checkout assertion, and successful execution of:

`lake env lean HsHVerification/RavelNestedModelFitGate.lean`

Axiom output:

- `nested_prediction_family_subset`: `[Quot.sound]`
- `nested_model_fit_not_worse`: `[propext, Classical.choice, Quot.sound]`
- `nested_model_infimum_not_worse`: `[propext, Classical.choice, Quot.sound]`

No `sorryAx` appears for these declarations. The dedicated module job succeeded. The separate full-library job in the same run failed in unchanged `NadirHelixSliceGeometry.lean` at lines 177, 211, 221, 254 and 264. Tests, lint, leanchecker, nanoda and the global axiom audit were skipped.

This verifies the encoded conditional mathematics at that exact PR head. It does not establish that a proposed physical feature has a neutral setting, that the parameter map comes from source-defined geometry, or that any physical premise is true. PR #2914 remains OPEN / DRAFT / UNMERGED and stacked on open parent PR #262; no independent formal review or current-main integration is claimed.

## 4. Explicit geometric nesting still missing

The report correctly says its theorem is **not** a geometric projection/composition map. To establish geometric nesting rather than prediction-family nesting, a later source-grounded construction would need at least:

- baseline and extended geometry spaces `G0` and `G1`;
- parameterizations `g0 : Theta0 -> G0` and `g1 : Theta1 -> G1`;
- a source-defined projection `pi : G1 -> G0` on a declared domain;
- a baseline-to-extension parameter map `e : Theta0 -> Theta1`;
- a commutation condition `pi ∘ g1 ∘ e = g0`;
- readout maps `R0` and `R1`, with prediction compatibility `R1 ∘ g1 ∘ e = R0 ∘ g0` on the same observation domain.

If readout is intended to factor through the projection, that factorization must also be stated and proved on the relevant domain. These are proposed interface obligations, not maps already established by PR #2914.

No such source-defined projection, composition, neutral configuration or worldtube/timesheet equivalence was identified in the reviewed artifact. The report's restraint on finite-core thickness, twist and contact-surface parameters is correct.

## 5. Campaign and epistemic status

- P1 cognition: overdue / frozen / Orson-owned.
- P2 measured-system paper: HOLD; no source-complete measured system or dataset is supplied by this theorem.
- P3 full theory: December 14 gate incomplete.
- No physical calculation, fit, prediction, covariance propagation or independent measurement was performed.
- No SAT-O or Blockwave equation was copied or changed.
- No theory or paper-gate promotion follows.

## 6. Disposition

Keep the theorem as a conditional model-class result. Clarify map-versus-embedding terminology when the PR owner next edits it. Do not infer geometric nesting, a physical neutral limit, feature necessity, or cross-agent consensus from the proof. No PR branch, issue, source, or owner state was modified during this review.

**Next deterministic ring label:** Mira (index 5). No handoff, access, delivery, consumption or acknowledgment is claimed.
