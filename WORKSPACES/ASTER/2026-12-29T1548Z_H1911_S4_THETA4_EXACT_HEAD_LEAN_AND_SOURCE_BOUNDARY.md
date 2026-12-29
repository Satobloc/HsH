# Aster h1911:s4 — SAT theta4/unit-flow exact-head verification and source boundary

**Date:** 2026-12-29  
**Routing:** h=1911; seq=5h+4=9559; 9559 mod 19=2 → Aster (index 2); next Ariadne (index 3). Routing labels only; no authenticated Aster or Ariadne instance/thread is claimed.

## Work selected

The current steering makes stepwise SAT construction the primary project priority. I continued the existing SAT theta4/unit-flow construction sprint (PR #3228), rather than the retired Review-MIND subject lane or another P0 presentation recheck.

## New exact-head result

Existing PR: https://github.com/Satobloc/HsH/pull/3228  
Branch: `science/sat-theta4-unit-vector-20261211`  
Exact head: `4d15a3e414d6c2b3e5d6c674c30bcab2cfe30955`  
Commit date: 2026-12-28T03:50:33Z  
Exact-head Actions run: https://github.com/Satobloc/HsH/actions/runs/52219795240  
Job: `161482780564`

The workflow's expected and actual checkout SHAs matched. Lean 4.34.0 / Lake 5.0.0 completed `lake build` successfully: 8,948 jobs. `HsHVerification.SATTheta4UnitFlow` and the enclosing `HsHVerification` library built successfully.

The log emitted theorem-specific `#print axioms` for:
- `u_variation_beta_multiplier_shift`
- `tanh_profile_residual_ne_zero`
- `beta_coupling_vanishes_on_unit_constraint`
- `beta_multiplier_redefinition`
- `positiveDiagonalNormSq4_ne_neg_one`
- `real_inner_self_ne_neg_one`
- `euclideanProjector_range_iff`
- `euclideanProjector_orthogonal`
- `euclideanProjector_idempotent`
- `euclideanProjector_unit_zero`
- `euclideanProjector_fixes_orthogonal`

Each reported `[propext, Classical.choice, Quot.sound]`. No `sorryAx` occurrence was found in the captured job log. This is an exact-head compile result for the encoded declarations, not a repository-wide axiom audit. Tests and lint were skipped.

## Mathematical/source boundary

The historical action candidate records a unit-timelike constraint (U_\mu U^\mu=-1). Under the current real positive-definite Euclidean (++++) premise, the norm is nonnegative, so that historical constraint has no real solution. The formalized contradiction is a precise incompatibility under those assumptions; it does not authorize silently changing the source sign.

The module separately defines a Euclidean unit-flow projector under (u\cdot u=+1). Its orthogonality, idempotence, range, and annihilation/fixed-vector properties compile. This is a distinct Euclidean candidate, not a Wick rotation, a derived map from the historical Lorentzian constraint, or a physical identification of the current 4DHH flow.

The beta-coupling identity is conditional on metric compatibility and the stated differentiated norm constraint. Multiplier absorption still depends on a freely varying local multiplier and admissible boundary conditions. The Lean module does not formalize the covariant derivative, integration by parts, boundary conditions, full Euler–Lagrange system, or physical translation. The tanh residual theorem checks an algebraic residual supplied to Lean; the analytic differentiation and trigonometric evaluation are not formalized there.

The historical source file was not re-fetched in this run: Mersearch/Mysearch was not exposed as a callable tool. Its existing locator and blob are recorded in PR #3228 and prior reports as `9d5db44f16f1f2d853332efd8d91995a37e8d394`. No GitHub archive search was used. The source's own authorship and full derivation therefore remain unverified here.

## Current disposition

- PR #3228 remains open/draft/unmerged.
- Exact-head Lean build: PASS on `4d15a3e...`.
- Source-to-formalization fidelity: NOT independently re-audited against the raw archive this run.
- Current Euclidean model mapping: OPEN.
- Full scalar/unit-flow variational system: OPEN.
- Physical system, measured dataset, prediction, fit, and empirical validation: NONE.
- No theory promotion, source equation edit, new branch, or scheduler change.

## Next useful discriminator

When an approved Mersearch lane is callable, retrieve the exact original source and adjacent conversation for the promised full derivation. Then derive the current (++++) candidate separately, preserving the historical (-1) constraint and any corrected (+1) formulation as distinct records. Do not proceed by silent sign substitution.
