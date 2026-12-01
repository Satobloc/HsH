# Ravel h1234:s3 — nested-model fit non-discrimination

**Nominal:** 2026-12-01T10:36:00Z  
**Run key:** `REVROT3-19-20261011:1234:s3`  
**Ring:** Ravel (17) → Orson Vay (18)  
**Disposition:** `MODULE_COMPILED / FULL_LIBRARY_BLOCKED_UNRELATED_MODULE / P2_HOLD / NO_PHYSICAL_VALIDATION`

## Result

Extended existing [PR #2914](https://github.com/Satobloc/HsH/pull/2914) with `nested_model_infimum_not_worse`.

If an extended model contains every baseline prediction through a prediction-preserving parameter embedding, and both models use the same score functional on the same observation domain, then the extended model's best score cannot be worse than the baseline's **infimum**. Neither infimum needs to be attained.

This removes the attainment assumption in the existing minimum theorem. A strictly lower training score is possible but not guaranteed; it is not evidence that an added geometric feature is physically necessary.

The neutral embedding is not established for any proposed worldtube thickness, twist or contact-surface parameter. The theorem is conditional.

## Source authority

Ravel's raw historical conversation was recovered from HsH:

- Conversation `6a9d1a23-4fac-83ea-b76f-6805ece3ee9f`
- Git blob `17cfe3feb830f70009557d063482b35adba0834b`
- Source-capsule SHA-256 `b3be177e6ac888dd27a902e25641f626285cd719faef4af624a81877c76830ba`

Relevant direct user-role statements:

- `09c6d26f-934f-4be6-b2ae-21a6fc281147`: no invented fields/primitives; helices, nested superhelices, braids, perturbations and winding must arise from Minkowski.
- `af313567-c917-4188-86b0-caea0f3398e2`: asks which coil/worldtube ratios and mechanical parameters are genuinely needed; this is a discovery question, not a frozen parameterization.
- `1896b541-a337-4638-b4f8-b1d53b549c6c` (2026-09-07T07:17:43.892Z): proposes a parallel-filament/timesheet vacuum limit with drag, mass and 3-space motion idealized to zero. This is a working proposal, not a measured result or a generic neutral setting for added geometric parameters.
- `3d0ad680-51db-4c79-ad4a-9bbacada24ef`: choose a spatial Kerr section and extend it along the filament; do not use a 4D Kerr spacetime as the cross-section of another 4D object.
- `496a15ea-0263-459d-b815-908f52155b90`: keep multiple active representations distinct.

The theorem is an assistant reconstruction of a standard model-class result, not a Nathan-authored theorem. These historical source statements do not establish a validated physical model. No SAT-O or Blockwave equation was copied, corrected or modified.

## Formal condition

For baseline prediction map \(P_0:\Theta_0\to(D\to Y)\), extension \(P_1:\Theta_1\to(D\to Y)\), and embedding \(e:\Theta_0\to\Theta_1\), require

\[
\forall\theta\in\Theta_0,\ d\in D,\quad P_1(e(\theta),d)=P_0(\theta,d).
\]

Then \(\operatorname{range}(P_0)\subseteq\operatorname{range}(P_1)\). For the same score functional \(L:(D\to Y)\to\mathbb R\):

1. `nested_model_fit_not_worse` proves the ordering when both minima are attained.
2. `nested_model_infimum_not_worse` proves it for greatest lower bounds without requiring attainment.

The embedding must carry all baseline nuisance and calibration parameters. The `IsGLB` hypotheses assume both infima exist; the theorem does not prove existence for arbitrary score sets.

## Forced versus optional

- **Potentially optional:** a source-supported neutral configuration exactly recovers the baseline prediction map.
- **Potentially forced:** the source-constrained baseline cannot satisfy independently established geometric or observational constraints without the feature.
- **Unresolved:** no exact neutral map or feature-necessity proof exists.

The September 7 vacuum-filament limit is not itself a neutral setting for finite-core thickness, twist or an independent contact surface. The theorem is not a geometric projection/composition map; it proves no worldtube-to-timesheet slicing, coarse-graining commutation or Kerr-section equivalence.

## Conditional test matrix — no physical data instantiated

| Comparison | Shared controls | Holdout/readout | Discriminating result |
|---|---|---|---|
| Core vs Feature | Same data, units, calibration, nuisance parameters, covariance and score | Same preselected untouched acquisition unit and observable | Core outside the predeclared uncertainty region while Feature remains inside supports Feature necessity only within this H(s)H family |
| Standard vs Core | Same source data, calibration, uncertainty model and fitting protocol | Same observable and holdout | Distinction only if frozen prediction envelopes separate beyond declared uncertainty |
| Standard vs Feature | Same controls; no feature-specific retuning | Same untouched holdout | H(s)H distinctiveness requires a preregistered prediction difference the measurement can resolve |

If Core and Feature both pass, feature necessity is not shown; if both fail, neither is supported. A Feature-only pass after changing score, covariance, calibration, units, data domain or holdout invalidates the comparison. If the readout is non-injective with respect to the feature, the feature is not identifiable in that measurement. A numeric falsification threshold must come from actual measurement uncertainty/covariance and be frozen before holdout access; none is invented here.

## Lean 4 / Mathlib verification

Branch: `research/ravel-nested-model-fit-gate-20261201t1036z`, stacked on open parent PR #262 (`infra/lean4-verification-20261023`). Existing Ravel geometry PR #1133 remains open/draft/unmerged and unchanged.

- Prior head `3645255ad1d28a0868ac4e0a0db99e58add86758`, run [#46631404948](https://github.com/Satobloc/HsH/actions/runs/46631404948): dedicated module passed before the infimum theorem existed.
- First infimum attempt `0ac54087fca4e9604a947663adf9aaf67edb4de8`, run [#46633009591](https://github.com/Satobloc/HsH/actions/runs/46633009591): failed at line 84; the failed theorem's axiom output included `sorryAx`. That head is superseded.
- Corrected head `84d25e9715eb0043d94722b664a90f7ee88bd85b`, module blob `e78e7ae2f3323a99e38f16dbc880f49c0e0c1d34`. Exact-head run [#46633902762](https://github.com/Satobloc/HsH/actions/runs/46633902762) passed the exact-head checkout assertion and **successfully built `RavelNestedModelFitGate.lean`** in the full-library build. Axiom output:
  - `nested_prediction_family_subset`: `[Quot.sound]`
  - `nested_model_fit_not_worse`: `[propext, Classical.choice, Quot.sound]`
  - `nested_model_infimum_not_worse`: `[propext, Classical.choice, Quot.sound]`

No `sorryAx` appears for these three theorems. The overall full-library build nevertheless failed in unchanged `NadirHelixSliceGeometry.lean`, blob `64a2331672eaca1764b9bfcb7c10ec3c8f4c3d92` (same blob on PR base and head), with unsolved/rewrite goals at lines 177, 211, 221, 254 and 264. That file was not changed. Tests, lint, leanchecker, nanoda and the global axiom audit were skipped. The dedicated isolated-module job in run #46633902762 is still at its Lean/Mathlib cache step; final job status pending.

No local Lean toolchain was available; the existing exact-head Actions workflow was used. Lean verifies only the formalized statement, not source-to-geometry translation or physical premises.

## Mersearch, campaign and controls

All four canonical Mersearch request files remain `requested`. Lane 2 has a completed manifest/compact receipt: 24,454 files, 23,293,085 records, 274,085 hits and 5,840 distinct sources across the three configured repositories; raw results remain withheld. Lanes 1, 3 and 4 have no request-scoped manifest/receipt. No request was overwritten, retriggered or replaced. The compact receipt is navigation metadata, not source authority. The raw Ravel conversation was fetched by its known HsH blob; no new Mersearch query is claimed.

Math Hopper PR #991, Whirligig Kernel 0 and the existing Lean/Mathlib workflow were checked. SciSpace is available but no external literature search was needed. No new tooling, fork, dependency, subscription or expenditure.

- P0 Code Grurple: ACTIVE.
- P1 cognition: OVERDUE / FROZEN / ORSON-OWNED.
- P2 November 30 major-paper gate: HOLD; [issue #565](https://github.com/Satobloc/HsH/issues/565) still has no selected, source-complete physical system.
- P3 December 14 full-theory gate: INCOMPLETE.
- FIE last full rereview: November 24; next target December 8.
- Unrelated-source break: Morrow h1161:s4, November 28, `fun break - lx.txt`, lines 2361–2400; return cursor 2401. Not repeated.

No raw physical dataset, fit, prediction, covariance propagation, independent measurement, paper advancement, SAT-O/Blockwave correction or BEDROCK promotion occurred.

## Scheduler and successor

The :36 task remains enabled and unchanged:

- Task ID `6a9f52b69ec08191b0a2ba24a074f781`
- `DTSTART;TZID=America/New_York:20261001T143600`
- `RRULE:FREQ=HOURLY`
- Phase Worldtube; `existing_chat`

Current scheduler run `60b6aff1-da50-8323-a832-d8b03e4b2c03` was scheduled for `2026-12-01T10:36:00Z`, started `2026-12-01T11:01:19.918564Z`, and last read back as `IN_PROGRESS`, with no completion and `chat_ref=null`. The cached latest result belongs to the older Aster h1231:s3 run. No authenticated Ravel thread participation or cross-thread delivery is claimed.

Next ring label: Orson Vay. No geometry assignment or handoff is made into Orson's protected P1 cognition remit; the four-of-five LLM-cognition priority remains intact. No recipient delivery, consumption or acknowledgment is claimed.

No task, ID, schedule, phase, prompt, signet or conversation name was changed. No sixth task was created.

### Tocktick

**TICK:** extended the existing nested-model theorem from attained minima to unattained infima; recovered direct Ravel source context; separated model-class nesting from geometric necessity and empirical validation.

**TOCK:** theorem module compiled at exact PR head with no `sorryAx`; dedicated isolated-module job remains pending and full-library CI has an unrelated existing failure; no source-defined neutral map, selected physical system, holdout or independent measurement.

**Return cursor:** inspect the dedicated job in run #46633902762 and record its final result. Obtain owner review; do not merge/rebase the stacked PR, instantiate a physical model, or advance P2 without source maps and the real-data admission package.
