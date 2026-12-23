# Curve-specific refinement of the Euclidean 4DHH normal-disk tube injectivity bound

**Run:** REVROT3-19-20261011:1759:s2  
**Routing:** Aster (index 2) → Ariadne (index 3); routing labels only, not authenticated worker identities.  
**Status:** ASSISTANT-DERIVED ANALYTIC REFINEMENT / CONDITIONAL GEOMETRY / LEAN NOT RUN / NO PHYSICAL IDENTIFICATION / NO THEORY PROMOTION.  
**Relation:** refinement of the sufficient global-injectivity result in [issue #3458](https://github.com/Satobloc/HsH/issues/3458).

## Original-source boundary

Nathan's direct conceptual statement is the user message 28895d46-780e-46d9-a4cd-646f92fad193 in the HsH raw export DEVELOPMENT_FULL_CONVOS/LONG_CONVOS/26.06.23•26.07.05•SAT Overview — raw.json, blob 023ff77688672546aeff02deb3745289f6709c90, conversation 6a3a279a-10cc-83ea-9abf-4fc1dab9fb55, timestamp 2026-06-23T09:46:30.526Z. Nathan describes a nested “4D Nth-Order Superhelix” and explicitly leaves the scaling-factor placement unresolved. The message does not specify the sinusoidal ansatz, a complete action, or a physical core radius.

The sinusoidal centerline below is verbatim in historical SAT O1 4D.txt (SAT archive blob 7577aa1ee5a6c3850ce3b226c75377de6367aedc) and is re-embedded in positive Euclidean 4-space by an assistant-derived construction. That re-embedding is not a recovered Nathan Direct equation or a validated physical model.

## Exact kinematic quantities

On a compact interval \(I=[a,b]\), consider
\[
\gamma(s)=\bigl(s,A_1\sin(k_1s+\phi_1),A_2\sin(k_2s+\phi_2),A_3\sin(k_3s+\phi_3)\bigr).
\]
Define
\[
S(s)=\sum_{i=1}^{3}(A_i k_i)^2\cos^2(k_i s+\phi_i),\qquad
S_*=\max_{s\in I}S(s).
\]
Then \(\|\gamma'(s)\|^2=1+S(s)\). With \(e_0=(1,0,0,0)\) and the unit tangent \(T\) after arclength reparameterization,
\[
m=\inf_I(e_0\cdot T)=\frac{1}{\sqrt{1+S_*}},\qquad
\rho=\sup_I\|P_{T^\perp}e_0\|=\sqrt{\frac{S_*}{1+S_*}},
\]
so
\[
\boxed{\rho/m=\sqrt{S_*}.}
\]

For exact curvature, put
\[
V(s)=1+S(s),\quad
A(s)=\sum_i A_i^2k_i^4\sin^2(k_i s+\phi_i),
\]
\[
B(s)=-\sum_i A_i^2k_i^3\cos(k_i s+\phi_i)\sin(k_i s+\phi_i).
\]
The Euclidean curvature is
\[
\kappa(s)=\frac{\sqrt{V(s)A(s)-B(s)^2}}{V(s)^{3/2}},
\qquad K_*=\max_{s\in I}\kappa(s).
\]
These maxima exist on the compact interval.

## Sharpened sufficient condition

Issue #3458 proves global injectivity of the normal-disk tube map \(F(\ell,y)=\gamma(\ell)+E_\ell y\), \(\|y\|\le r\), under
\[
rK<1,\qquad 2rK\rho/m<\pi/2,
\]
for a unit-speed \(C^2\) curve with \(\|T'\|\le K\), \(e_0\cdot T\ge m>0\), and fiberwise linear isometries \(E_\ell:\mathbb R^3\to T(\ell)^\perp\).

Using the exact curve-specific values \(K=K_*\), \(m=(1+S_*)^{-1/2}\), and \(\rho=\sqrt{S_*/(1+S_*)}\), the sufficient condition becomes
\[
\boxed{rK_*<1,\qquad 2rK_*\sqrt{S_*}<\pi/2,}
\]
equivalently
\[
\boxed{rK_*<1,\qquad 4rK_*\sqrt{S_*}<\pi.}
\]

This is no stronger than the published coefficient-only bound: \(S_*\le\sum_i(A_i k_i)^2\) and \(K_*\le\sqrt{\sum_i A_i^2k_i^4}\). It can be strictly less conservative when the finite interval and phases reduce the attained speed-direction maximum or when the exact curvature maximum is below its norm bound. It remains sufficient, not necessary.

If \(S_*=0\) on a nondegenerate interval, the curve is straight along \(e_0\), \(\rho=0\), and the monotone coordinate separates distinct fibers directly.

## Explicit nesting-map distinction

The existing [PR #3235](https://github.com/Satobloc/HsH/pull/3235) formalizes disk-bundle inclusion \(i_{r,R}:D_r\to D_R\), radial retraction \(p_{R,r}:D_R\to D_r\), \(p_{R,r}\circ i_{r,R}=\mathrm{id}_{D_r}\), the nested retraction composition law, and a non-injectivity witness for \(i_{r,R}\circ p_{R,r}\).

If a larger-radius tube map \(\Phi_R:D_R\to\mathbb R^4\) is injective, its restriction \(\Phi_R\circ i_{r,R}\) is injective. But the radial projection \(i_{r,R}\circ p_{R,r}\) is many-to-one, and postcomposition with any readout cannot restore injectivity. Restriction of an embedding and projection/retraction of a larger domain are distinct operations, not interchangeable equivalences.

Four additional declarations were added to the existing PR #3235 branch:
- diskBundleInclusion_restricts_injective
- not_injective_comp_of_not_injective
- radialProjectionEndomap_not_injective
- radialProjection_comp_not_injective

The file readback SHA is 6e6177d01b39aeb1b0acd0bf6526d75c6f76c235; current branch head ff8b876c18816b0eae9419d6aebfd2106373bfae. The PR remains open/draft. The push triggered only unrelated conversation-JSON workflow #51279889470, which failed. No Lean verification run was created for this exact head; no theorem is claimed compiled and no axiom audit is claimed. The analytic tube-injectivity theorem is not among the four new declarations.

## Limits and next discriminator

No numerical \(A_i,k_i,\phi_i,I\), physical core radius, measured system, dataset, fit or prediction is supplied. No physical calculation is made. This result does not identify a physical SAT/H(s)H carrier, resolve the nested scaling-factor placement in Nathan's statement, or prove the sinusoidal re-embedding source-faithful. The normal-frame result uses only fiberwise isometry and normality; it does not establish continuity or parallel transport.

Next: obtain an actual Lean run on exact head ff8b876c18816b0eae9419d6aebfd2106373bfae, then separately formalize the \(S_*,m,\rho,\kappa\) identities and analytic tube-injectivity theorem. Keep the construction conditional until source-faithful modern 4DHH action and physical identification are established.

No BEDROCK change, theory promotion, physical prediction, manuscript-gate advancement, new branch, or scheduler change.