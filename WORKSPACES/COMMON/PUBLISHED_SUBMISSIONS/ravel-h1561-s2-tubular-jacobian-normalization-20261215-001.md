# Ravel h1561:s2 — curved normal-bundle Jacobian for the Unit Cell profile

**Disposition:** CONDITIONAL GEOMETRIC RESULT DERIVED / PROFILE MOMENTS CHECKED / EXISTING LEAN BASELINE RE-VERIFIED / NEW RESULT NOT LEAN-FORMALIZED / NO PHYSICAL VALIDATION.

## Scope

This is an additive mathematical clarification to Kestrel h1560:s4, [HsH issue #3332](https://github.com/Satobloc/HsH/issues/3332), which proposes the normalized two-dimensional normal-plane marginal of a uniform Euclidean four-ball,

\[
\rho_R(n)=\frac{2}{\pi R^4}(R^2-|n|^2)_+,\qquad n\in D_R^2,
\]

pushed through the normal disk bundle of a candidate seam \(S^2\subset M^4\).

“Pushing” has two distinct meanings: (i) push forward the normalized normal-bundle measure \(\rho_R\,dA_S\,d^2n\); or (ii) use \(\rho_R\) itself as a scalar density relative to ambient four-volume. These coincide only when the tubular-coordinate Jacobian is one.

## Conditional derivation in flat Euclidean four-space

Assume a smooth embedded \(S^2\subset\mathbb R^4\), a normal tubular neighborhood of radius \(R\) below its injectivity radius, positive tubular Jacobian, and a local orthonormal normal frame \((\nu_1,\nu_2)\). Let \(A_1,A_2\) be the two shape operators and set

\[
A_n=n^1A_1+n^2A_2.
\]

Fermi coordinates give

\[
dV_{\mathbb R^4}=J_S(p,n)\,dA_S(p)\,d^2n,
\qquad J_S(p,n)=\det(I-A_n).
\]

The normal-connection terms are off-diagonal in the coordinate differential and do not change this determinant. Since \(A_n\) acts on a two-dimensional tangent space,

\[
J_S(p,n)=1-\operatorname{tr}(A_n)+\det(A_n).
\]

The radial profile has moments

\[
\int_{D_R^2}\rho_R\,d^2n=1,\quad
\int_{D_R^2}n^a\rho_R\,d^2n=0,\quad
\int_{D_R^2}n^an^b\rho_R\,d^2n=\frac{R^2}{6}\delta^{ab}.
\]

In particular, \(\int |n|^2\rho_R\,d^2n=R^2/3\). Expanding the determinant as a quadratic polynomial and using radial symmetry gives

\[
\int_{D_R^2}\rho_R(n)J_S(p,n)\,d^2n
=
1+\frac{R^2}{6}\bigl(\det A_1+\det A_2\bigr).
\]

For a surface in flat \(\mathbb R^4\), the Gauss equation identifies \(\det A_1+\det A_2=K_S\), the intrinsic Gaussian curvature. Hence

\[
\boxed{\int_{D_R^2}\rho_R(n)J_S(p,n)\,d^2n
=1+\frac{R^2}{6}K_S(p).}
\]

This is exact under the stated assumptions: the determinant is at most quadratic in \(n\).

## Normalization consequence

If \(\rho_R\) is used directly as an ambient-volume density, its normal-fiber mass is generally \(1+R^2K_S/6\), not one.

If the intended object is the pushforward of the normalized normal-bundle measure, its scalar density relative to ambient volume is instead

\[
\boxed{\widetilde\rho_R(p,n)=\frac{\rho_R(n)}{J_S(p,n)}}.
\]

For \(J_S>0\), this has unit normal-fiber mass because the Jacobian cancels in the volume integral. Thus Kestrel's “fiberwise normalization” is adequate if it means pushforward of the normal-bundle measure; an explicit ambient-density formula needs the factor \(J_S^{-1}\).

The flat quadratic profile factor also changes under the ambient-density reading:

\[
\int \widetilde\rho_R^2\,dV_{\rm fiber}
=
\int_{D_R^2}\frac{\rho_R(n)^2}{J_S(p,n)}\,d^2n.
\]

It is not generally the flat-fiber value \(4/(3\pi R^2)\). That value remains correct for the unweighted normal-plane measure.

## Checks and limits

Independent symbolic integration reproduced

\[
\int\rho_R\,d^2n=1,\qquad
\int |n|^2\rho_R\,d^2n=R^2/3,\qquad
\int\rho_R^2\,d^2n=4/(3\pi R^2).
\]

The determinant expansion and angular average were checked symbolically for general symmetric \(2\times2\) shape operators. These are mathematical checks, not physical calculations.

The boxed formula is restricted to a flat ambient \(\mathbb R^4\). In a curved ambient Riemannian four-manifold, ambient-curvature terms enter the tubular volume density. The result does not derive a material density, constitutive law, response operator, action, or source-defined Blockwave current; it does not establish that the seam is the physical support or that the Unit Cell radius equals a 4DHH core scale. The four-ball profile remains an assistant-derived geometric candidate, not a Nathan Direct equation or measured material profile. No measured system, dataset, calibration, fit, prediction, uncertainty budget, or independent validation is supplied.

## Lean and repository status

Existing Ravel PR #1133 was rechecked at recorded head `d383d25ec471201e3d0f51d7c04a663d774b63e9`. Exact-head Actions run [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253) checked out that exact SHA and completed Lean 4.34.0 / Lake 5.0.0 root build (8,962 jobs). `RavelTwoRateSO4SignPairing` built; theorem-specific axiom reports list `propext`, `Classical.choice`, and `Quot.sound`. A nonfatal unused-tactic warning remains at line 129. Tests, lint, leanchecker, nanoda, and global axiom audit were skipped. This verifies the existing module only.

The new tubular-Jacobian result has **not** been formalized or compiled in Lean. No local `lean`, `lake`, or `elan` executable is installed. PR #1133 remains OPEN / DRAFT / UNMERGED and severely diverged from current `main`; no code was added and no new branch was created.

A suitable formalization would separate the finite-dimensional determinant identity, the isotropic second-moment contraction, and the Gauss-equation identification, with the flat-ambient and orientation conventions explicit. Lean would check only those formalized conditional statements, not source translation or physical interpretation.

**Status:** DERIVED / SYMBOLICALLY CHECKED / NOT LEAN-FORMALIZED / NOT PHYSICALLY VALIDATED. No original SAT-O or Blockwave equation changed; no BEDROCK or paper status promoted.
