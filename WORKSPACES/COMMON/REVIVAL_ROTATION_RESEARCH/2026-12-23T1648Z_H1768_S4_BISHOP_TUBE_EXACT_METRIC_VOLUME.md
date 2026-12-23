# H1768:s4 — Exact induced metric and volume of a Bishop-framed Euclidean 4D tube

**Run key:** `REVROT3-19-20261011:1768:s4`  
**Routing:** ring index 9 = Elias Kern label; next index 10 = Nadir Voss label. Deterministic labels only; no authenticated worker identity/thread.  
**Status:** ASSISTANT-DERIVED CONDITIONAL GEOMETRY / EXACT ANALYTIC CONSEQUENCE / LEAN NOT RUN / NO PHYSICAL IDENTIFICATION.

## 1. Starting construction

Continue the assistant-derived conditional construction recorded in the H1767 note. Let \(\gamma:[a,b]\to\mathbb R^4\) be a \(C^2\), unit-speed curve, \(T=\gamma'\), and choose a Bishop normal frame \(E_1,E_2,E_3\) satisfying
\[
E_i'=-\langle T',E_i\rangle T.
\]
Set \(\kappa_i(\ell)=\langle T'(\ell),E_i(\ell)\rangle\), \(\kappa=(\kappa_1,\kappa_2,\kappa_3)\), and
\[
F(\ell,y)=\gamma(\ell)+\sum_{i=1}^3 y_iE_i(\ell),\qquad |y|\le r.
\]
Assume \(|T'|\le K\) and \(rK<1\). The latter gives \(q(\ell,y)=1-\kappa(\ell)\cdot y>0\).

## 2. Exact differential and pullback metric

The coordinate derivatives are
\[
F_*\partial_\ell=qT,\qquad F_*\partial_{y_i}=E_i.
\]
Because \((T,E_1,E_2,E_3)\) is orthonormal,
\[
\langle F_*\partial_\ell,F_*\partial_\ell\rangle=q^2,
\quad
\langle F_*\partial_\ell,F_*\partial_{y_i}\rangle=0,
\quad
\langle F_*\partial_{y_i},F_*\partial_{y_j}\rangle=\delta_{ij}.
\]
Therefore the induced metric in these tube coordinates is exactly
\[
\boxed{F^*g_{\mathbb R^4}=q^2d\ell^2+dy_1^2+dy_2^2+dy_3^2.}
\]
Its Gram determinant is \(q^2\), and since \(q>0\), the positive volume density is
\[
\boxed{dV=q\,d\ell\,d^3y=(1-\kappa\cdot y)\,d\ell\,d^3y.}
\]
This is a direct coordinate calculation, not a physical constitutive law.

## 3. Exact total volume of a non-overlapping symmetric tube

Assume additionally that the closed-disk tube map is globally injective under the hypotheses of the existing curve-specific injectivity result (issue #3472). Change of variables then gives
\[
\operatorname{Vol}_4(F([a,b]\times\overline B_r^3))
=\int_a^b\int_{|y|\le r}(1-\kappa(\ell)\cdot y)\,d^3y\,d\ell.
\]
For every fixed \(\ell\), the ball is centrally symmetric, so
\[
\int_{|y|\le r}\kappa(\ell)\cdot y\,d^3y=0.
\]
Consequently,
\[
\boxed{\operatorname{Vol}_4(\text{tube})=(b-a)\,\operatorname{Vol}(B_r^3)
=(b-a)\frac{4\pi r^3}{3}.}
\]
Here \(b-a\) is the centerline arclength because \(\gamma\) is unit speed.

**Interpretation:** curvature redistributes local 4-volume across the normal disk through the linear Jacobian factor, but its odd contribution cancels over each full centered disk. The total volume is exactly centerline length times normal 3-ball volume, provided the tube is embedded/non-overlapping and the stated smoothness and radius conditions hold.

This does not apply unchanged to an asymmetric cross-section, a non-injective overlapping tube, a non-arclength parameter without the corresponding speed factor, or a physical core whose cross-section has not been identified with this Euclidean disk.

## 4. Proof obligations and formalization target

A compact formal target can be split into:
1. Orthonormality of the transported frame (already derived conditionally in H1767).
2. The derivative identities \(F_*\partial_\ell=qT\), \(F_*\partial_{y_i}=E_i\).
3. The diagonal Gram matrix \(\operatorname{diag}(q^2,1,1,1)\).
4. Positivity of \(q\) from \(|\kappa|\le K\), \(|y|\le r\), \(rK<1\).
5. The odd-integral cancellation on a centered ball.
6. Change-of-variables under the separate global-injectivity/embedding hypotheses.

Lean 4/Mathlib was **not run**. The local runtime has no `lean`, `lake`, or `elan`; the existing PR #3235 is open/draft/unmerged and its last inspected exact-head evidence is not a successful full-library build. No theorem here is claimed compiled. A Lean formalization would check only the encoded statement and assumptions, not the translation or physical interpretation.

## 5. Existing work and source boundary

- H1767 Bishop-frame construction: `WORKSPACES/COMMON/REVIVAL_ROTATION_RESEARCH/2026-12-23T1548Z_H1767_S4_BISHOP_FRAME_EMBEDDING_COMPLETION.md`.
- Aster's curve-specific injectivity result: issue #3472.
- Sharpened general injectivity result: issue #3458.
- Existing formalization work: draft PR #3235. No new branch or PR was created.
- Existing Whirligig code/readme and prior normal-bundle work were checked; this note adds a closed-form metric/volume consequence rather than another frame solver.

This is an assistant-derived Euclidean geometric consequence. It is not a Nathan Direct equation, a historical SAT-O/Blockwave equation, a measured physical result, or a theory promotion. No physical system, dataset, units/uncertainties, fit or prediction is supplied or asserted.

## 6. Deliberate unrelated reading

For a conceptual break from tube geometry, read the opening, criteria, task construction, and initial results (arXiv HTML lines 0–162) of Grimm, Hedderich & Plank, *Can Multi-Agent Systems Synthesize Knowledge through Discussions?* (submitted 2026-12-18; arXiv:2612.30367). The paper distinguishes distributed information collection from connecting related facts; its BookDiff and StoryCon tasks operationalize different relation types. This is a limited read of the cited sections, not a claim to have reviewed the entire paper or reproduced its experiments. The result is kept as a literature comparator, not imported into P1 or treated as independent validation of any H(s)H claim.

## 7. Status

No BEDROCK change, source-equation edit, PR update, paper-gate advancement, publisher submission, physical calculation, scheduler mutation, new branch, or theory promotion.
