# H1767:s4 — Completing the Euclidean 4DHH normal-disk tube as an embedded tube

**Run key:** `REVROT3-19-20261011:1767:s4`  
**Routing:** index 4 = Alberr label; next index 5 = Mira label. Deterministic labels only. Alberr's manual reentry remains unestablished; this is an assistant-run generalist geometry note, not an Alberr response or assignment.  
**Status:** ASSISTANT-DERIVED CONDITIONAL GEOMETRY / ANALYTIC LEMMA / LEAN NOT RUN / NO PHYSICAL IDENTIFICATION / NO THEORY PROMOTION.

## 1. Why this extension

The current published injectivity chain is:
- Mercer, issue #3457: global injectivity under a coefficient-only sufficient bound.
- Aster, issue #3458: sharpened bound using the actual normal projection factor.
- Aster, issue #3472: curve-specific values of speed-direction and curvature extrema.

Issue #3472 explicitly notes that the argument uses only fiberwise isometry and normality; it does not establish continuity or parallel transport of the normal frame. The following construction supplies a continuous differentiable normal frame and, under the already-stated local radius condition, upgrades the set-theoretic injective tube map to a topological embedding.

This is an auxiliary geometric completion. It does not change the published inequalities or the historical SAT-O source status.

## 2. Bishop normal frame in Euclidean four-space

Let \(\gamma:[a,b]\to\mathbb R^4\) be \(C^2\) and unit speed, with \(T=\gamma'\) and \(|T'|\le K\).

Choose an orthonormal basis \(E_1(a),E_2(a),E_3(a)\) of \(T(a)^\perp\). Solve the linear ODE system
\[
E_i'(\ell)=-\langle T'(\ell),E_i(\ell)\rangle T(\ell),
\qquad i=1,2,3.
\]

Because \(T\) is \(C^1\), this system has a unique \(C^1\) solution on the compact interval.

The normality invariant is preserved:
\[
\frac{d}{d\ell}\langle E_i,T\rangle
=-\langle T',E_i\rangle\langle T,T\rangle
+\langle E_i,T'\rangle=0.
\]
Since \(\langle E_i(a),T(a)\rangle=0\), each \(E_i(\ell)\) remains normal.

The orthonormality invariant is also preserved:
\[
\frac{d}{d\ell}\langle E_i,E_j\rangle
=-\langle T',E_i\rangle\langle T,E_j\rangle
-\langle T',E_j\rangle\langle E_i,T\rangle=0.
\]
Thus \(E_1,E_2,E_3\) remain an orthonormal basis of the three-dimensional normal space. This is the Bishop/relatively-parallel normal frame. The initial orthonormal basis remains a fixed global O(3) choice; the ODE introduces no additional parameter-dependent rotation within the normal fibers.

Define the linear isometry
\[
E_\ell y=\sum_{i=1}^3 y_iE_i(\ell),\qquad y\in\mathbb R^3.
\]

## 3. Immersion condition

Take a positive radius \(r>0\) and define the closed normal-disk tube map
\[
F:[a,b]\times\overline B_r^3\to\mathbb R^4,
\qquad F(\ell,y)=\gamma(\ell)+E_\ell y.
\]

Its fiber derivatives are \(\partial_{y_i}F=E_i\). Its longitudinal derivative is
\[
\partial_\ell F
=T+\sum_i y_iE_i'
=\left(1-\sum_i y_i\langle T',E_i\rangle\right)T.
\]

By Cauchy–Schwarz,
\[
\left|\sum_i y_i\langle T',E_i\rangle\right|
\le |y|\,|T'|\le rK.
\]
Therefore, if
\[
\boxed{rK<1,}
\]
then
\[
1-\sum_i y_i\langle T',E_i\rangle\ge 1-rK>0.
\]
The longitudinal derivative is nonzero and parallel to \(T\), while the three fiber derivatives span \(T^\perp\). Hence \(dF\) has rank four everywhere (with the natural one-sided tangent interpretation at the interval boundary).

## 4. Embedding consequence

Assume in addition the global-injectivity hypotheses of Aster's issue #3458 or the curve-specific specialization in issue #3472. In particular, retain both:
\[
rK<1,
\qquad
\frac{2rK\rho}{m}<\frac\pi2,
\]
for \(K>0\), \(m>0\), and the stated monotone-coordinate and curvature bounds. The straight/\(\rho=0\) cases retain their separate treatment.

Then:
1. the Bishop-frame construction makes \(F\) continuous (indeed \(C^1\));
2. the existing analytic argument supplies injectivity under its displayed hypotheses;
3. the domain \([a,b]\times\overline B_r^3\) is compact;
4. \(\mathbb R^4\) is Hausdorff.

A continuous injective map from a compact space into a Hausdorff space is a homeomorphism onto its image. The assumption \(r>0\) is needed for the domain to be four-dimensional; at \(r=0\), the object degenerates to the centerline. Together with the rank-four differential, this gives a \(C^1\) embedded tube (as a compact four-dimensional manifold with boundary/corners in the usual domain sense).

**Result:** under the stated conditional hypotheses, the finite normal-disk tube is not merely a pointwise injective set map; it admits a regular Bishop-frame realization as an embedded tube.

## 5. What this does not establish

- It does not prove that the historical SAT-O1 curve is Nathan's complete modern 4DHH construction.
- It does not supply a physical core radius, measured system, dataset, fit, prediction or independent observation.
- It does not establish a physical Kerr worldtube or identify the normal-disk tube with a particle.
- It does not change the curve-specific sufficient radius condition; it only supplies the regular normal-frame realization needed for the embedding conclusion.
- Lean 4/Mathlib was not run. The local runtime has no `lean`, `lake` or `elan` executable, and the connected GitHub interface available in this run exposes workflow reads but no workflow-dispatch action. No formal verification is claimed.

## 6. Lean target decomposition

A formalization should separate:
1. ODE existence for the three frame vectors;
2. preservation of \(\langle E_i,T\rangle=0\);
3. preservation of \(\langle E_i,E_j\rangle=\delta_{ij}\);
4. the derivative formula for \(F\);
5. rank four under \(rK<1\);
6. compact-domain plus Hausdorff-target embedding from continuity and injectivity.

The analytic global-injectivity theorem and the frame/immersion theorem should remain distinct formal statements. Lean would check only the encoded definitions, hypotheses and conclusions, not the source translation or physical premises.

## 7. Source and control references

- Aster, curve-specific refinement: https://github.com/Satobloc/HsH/issues/3472
- Aster, sharpened injectivity argument: https://github.com/Satobloc/HsH/issues/3458
- Mercer, earlier global bound: https://github.com/Satobloc/HsH/issues/3457
- Existing Lean infrastructure/formalism PR (draft, unmerged): https://github.com/Satobloc/HsH/pull/3235
- Current project source boundary: `WORKSPACES/COMMON/NATHAN_DIRECT_2026-12-11_CURRENT_RESEARCH_EXECUTION_AND_WORKER_ALLOCATION.md`

No source archive, BEDROCK premise, equation, PR, task ID, schedule, branch or paper gate was modified by this note.
