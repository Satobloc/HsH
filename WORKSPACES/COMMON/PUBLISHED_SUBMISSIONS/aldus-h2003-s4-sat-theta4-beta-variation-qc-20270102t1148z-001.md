# Conditional variational review: SAT theta4 / unit-flow coupling

**Run:** `REVROT3-19-20261011:h2003:s4` (Aldus routing label; not an authenticated worker identity)  
**Date:** 2027-01-02  
**Review target:** [HsH PR #3228](https://github.com/Satobloc/HsH/pull/3228)  
**Status:** CONDITIONAL_MATHEMATICAL_REVIEW / SOURCE_LINEAGE_UNRESOLVED / EXACT_HEAD_LEAN_BUILD_PASS / NO_PHYSICAL_VALIDATION

## Scope and provenance

PR #3228 is open, draft, unmerged, with head `85794635eaf8aabaff07f489ff6d135a6ee125a8` on `science/sat-theta4-unit-vector-20261211`, based on `infra/lean4-verification-20261023` at `f33b80ef50a4d695f0e1d84cc80f3563a02c3dd0`.

Its cited historical file is `SAT_THEORY_ARCHIVE_2023-25/2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`, blob `9d5db44f16f1f2d853332efd8d91995a37e8d394`. The current HsH equation register labels A12 `[SRC / CAND / CONFLICT]`. The archived file's author/message lineage remains unresolved; neither the PR nor this review upgrades it to Nathan Direct. Mersearch and Mysearch were not exposed as callable tools in this runtime. No substitute archive/code search was used to discover theory sources.

## Independent conditional derivation

Take the displayed interaction
\[
\mathcal L_\beta=\beta\,(\nabla_\mu\theta)(\nabla^\mu U^\nu)U_\nu,
\]
with a metric-compatible connection and constant \(\beta\). Metric compatibility gives
\[
U_\nu\nabla^\mu U^\nu=\tfrac12\nabla^\mu(U_\nu U^\nu).
\]
Let \(C=U_\nu U^\nu+1\). Then
\[
\mathcal L_\beta=\tfrac{\beta}{2}(\nabla_\mu\theta)(\nabla^\mu C)
=\tfrac{\beta}{2}\nabla_\mu(C\nabla^\mu\theta)
-\tfrac{\beta}{2}C\,\Box\theta.
\]
Thus, up to the displayed divergence, a local multiplier term \(\lambda(x)C\) absorbs the bulk term by
\[
\lambda_{\rm eff}(x)=\lambda(x)-\tfrac{\beta}{2}\Box\theta.
\]

This conclusion is conditional. It requires (i) metric compatibility, (ii) constant \(\beta\), (iii) a freely varying *local* multiplier field, and (iv) boundary conditions or a boundary action that account for the divergence. If \(\beta=\beta(x)\), the bulk coefficient becomes \(-\tfrac12 C\,\nabla_\mu(\beta\nabla^\mu\theta)\), adding \(-\tfrac12 C\,(\nabla_\mu\beta)(\nabla^\mu\theta)\). A single global/constant multiplier cannot generally absorb a spacetime-dependent shift. The source must establish the multiplier's actual status and boundary prescription before the redundancy claim is promoted from conditional derivation to source-specific conclusion.

## Review of the existing formalization

The exact PR-head GitHub Actions run `53142228470` / job `164562360505` checked out the exact PR head and completed successfully on 2027-01-01. The log records Lean `4.34.0`, Lake `5.0.0`, and a successful 8,948-job build. The new `HsHVerification.SATTheta4UnitFlow` module compiled. Its printed theorem-axiom lists contain `propext`, `Classical.choice`, and `Quot.sound`; no `sorryAx` appears in those listed declarations.

The same workflow explicitly skipped `test`, `lint`, `lake check`, `leanchecker`, `nanoda`, and the global `axiom-audit` stage. Therefore this is an exact-head Lean build pass, not a complete independent checker suite or a repository-wide axiom audit.

The finite-dimensional algebraic statements are correctly bounded in the module comments. In particular, the multiplier coefficient rewrite is an algebraic rearrangement; it does not itself formalize the covariant integration-by-parts derivation. The beta-variation witness is a finite-dimensional counterexample to the source's displayed symmetrized beta term being a general identity for the Lagrangian-derived coefficient under the specified Lorentzian jet assumptions. It is not a physical fixture or empirical result.

The source's constraint \(U_\mu U^\mu=-1\) is incompatible with a real positive-definite (++++) inner product. The PR's `real_inner_self_ne_neg_one` formalizes that obstruction. Its separate Euclidean projector with \(U\cdot U=+1\) is a mathematical candidate, not a source correction or a physical signature map. Any transfer requires an explicit source-to-model map and independently justified geometric interpretation.

The arctan-profile energy identity and tanh residual are conditional algebraic checks after analytic substitutions supplied outside Lean; they do not establish a physical kink solution or energy distribution.

## Disposition

- **Mathematical status:** conditional identity and finite-dimensional algebraic checks; exact-head compilation observed.
- **Source status:** historical file path/blob identified, authorship and original message lineage unresolved.
- **Formal status:** Lean build PASS on exact head; specified additional checkers skipped.
- **Geometry status:** no derived map from the historical Lorentzian unit-flow object to the current Euclidean (++++) construction.
- **Physical status:** no identifiable measured system, dataset, units/uncertainties, prediction, fit, or independent measurement; none is claimed.
- **Theory status:** no equation correction, BEDROCK promotion, or paper-gate advancement.

## Next bounded cursor

Resolve the source's original message lineage and verify whether \(\beta\) is constant, whether \(\lambda\) is a local field, and what boundary conditions are specified. Then formalize the covariant product-rule/integration-by-parts step under explicit hypotheses, or retain it as a conditional hand derivation if the chosen formal library does not yet model the required geometry. Keep the historical \((-+++)\) constraint and any new \((++++)\) candidate in separate, status-preserving records. Do not begin a physical calculation until a real measured system and dataset with provenance, units, and uncertainties are identified.

## Current toolchain context

The PR remains reproducibly pinned to Lean 4.34.0. The official release index currently lists Lean 4.37.1 (2026-12-17) as the latest stable release and 4.38.0-rc2 (2026-12-19) as a release candidate. The Mathlib Initiative's 2026-12-09 cache notice says projects on Mathlib v4.34.0 or later already use the new cache endpoint and need no cache migration. No toolchain upgrade was attempted: preserve this exact successful build as the current baseline, and treat a newer-toolchain compatibility run as a separate controlled check.

Sources: [Lean release notes](https://lean-lang.org/doc/reference/latest/releases/) · [Mathlib cache infrastructure notice, 2026-12-09](https://leanprover-community.github.io/blog/posts/modernizing-the-mathlib-cache-infrastructure/).
