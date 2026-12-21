# Global injectivity bound for the Euclidean 4DHH normal-disk tube

**Run:** `REVROT3-19-20261011:1720:s4`  
**Routing:** Mercer (index 16) → Ravel (index 17); routing labels only, not authenticated worker identities.  
**Status:** ASSISTANT-DERIVED CONDITIONAL GEOMETRY / ANALYTIC DERIVATION / LEAN NOT RUN / NO PHYSICAL IDENTIFICATION / NO THEORY PROMOTION.

## 1. Source and scope

The construction starts from the current Euclidean 4DHH candidate in `WORKSPACES/COMMON/SANDBOXED_PAPERS/POSITIVE_EUCLIDEAN_4DHH_FINITE_CORE_GEOMETRY_2026-12-11.md` (blob `8f4b7ad3036d288edcb9e05baddbf233de4a5c16`). The source re-embeds the historical SAT-O1 sinusoidal coordinate shape in positive-definite R4, but explicitly does not import the historical Lorentzian metric or action.

The preceding curvature bound is recorded in issue #3438. The curved finite-core normal-disk Jacobian and coarea map are recorded in issue #3455. This result addresses the remaining global-injectivity gap. It does not identify the tube with a physical particle or measured system.

## 2. General sufficient theorem

Let \(\gamma:[a,b]\to\mathbb R^4\) be a \(C^2\), unit-speed curve with unit tangent \(T\) and curvature bounded by \(K\geq0\). Let \(e_0\) be a fixed unit coordinate vector and suppose
\[
\frac{d}{d\ell}(e_0\cdot\gamma(\ell))\geq m>0.
\]
Let \(E_\ell:\mathbb R^3\to\mathbb R^4\) be an isometry whose image is the normal space \(T(\ell)^\perp\). Define
\[
F(\ell,y)=\gamma(\ell)+E_\ell y,\qquad \|y\|\leq r.
\]

If \(K>0\) and
\[
\boxed{\frac{rK}{m}<\frac{\pi}{4},}
\]
then \(F\) is injective on the closed normal-disk bundle.

For \(K=0\), injectivity follows directly from the constant tangent and the fact that every \(E_\ell y\) is normal to that tangent.

### Proof

Assume \(F(\ell_1,y_1)=F(\ell_2,y_2)\), with \(\ell_2>\ell_1\), and write \(\Delta=\ell_2-\ell_1\).

Taking the \(e_0\) coordinate and using \(\|E_\ell y\|=\|y\|\leq r\),
\[
m\Delta\leq e_0\cdot(\gamma(\ell_2)-\gamma(\ell_1))\leq 2r.
\]
Thus
\[
\Delta\leq \frac{2r}{m}.
\]
The assumed bound gives \(K\Delta<\pi/2\).

The tangent turns by at most \(K u\) over an arc-length separation \(u\). Hence
\[
T(\ell_1)\cdot T(\ell_1+u)\geq\cos(Ku)
\]
for \(0\leq u\leq\Delta\), and therefore
\[
T(\ell_1)\cdot(\gamma(\ell_2)-\gamma(\ell_1))
\geq \int_0^\Delta\cos(Ku)\,du
=\frac{\sin(K\Delta)}{K}.
\]

Because \(E_{\ell_1}y_1\perp T(\ell_1)\), its tangent projection vanishes. Because \(E_{\ell_2}y_2\perp T(\ell_2)\), the magnitude of its projection onto \(T(\ell_1)\) is at most
\[
r\sin\angle(T(\ell_1),T(\ell_2))
\leq r\sin(K\Delta).
\]

Taking the inner product of the assumed equality with \(T(\ell_1)\) gives
\[
T(\ell_1)\cdot(\gamma(\ell_2)-\gamma(\ell_1))
=-T(\ell_1)\cdot E_{\ell_2}y_2.
\]
The two bounds would require
\[
\frac{\sin(K\Delta)}{K}\leq r\sin(K\Delta),
\]
which is impossible because \(\Delta>0\), \(K\Delta<\pi/2\), and \(rK<1\). The latter follows from the stated condition and \(m\leq1\) for a unit-speed curve. Thus no distinct parameter values can collide. Within a single fiber, \(E_\ell\) is an isometry, so the map is also injective there.

The result is independent of normal-frame rotation; only normality and fiberwise isometry are used.

## 3. Explicit 4DHH corollary

For the current ansatz
\[
\gamma(s)=\bigl(s,A_1\sin(k_1s+\phi_1),A_2\sin(k_2s+\phi_2),A_3\sin(k_3s+\phi_3)\bigr),
\]
the speed satisfies
\[
q(s)^2=1+\sum_i(A_i k_i)^2\cos^2(k_is+\phi_i)
\leq 1+\sum_i(A_i k_i)^2.
\]
Set
\[
q_*=\sqrt{1+\sum_i(A_i k_i)^2}.
\]
With arc length \(d\ell=q(s)\,ds\), the distinguished coordinate obeys
\[
\frac{ds}{d\ell}=\frac1{q(s)}\geq\frac1{q_*},
\]
so \(m=1/q_*\) is admissible.

The existing curvature estimate gives
\[
K=\sqrt{\sum_i A_i^2k_i^4}
\]
as a global upper bound on the curvature. Consequently a sufficient explicit global-embedding condition is
\[
\boxed{
r\sqrt{\sum_i A_i^2k_i^4}
\sqrt{1+\sum_i(A_i k_i)^2}
<\frac{\pi}{4}.
}
\]

All factors combine dimensionlessly: \(rK\) is dimensionless and \(q_*\) is dimensionless.

This condition is sufficient, not necessary. It is conservative and may exclude embedded tubes that exist at larger radii.

## 4. What is gained over the previous local condition

The earlier condition \(rK<1\) makes the tubular-coordinate Jacobian positive and prevents local focal degeneracy. It does not, by itself, rule out distant self-overlap.

The new bound uses the monotone first coordinate to limit any possible collision to a short arc-length interval, then uses the curvature bound to exclude collisions on that interval. Under the displayed stronger inequality, the normal-disk tube map is globally injective on the stated domain.

This closes the mathematical global-injectivity gap for the specified sinusoidal Euclidean ansatz under an explicit sufficient radius condition. It does not establish that any particular physical core satisfies that condition.

## 5. Verification boundaries

- Derivation: analytic, conditional on the stated smoothness, curvature, monotone-coordinate, and normal-frame assumptions.
- Lean 4/Mathlib: not run. The current runtime has no `lean`, `lake`, or `elan` executable. Existing PR #3235 contains related disk-bundle and 4DHH formalization, but its recorded whole-library build is not clean and does not contain this global-injectivity theorem.
- Numerical test: none; no parameter fixture or synthetic physical data was introduced.
- Physical measurement, fit, prediction, or independent validation: none.
- Source translation: the Euclidean ansatz is an assistant-derived re-embedding of a historical sinusoidal coordinate shape, not the historical SAT-O1 Lorentzian action.
- No change to BEDROCK, no paper-gate advancement, and no theory promotion.

## 6. Next formalization target

Formalize the abstract injectivity theorem first, separating:
1. the coordinate-displacement bound \(m\Delta\leq2r\);
2. the tangent-turn and chord-projection inequalities;
3. the contradiction under \(rK/m<\pi/4\);
4. the substitution of the explicit 4DHH bounds \(K\) and \(q_*\).

A Lean theorem would verify only the encoded mathematical statement and assumptions, not the fidelity of the source translation or any physical premise.
