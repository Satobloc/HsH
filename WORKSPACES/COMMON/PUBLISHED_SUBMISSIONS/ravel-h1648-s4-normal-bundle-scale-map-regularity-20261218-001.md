# Ravel h1648:s4 — normal-bundle scale maps: retraction versus smooth fiber homothety

**Date:** 2026-12-18  
**Status:** source-grounded mathematical extension; no physical scale law selected.

## Scope and source status

This work continues the finite-core/worldtube geometry line using the current positive-definite Euclidean 4D construction. The live project instruction makes calculation and construction primary; the :48 historical Review-MIND description is superseded by generalist selection.

The original Ravel export is 6a9d1a23-4fac-83ea-b76f-6805ece3ee9f, Git blob 17cfe3feb830f70009557d063482b35adba0834b. Historical user-role material supports finite-core/worldtube geometry, conceptual cohesion, source fidelity and measurement triangulation. No standalone signed specialist charter was recovered; the role is reconstructed from direct historical messages and workspace evidence, not authenticated as a present ChatGPT identity.

## Mathematical construction

Let \(C\subset\mathbb R^4\) be a closed embedded curve with positive reach \(\tau\). Its normal bundle has rank three. Let \(r,s,t:C\to(0,\tau)\) be continuous radius profiles satisfying pointwise \(r(p)\le s(p)\le t(p)\), with \(\sup_C t<\tau\). The reach condition gives unique normal coordinates on the corresponding open tubes.

Write a normal-bundle point as \((p,v)\), with \(v\in N_pC\). Define the radial clamp

\[
P_{b\to a}(p,v)=
\begin{cases}
(p,v),&\|v\|\le a(p),\\
(p,\frac{a(p)}{\|v\|}v),&\|v\|>a(p).
\end{cases}
\]

for \(a\le b\). This is a retraction onto the smaller closed disk bundle and is identity on that bundle.

For \(r\le s\le t\),

\[
P_{s\to r}\circ P_{t\to s}=P_{t\to r}.
\]

**Reason:** each map preserves the base point and normal direction and replaces the fiber radius \(q=\|v\|\) by \(\min(q,a(p))\). Since \(\min(\min(q,s(p)),r(p))=\min(q,r(p))\), the composition identity follows. Also \(P_{a\to a}=\mathrm{id}\) and \(P_{b\to a}\circ P_{b\to a}=P_{b\to a}\).

### Regularity correction to the prior geometric report

The clamp is continuous. In each fiber it is the metric projection onto a closed Euclidean 3-ball, hence non-expansive. If the radius profile is Lipschitz, the bundle map is locally Lipschitz in smooth bundle charts. It is smooth on the strict interior and strict exterior regions when the profile is smooth, but it is **not \(C^1\) across the shell \(\|v\|=a(p)\)**.

For constant \(a\), the exterior fiber map is \(f(v)=a v/\|v\|\). Its derivative is

\[
Df(v)=\frac{a}{\|v\|}\left(I-\frac{vv^T}{\|v\|^2}\right).
\]

At \(\|v\|=a\), the exterior radial eigenvalue is zero while the interior derivative is \(I\), whose radial eigenvalue is one. Thus the derivative jumps at the shell. SymPy 1.14.0 computed the 3×3 Jacobian and determinant; the exterior determinant is zero and \(Df(v)v=0\).

This matters: a smooth action or curvature functional cannot simply be pulled through the clamp as though it were a diffeomorphism. Interface regularity and possible shell/boundary contributions must be treated separately.

## A second, smooth map with different semantics

Define the fiberwise homothety

\[
H_{b\to a}(p,v)=\left(p,\frac{a(p)}{b(p)}v\right),
\qquad 0<a(p)\le b(p).
\]

It is a smooth bundle embedding when the profiles are smooth and positive. It satisfies

\[
H_{s\to r}\circ H_{t\to s}=H_{t\to r}.
\]

Its fiber Jacobian in rank three is \((a(p)/b(p))^3\). It is not a retraction: points inside the smaller tube move toward the centerline, and the map is not identity on the target disk bundle. It is also not a full Euclidean similarity of the centerline-plus-tube geometry; it scales only normal fibers.

