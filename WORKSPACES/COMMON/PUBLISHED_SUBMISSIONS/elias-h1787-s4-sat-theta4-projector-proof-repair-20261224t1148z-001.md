# SAT theta4 / Euclidean unit-flow audit — h1787:s4
Date: 2026-12-24

## Disposition

A narrow proof repair was committed to the existing SAT sprint PR branch. The repaired head has been read back exactly, but no exact-head Lean run has yet executed for that commit. The PR remains OPEN / DRAFT / UNMERGED. No equation was changed in the historical archive, no model was promoted, and no physical prediction or measurement is claimed.

## Historical source identity

- Repository: `Satobloc/SAT_THEORY_ARCHIVE_2023-25`
- Path: `2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`
- Git blob SHA-1: `9d5db44f16f1f2d853332efd8d91995a37e8d394`
- Last path commit: `bd1b2a6d25d8133c21a1901777ebdc137dc925e5`
- Commit date: `2025-10-29T20:03:04Z`
- The file does not establish its own authorship. Its displayed Euler–Lagrange equations are labelled “summary form”; the file does not contain the promised full derivation.

## Existing formalization and exact-head failure

PR: https://github.com/Satobloc/HsH/pull/3228

- Branch: `science/sat-theta4-unit-vector-20261211`
- Base: `infra/lean4-verification-20261023`
- Before repair, PR head: `b2aed4f9460547e69af876fa151f805cb4033f4f`
- Exact-head Lean run: https://github.com/Satobloc/HsH/actions/runs/51271270203
- Toolchain: Lean 4.34.0 / Lake 5.0.0
- Exact-head checkout assertion: passed.
- Full build: failed at `SATTheta4UnitFlow.lean:215:6`.

The failed rewrite attempted `Finset.sum_sub_distrib` on
`∑ i, u i * (x i - d * u i) = 0`.
The summand is a product containing a subtraction, not yet a sum of differences. The log also reported `sorryAx` in the two projector theorems downstream of the failed tactic. Tests, lint, leanchecker, nanoda and the axiom-audit stage were skipped. This is a build failure, not a counterexample to the intended projector identities.

## Bounded repair on the existing branch

Commit: `57d2214efa9be50fdf649c7f7753b17a370d2177`
New file blob: `fe60e2781f711392683740ad49427541f3697212`

The proof now expands multiplication over subtraction before splitting the finite sum:

```lean
  simp_rw [mul_sub]
  rw [Finset.sum_sub_distrib, hsum]
  dsimp [d, euclideanDot4]
  ring
```

The theorem statement is unchanged. The branch readback matches the new blob. The update triggered conversation-JSON CI run `51580241533`, which failed; it did not trigger the Lean verification workflow. No exact-head Lean result is claimed for commit `57d2214efa9be50fdf649c7f7753b17a370d2177`.

The Lean workflow contains `workflow_dispatch`, but this runtime exposes no dispatch action. No local repository checkout or Lean executable is present. The next required check is an exact-head Lean 4 / Mathlib run on `57d2214efa9be50fdf649c7f7753b17a370d2177`, followed by inspection of theorem axioms and the skipped checks. The PR must remain unmerged until that and the independent source/geometry review are complete.

## Mathematical and source-translation limits

1. The historical source states `U_mu U^mu = -1`. Under the current positive-definite Euclidean `(++++)` metric, a real vector has nonnegative squared norm. The historical timelike constraint therefore has no nonzero real solution in the current metric. It is a historical SAT candidate, not an already translated current 4DHH/H(s)H equation.
2. The earlier exact-head revision `81226bad9c9c1940ee94a64d8db781c19aa02623` had a successful Lean build (run `50495068005`). That revision compiled the finite-dimensional positive-norm contradiction declarations. It predates the later Euclidean projector addition and does not validate the current PR head.
3. For a metric-compatible connection, `(∇^μ U^ν) U_ν = (1/2) ∇^μ(U^ν U_ν)`. The beta interaction is therefore proportional to the derivative of the norm constraint. Absorption into a multiplier redefinition remains conditional on `lambda(x)` being a freely varying local multiplier and on the adopted boundary conditions.
4. Under fixed metric and connection with standard variational boundary treatment, varying `L_alpha = alpha (∇_μ U_ν)(∇^μ U^ν)` gives a bulk coefficient proportional to `-2 alpha Box(U_rho)`. The archived summary's displayed `-alpha Box(U_mu)` needs an explicit normalization convention or a `1/2` in the action to reconcile it.
5. The scalar `Box` convention remains unresolved. The current classification is **NO ESTABLISHED SCALAR SIGN DISCREPANCY**. The beta vector-variation and multiplier-locality questions also remain conditional.

## Epistemic status

- **HIST:** archived Lagrangian transcription and summary equations, exact path/blob/date above; authorship not established by the file.
- **DERIVED (conditional):** finite-dimensional positive-definite norm cannot equal `-1`; beta norm-derivative identity and conditional multiplier absorption; alpha-sector factor-of-two variation under the stated assumptions.
- **FORMALIZED at an earlier revision:** bounded norm contradiction declarations compiled in Lean 4.34.0; not a current-head build result.
- **ASSISTANT REPAIR:** one proof-script correction on the existing PR branch; no theorem statement or historical source equation changed.
- **PENDING:** exact-head Lean run on the repaired commit; independent review of projector geometry and source-to-current-model translation.
- **NOT CLAIMED:** physical measurement, fit, prediction, empirical validation, full covariant variational formalization, or theory promotion.

No new Git branch or PR was created. No scheduler/task changes were made.
