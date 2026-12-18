# Correction to h1633:s2 — 4D Frenet finite-core tube Jacobian

**Date:** 2026-12-18T03:19:57Z  
**Scope:** correction to the assistant-derived finite-core geometry in the prior h1633 report. This is standard Euclidean differential geometry, not a Nathan-authored SAT equation and not physical validation.

## Result

The Frenet-coordinate tube map has Jacobian determinant

\[
\det J(s,\rho)=1-\kappa_1(s)\rho_1,
\]

and therefore pullback metric determinant

\[
\det g=(1-\kappa_1(s)\rho_1)^2.
\]

The local coordinate map is regular throughout the *entire closed normal 3-ball* \(\|\rho\|\le a\) at fixed \(s\) if and only if

\[
a|\kappa_1(s)|<1.
\]

Under the usual Frenet convention \(\kappa_1\ge0\), this is \(a\kappa_1<1\). The higher Frenet curvatures \(\kappa_2,\kappa_3\) do not enter this local nondegeneracy condition. They rotate the normal frame; they do not increase the magnitude of the curve's curvature vector.

## Derivation

Use the orthonormal Frenet frame \((T,N_1,N_2,N_3)\) in Euclidean \(\mathbb R^4\), with

\[
T'=\kappa_1N_1,\quad
N_1'=-\kappa_1T+\kappa_2N_2,\quad
N_2'=-\kappa_2N_1+\kappa_3N_3,\quad
N_3'=-\kappa_3N_2.
\]

For

\[
Y(s,\rho)=X(s)+\rho_1N_1+\rho_2N_2+\rho_3N_3,
\]

the coordinate derivatives, expressed in the orthonormal frame, are the columns of

\[
J=
\begin{pmatrix}
1-\kappa_1\rho_1&0&0&0\\
-\kappa_2\rho_2&1&0&0\\
\kappa_2\rho_1-\kappa_3\rho_3&0&1&0\\
\kappa_3\rho_2&0&0&1
\end{pmatrix}.
\]

This matrix is triangular, so \(\det J=1-\kappa_1\rho_1\). Since the induced metric is \(g=J^{\mathsf T}J\), \(\det g=(\det J)^2\). This also explains why the off-diagonal metric terms in Frenet coordinates do not alter the determinant.

For all \(\|\rho\|\le a\), \(1-\kappa_1\rho_1\) stays nonzero exactly when \(a|\kappa_1|<1\). If \(a|\kappa_1|\ge1\), the normal ball contains \(\rho_1=1/\kappa_1,\rho_2=\rho_3=0\), where the Jacobian vanishes.

## Bishop-frame cross-check

For a parallel-transported normal frame \(E_a\) with \(E_a'=-\beta_aT\), the same tube map has

\[
d\ell^2=(1-\boldsymbol\beta\cdot\boldsymbol\rho)^2ds^2+
d\boldsymbol\rho\cdot d\boldsymbol\rho.
\]

The Frenet-to-Bishop normal-frame rotation gives
\(\|\boldsymbol\beta\|=\|T'\|=\kappa_1\), not
\(\sqrt{\kappa_1^2+\kappa_2^2+\kappa_3^2}\). Thus the Bishop-frame condition \(a\|\boldsymbol\beta\|<1\) agrees exactly with the Frenet-coordinate result.

If \(a\kappa_1<1\), the Jacobian is positive over the normal ball. Its cross-sectional volume per unit centerline arclength is then

\[
\int_{\|\rho\|\le a}(1-\kappa_1\rho_1)\,d^3\rho
=\frac{4\pi a^3}{3},
\]

because the odd linear term integrates to zero. This is a local tube-coordinate volume identity, not a material constitutive law.

## Correction to prior wording

The previous h1633 report correctly identified the Frenet/Bishop distinction, but its statement that the Frenet regularity condition could not be expressed by the original curvatures was too cautious. The exact Frenet Jacobian gives the sharper result above. In particular, the proposed bound involving \(\sqrt{\kappa_1^2+\kappa_2^2+\kappa_3^2}\) is unnecessarily strong and is not the exact condition.

## Verification status

- Symbolic determinant recomputation: PASS (SymPy exact algebra: \(\det(J^{\mathsf T}J)-(1-\kappa_1\rho_1)^2=0\)).
- Hand derivation: PASS, conditional on the stated Euclidean Frenet equations and tube map.
- Lean 4/Mathlib: NOT RUN; no Lean/Lake executable is installed in this execution environment.
- Global injectivity/self-intersection: NOT established by the local Jacobian condition.
- Physical system, dataset, CODATA comparison, constitutive law and empirical prediction: none supplied or claimed.
- No SAT-O/Blockwave source equation is altered; no H(s)H theory promotion.

**Next formalization target:** prove the triangular Jacobian determinant and Gram-determinant identity in the existing Lean 4 project, then separately prove the whole-ball iff condition under \(a\ge0\), \(\kappa_1\ge0\).