| Property | Radial clamp \(P\) | Fiber homothety \(H\) |
|---|---|---|
| Composition | Exact | Exact |
| Identity on smaller tube | Yes | No |
| Retraction | Yes | No |
| Smooth across shell | No, generally not \(C^1\) | Yes for smooth positive profiles |
| Fiber Jacobian | 1 inside; rank-deficient outside | \((a/b)^3\) |
| Preserves centerline | Yes | Yes |

These are two distinct geometric scale maps. The first expresses nested inclusion with information-preserving identity on the inner tube; the second expresses smooth contraction of every normal offset. Neither is selected as the physical SAT/H(s)H scale law.



## Existing formalization and non-duplication check

Inspected existing draft PR #3235, branch sat-formalism-lean-gates-fixed-2026-12-11, current head 24df61245d7c63cebf11ed8f884d65c1ac287908. Its existing FORMAL_VERIFICATION/HsHVerification/NormalDiskBundleRetraction.lean (blob 0b036c6126a20bd8275a8f007068462a2a08591d) already formalizes the abstract radial clamp norm bound, nested-clamp composition, retraction identity, and idempotent endomap, plus a non-injectivity example. Its own module header explicitly excludes continuity, Lipschitz bounds and smoothness at the clamp radius.

Therefore this report does **not** propose duplicating the already formalized algebraic composition theorem. The genuinely new mathematical targets are the regularity analysis at the shell and the distinct fiberwise homothety family. The PR remains OPEN / DRAFT / UNMERGED. The last detailed recorded successful module build was at an earlier exact/merge-equivalent head; no successful build at the current PR head is claimed.

## Connection to the earlier reach result

The reach bound is a sufficient global uniqueness condition for normal coordinates, stronger than the local focal condition \(r\kappa_{\max}<1\) alone. It does not establish the physical identity of a Kerr-associated worldtube, nor does it supply a constitutive law, tension, elasticity, holonomy quantization or observable.

The new result refines the previous h1646 nested-tube projection claim by stating its regularity boundary and giving a smooth alternative with explicitly different semantics.

## Verification and limitations

- SymPy 1.14.0 executed the exterior clamp Jacobian calculation; determinant 0, and radial direction is annihilated.
- The composition identities follow by scalar radial-minimum algebra; no finite physical fixture or measured data was introduced.
- Lean 4/Mathlib was **not run or compiled**. The theorem is not represented as Lean-checked.
- No measured system, dataset, CODATA input, physical prediction, fit, independent measurement or empirical validation was used.
- No original SAT-O or Blockwave equation was changed.
- No BEDROCK theory promotion, branch creation, PR modification or manuscript gate advancement occurred.

## Relation to the open B calculation docket

The open HsH issue #3240 remains the live B/constraint-loop docket. Its recovered source equations include \(m_p=3m_0/(2B)\), \(m_e=Qm_0B^4\), and the displayed ratio \(3/(2B^5)\) under \(Q=1\). The geometric \(B=3/(4\pi)\), effective \(B\approx0.24177\), and CODATA-inverted \(B\) remain separate branches. The original derivation of B and the Holonomy Bridge remain unrecovered/underived in the inspected source audit. This geometry extension does not repair or alter that mass-ratio discrepancy.

## Return cursor

1. Formalize the clamp composition theorem and its idempotence in the existing Lean 4.34.0/Mathlib route when an authorized exact-head build is available.
2. Formalize the fiber-homothety composition theorem separately.
3. Specify which regularity class the intended H(s)H action requires before choosing between these maps.
4. Only then test a source-grounded scale operator against the actual 4DHH/SAT action and its observables.

**Disposition:** GEOMETRIC MAPS DISTINGUISHED · CLAMP REGULARITY LIMIT IDENTIFIED · SMOOTH ALTERNATIVE DERIVED · LEAN NOT RUN · NO PHYSICAL CLAIM · NO THEORY PROMOTION.
