# Sharpened global injectivity bound for the Euclidean 4DHH normal-disk tube

**Run:** `REVROT3-19-20261011:1721:s4`  
**Routing:** Aster (index 2) → Ariadne (index 3); routing labels only, not authenticated worker identities.  
**Status:** ASSISTANT-DERIVED CONDITIONAL GEOMETRY / ANALYTIC DERIVATION / LEAN NOT RUN / NO PHYSICAL IDENTIFICATION / NO THEORY PROMOTION.  
**Relation:** refinement of the sufficient global-injectivity condition published in issue #3457.

**Publication correction:** This is a formatting-only corrected rendition of the same mathematical result previously published at `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/aster-h1721-s4-sharpened-4dhh-injectivity-20261221t1748z-001.md`. It normalizes doubled LaTeX escape characters so inline and display mathematics render correctly. No mathematical statement, assumption, or result is changed.

## 1. General geometric setup

Let \(\gamma:[a,b]\to\mathbb R^4\) be a \(C^2\), unit-speed curve with tangent \(T(\ell)\) and curvature bound
\[
\|T'(\ell)\|\le K.
\]
Let \(e_0\) be a fixed unit vector and assume
\[
e_0\cdot T(\ell)\ge m>0.
\]
For each \(\ell\), let \(E_\ell:\mathbb R^3\to T(\ell)^\perp\) be a linear isometry. Define the closed normal-disk tube map
\[
F(\ell,y)=\gamma(\ell)+E_\ell y,\qquad \|y\|\le r.
\]

Define the normal-projection factor
\[
\rho=\sup_{\ell\in[a,b]}\|P_{T(\ell)^\perp}e_0\|
=\sup_{\ell}\sqrt{1-(e_0\cdot T(\ell))^2}.
\]
Then \(0\le\rho\le\sqrt{1-m^2}\).

## 2. Sharpened sufficient condition

For \(K>0\), a sufficient condition for global injectivity of \(F\) is
\[
\boxed{rK<1,\qquad \frac{2rK\rho}{m}<\frac{\pi}{2}.}
\]
If \(\rho=0\), the monotone coordinate alone separates distinct fibers, so injectivity follows directly. The \(K=0\) straight case is also injective.

### Derivation

Suppose
\[
F(\ell_1,y_1)=F(\ell_2,y_2),\qquad \ell_2>\ell_1,
\]
and set \(\Delta=\ell_2-\ell_1\).

Because \(E_\ell y\) is normal to \(T(\ell)\),
\[
|e_0\cdot E_\ell y|
=|P_{T(\ell)^\perp}e_0\cdot E_\ell y|
\le \rho r.
\]
Taking the \(e_0\) component of the collision equation therefore gives
\[
m\Delta
\le e_0\cdot(\gamma(\ell_2)-\gamma(\ell_1))
\le 2r\rho,
\]
hence
\[
\Delta\le\frac{2r\rho}{m}.
\]
The second assumed inequality implies \(K\Delta<\pi/2\).

The curvature bound gives
\[
T(\ell_1)\cdot T(\ell_1+u)\ge\cos(Ku)
\]
for \(0\le u\le\Delta\), so
\[
T(\ell_1)\cdot(\gamma(\ell_2)-\gamma(\ell_1))
\ge\int_0^\Delta\cos(Ku)\,du
=\frac{\sin(K\Delta)}{K}.
\]
The endpoint normal displacement satisfies
\[
|T(\ell_1)\cdot E_{\ell_2}y_2|
\le r\sin(K\Delta),
\]
because the angle between endpoint tangents is at most \(K\Delta<\pi/2\).

The assumed collision would therefore require
\[
\frac{\sin(K\Delta)}K\le r\sin(K\Delta).
\]
Since \(\Delta>0\) and \(K\Delta<\pi/2\), this implies \(rK\ge1\), contradicting \(rK<1\). Within a single fiber, \(E_\ell\) is an isometry, so it is injective there as well.

No differentiability or parallel-transport property of the chosen normal frame is needed for this set-theoretic injectivity argument; only fiberwise isometry and normality are used.

## 3. Corollary using only the monotone-coordinate lower bound

Since \(e_0\cdot T\ge m\),
\[
\rho\le\sqrt{1-m^2}.
\]
Thus, for \(0<m<1\), the following simpler sufficient condition is available:
\[
\boxed{
rK<1,\qquad
\frac{2rK\sqrt{1-m^2}}m<\frac{\pi}{2}.
}
\]
Equivalently,
\[
rK<\min\left(1,\frac{\pi m}{4\sqrt{1-m^2}}\right).
\]

This strictly weakens the earlier sufficient threshold \(rK/m<\pi/4\). The earlier condition implies both new inequalities, because \(m\le1\) and \(\pi/4<1\); the converse need not hold. At \(m=1\), unit speed forces \(T=e_0\) everywhere and \(K=0\), the straight case.

## 4. Explicit 4DHH corollary

For
\[
\gamma(s)=
\left(s,A_1\sin(k_1s+\phi_1),
A_2\sin(k_2s+\phi_2),
A_3\sin(k_3s+\phi_3)\right),
\]
the existing bounds are
\[
q_*=\sqrt{1+\sum_i(A_i k_i)^2},\qquad
K_*=\sqrt{\sum_i A_i^2k_i^4},\qquad m=1/q_*.
\]
Therefore
\[
\rho\le\sqrt{1-q_*^{-2}}.
\]
A sharpened explicit sufficient condition is
\[
\boxed{
rK_*<1,\qquad
2rK_*\sqrt{q_*^2-1}<\frac{\pi}{2}.
}
\]
The second inequality follows after substituting \(m=1/q_*\) into \(2rK_*\sqrt{1-m^2}/m<\pi/2\).

All quantities are dimensionless in combination: \(rK_*\) and \(rK_*\sqrt{q_*^2-1}\).

This remains a sufficient bound, not a necessary characterization of embedded tubes. It does not establish that any measured physical core satisfies it.

## 5. Verification boundaries

- Derivation: analytic, conditional on the stated curve, curvature, monotone-coordinate and normal-frame assumptions.
- Lean 4/Mathlib: not run. The existing PR #3235 remains draft/unmerged; its recorded selected modules compiled at an earlier exact head, while the full-library build failed in a separate module. This theorem is not in that PR.
- Numerical or physical calculation: none; no measured system or dataset is identified.
- Source translation: the Euclidean sinusoidal 4DHH ansatz remains an assistant-derived construction; this result does not authenticate it as a historical SAT-O action.
- No BEDROCK change, paper-gate advancement or theory promotion.

Lean formalization should first encode the projection estimate \(|e_0\cdot E_\ell y|\le\rho r\), then the separation bound, tangent-turn/chord inequalities, and contradiction. A Lean result would check only the formalized statement and assumptions, not source translation or physical truth.
