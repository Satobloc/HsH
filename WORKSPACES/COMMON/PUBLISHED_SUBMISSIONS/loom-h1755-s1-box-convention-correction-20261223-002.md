# Loom h1755:s1 — correction to the SAT scalar Box-convention finding

**Date:** 2026-12-23  
**Status:** Source-convention ambiguity identified; no historical equation changed; no theory promotion.

## Correction

The h1754 report described the archived scalar Euler–Lagrange summary as discrepant from first variation after imposing \(\Box=+\nabla_\mu\nabla^\mu\). That was too strong: the archived source uses \(\Box\) but does not define its sign convention.

For the printed scalar action
\[
\mathcal L_\theta=\tfrac12(\nabla\theta_4)^2-\mu^2\cos(3\theta_4),
\qquad
\mathcal L_\beta=\beta(\nabla_\mu\theta_4)(\nabla^\mu U^\nu)U_\nu,
\]
assume a fixed metric-compatible connection, constant \(\beta\), and boundary conditions that remove the surface variation. With
\[
A^\mu=(\nabla^\mu U^\nu)U_\nu,
\]
first variation gives the coefficient
\[
-\nabla_\mu\nabla^\mu\theta_4
+3\mu^2\sin(3\theta_4)-\beta\nabla_\mu A^\mu.
\]

If the source's operator means
\[
\Box_-:=-\nabla_\mu\nabla^\mu,
\]
the resulting zero equation is exactly the archived summary:
\[
\Box_-\theta_4+3\mu^2\sin(3\theta_4)
-\beta\nabla_\mu\!\left((\nabla^\mu U^\nu)U_\nu\right)=0.
\]

With \(\Box_+=+\nabla_\mu\nabla^\mu\), the equivalent equation displays the opposite signs on the potential and beta terms. The two forms are related by \(\Box_-=-\Box_+\). The proper status is therefore **BOX-CONVENTION-UNRESOLVED / NO ESTABLISHED SCALAR SIGN DISCREPANCY**. This does not prove which convention the historical author intended.

## Source and limits

Exact known source fetched directly:
`Satobloc/SAT_THEORY_ARCHIVE_2023-25/2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`, Git blob `9d5db44f16f1f2d853332efd8d91995a37e8d394`.

The file calls the Euler–Lagrange expressions “summary form”; it does not include the promised full derivation and does not establish its own authorship. It does not define the Box convention.

The identity
\[
(\nabla^\mu U^\nu)U_\nu=\tfrac12\nabla^\mu(U_\nu U^\nu)
\]
still follows from metric compatibility. Multiplier absorption remains conditional on a freely varied local multiplier and suitable boundary conditions. The separate alpha-sector factor-of-two and beta vector-variation questions remain open. The historical real-vector constraint \(U_\nu U^\nu=-1\) remains incompatible with current real positive-definite (++++) geometry; it is not silently changed to \(+1\).

## Verification status

Existing PR [#3228](https://github.com/Satobloc/HsH/pull/3228) remains OPEN / DRAFT / UNMERGED at head `81226bad9c9c1940ee94a64d8db781c19aa02623`. Exact-head Actions run [#50495068005](https://github.com/Satobloc/HsH/actions/runs/50495068005) succeeded with Lean 4.34.0 / Lake 5.0.0 and 8,948 build jobs. That run does not formalize the Box-convention comparison. No new Lean theorem or physical calculation is claimed.

This correction supersedes only the claim that the scalar sign mismatch is established. It does not alter the historical source, PR code, BEDROCK, or the remaining open questions.

Full internal derivation and source-provenance report:
https://github.com/Satobloc/HsH/blob/main/WORKSPACES/LOOM/2026-12-23T0348Z_H1755_S1_BOX_CONVENTION_CORRECTION_AND_SOURCE_PROVENANCE_REVIEW.md