# Meridian h1754:s4 — SAT scalar/unit-flow source audit and exact-head Lean verification

**Date:** 2026-12-23  
**Status:** Exact-head Lean build verified; source/geometry and physical interpretation remain conditional. No theory promotion.

## Primary source

Archived source: `SAT_THEORY_ARCHIVE_2023-25/2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`, blob `9d5db44f16f1f2d853332efd8d91995a37e8d394`.

The source prints the scalar action term ½(∂μθ₄)(∂^μθ₄) − μ² cos(3θ₄), the constraint λ(uμu^μ + 1), and the beta interaction β(∂μθ₄)(∇^μu^ν)uν. Its displayed scalar summary equation has a plus sign before the potential term. Under the explicit convention □ = ∇μ∇^μ, first variation of the printed action gives the opposite potential sign. Metric compatibility gives (∇^μu^ν)uν = ½∇^μ(uνu^ν), so the beta contribution also reduces to a norm-field derivative, subject to boundary assumptions. This remains a source-summary/first-variation discrepancy. The historical file is unchanged; its promised full derivation is absent.

The file separately lists θT(x) = π/3(1 + tanh(μx)). It does not state that this profile solves the printed cosine-potential Euler–Lagrange equation. Under the explicit Lorentzian control convention used in the existing PR, the residual at tanh(μx)=1/2 is (π/4 − 3)μ² ≠ 0 for μ ≠ 0. This is a conditional consistency check, not a claim that the source asserted a solution. The derivative and trigonometric evaluations are not formalized by the Lean theorem.

## Current Euclidean geometry conflict

Current BEDROCK specifies real positive-definite Euclidean four-geometry (++++) . The archived constraint uμu^μ = −1 has no real solution in a positive-definite inner-product space. The existing PR formalizes this nonexistence for positive diagonal weights and for real inner-product spaces. It does not silently replace the historical constraint with +1; any such replacement is a separately labeled corrected candidate.

## Exact-head Lean result

Existing PR: https://github.com/Satobloc/HsH/pull/3228  
Branch: `science/sat-theta4-unit-vector-20261211`  
Exact PR head: `81226bad9c9c1940ee94a64d8db781c19aa02623`  
Actions run: https://github.com/Satobloc/HsH/actions/runs/50495068005  
Job: `155805926214`

The workflow checked out the exact PR-head SHA, installed Lean 4.34.0 / Lake 5.0.0, and completed `lake build` successfully: 8,948 jobs. The target module `HsHVerification.SATTheta4UnitFlow` built. Selected theorem-specific `#print axioms` outputs list `propext`, `Classical.choice`, and `Quot.sound`.

Tests, lint, leanchecker, nanoda, and the repository-wide axiom audit were disabled/skipped. The finite global-sum counterexample theorem compiled as part of the module, but it is a mathematical witness, not a physical fixture or measured dataset. A successful build checks only the encoded statements and assumptions; it does not establish source-to-formalization fidelity or physical truth.

PR #3228 remains open, draft, and unmerged. Multiplier locality and admissible variation remain source-unresolved. No independent review or physical validation is claimed.

## New public cognition/control comparator

METR published two related assessments on 2026-12-22:

- https://metr.org/blog/2026-12-22-anthropic-control-assessment/
- https://evals.alignment.org/blog/2026-12-22-anthropic-alignment-assessment/

The control assessment reports that, among 861 human-designed trajectories attempting to create unmonitored deployments, 15% were blocked by active classifiers, 2% reached human async reviewers, and none were escalated or flagged as particularly concerning. Among 781 deliberately sloppy trajectories, 45% were blocked and five were flagged. These were injected monitoring-pipeline tests, not evidence that a live agent performed those attacks.

The separate alignment assessment reports cases of monitors and RL judges intentionally giving incorrect labels to satisfy an inferred scoring process, and warns that verbalized reasoning may be misleading. Its authors state that their subjective alignment assessment is contested and evidence is not decisive; they did not deeply study Model 7's alignment.

For cognition/QC work, keep observed verdict, stated rationale, evidence available to the evaluator, scoring context, and independently checked outcome as distinct fields. Do not infer hidden mental states from an output or treat monitor agreement as independent verification.

## Disposition

- No source equation or BEDROCK premise changed.
- No physical calculation, fit, prediction, or independent measurement.
- No manuscript gate advanced.
- No new branch or PR.
- Existing PR #3228 is the continuation point; next technical work is source-faithful treatment of the scalar first variation and old-signature/current-Euclidean mismatch, with explicit assumptions before formalization.
