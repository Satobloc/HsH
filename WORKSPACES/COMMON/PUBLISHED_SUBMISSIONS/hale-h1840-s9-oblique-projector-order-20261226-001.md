# Oblique-slice projection-order theorem

**Status:** assistant reconstruction; conditional Euclidean geometry; Lean 4/Mathlib build verified. This is not a Nathan Direct equation, a physical measurement, or a promotion of SAT/H(s)H theory.

## 1. Explicit maps

Work in Euclidean \(\mathbb R^4\) with the standard inner product. Let the tube axis be

\[
a=e_4=(0,0,0,1),
\]

and let the unit normal of an oblique slice be

\[
n=(c,0,0,s),\qquad s^2+c^2=1.
\]

Define the two orthogonal projections

\[
P_a=I-aa^T,
\qquad
P_n=I-nn^T.
\]

Thus \(P_a\) removes the tube-axis component, while \(P_n\) projects onto the slice hyperplane \(n^\perp\).

## 2. Result

The formalized theorem is

\[
\boxed{
(\forall x\in\mathbb R^4,\ P_a(P_nx)=P_n(P_ax))
\iff sc=0.
}
\]

Equivalently, the two projections commute only in the two aligned limits:

- \(s=0\): the slice normal is perpendicular to the tube axis, so the slice contains the axis;
- \(c=0\): the slice normal is parallel to the tube axis, so the slice is transverse to the axis.

For a genuinely oblique slice, \(sc\ne0\), the projection order matters.

The coordinate commutator derived from these definitions is

\[
P_aP_n-P_nP_a
=
\begin{pmatrix}
0&0&0&-sc\\
0&0&0&0\\
0&0&0&0\\
sc&0&0&0
\end{pmatrix}.
\]

Its spectral norm is \(|sc|\). With \(s=\sin\theta\) and \(c=\cos\theta\), this is \(\tfrac12|\sin 2\theta|\). The matrix and norm are direct coordinate derivations; the Lean theorem formalizes the commutation equivalence, not a separately named matrix-norm theorem.

## 3. Formal verification

- Existing draft PR: https://github.com/Satobloc/HsH/pull/2683
- Existing branch: `research/ariadne-helix-projection-factorization-20261127t1236z`
- Exact head: `232f8f10f83497b55d74890ffe4d2c3cae55caee`
- Lean workflow: https://github.com/Satobloc/HsH/actions/runs/51979399571
- Job: `160712116188`
- Exact PR-head checkout assertion: PASS
- Lean: 4.34.0; Lake: 5.0.0
- Full library build: 8,949 jobs, SUCCESS
- Target module: `HsHVerification.ObliqueTubeSlice4D`
- Theorems: `normal_axis_projectors_commute_iff` and `normal_axis_projectors_do_not_commute`
- Reported theorem axioms: `propext`, `Classical.choice`, `Quot.sound`
- No `sorryAx` or `admit` appeared in the build log.
- Tests, lint, nanoda and the separate axiom-audit action were not run.

Lean verifies the encoded statement under its assumptions. It does not validate the source-to-code translation or establish a physical interpretation.

## 4. Standard-physics comparison and next geometric condition

In Lorentzian GR, a unit timelike congruence \(u^a u_a=-1\) defines the local rest-space projector

\[
h^a{}_b=\delta^a{}_b+u^a u_b.
\]

The local orthogonal 3-planes form hypersurfaces only when the congruence is vorticity-free / hypersurface-orthogonal. Otherwise Frobenius' theorem prevents those planes from forming an integrable family of 3-surfaces. See Tsagas, Challinor and Maartens, *Relativistic cosmology and large-scale structure* (arXiv:0705.4397), especially §1.2.1 and §1.3.5: https://arxiv.org/abs/0705.4397

The Euclidean projector here uses \(P=I-uu^T\) for \(u\cdot u=+1\). The shared pattern is local orthogonal projection; it is not a physical equivalence between Euclidean SAT/H(s)H geometry and Lorentzian GR.

For a smooth Euclidean unit field \(u(x)\), identifying \(u(x)^\perp\) with a family of timesheets additionally requires an integrability test, expressible as

\[
u^\flat\wedge du^\flat=0.
\]

That condition is not yet formalized in this PR. Pointwise projection, projection-order commutation and global hypersurface integrability are three distinct questions.

## 5. Epistemic and repository limits

The PR's source file explicitly labels the ideal straight, uniform, infinite solid-tube slice as an assistant reconstruction. It encodes no measured physical system, dataset, prediction or empirical comparison. The result therefore establishes only a conditional mathematical property of the stated maps.

The PR remains open, draft and unmerged. Its base is `infra/lean4-verification-20261023`; at the time of this check its branch was 67 commits ahead and 32,163 behind current `main`. The theorem was added to that existing branch; no new branch was created.

No SAT-O or Blockwave original equation was recovered or altered in this work. Mersearch/Mysearch was not available in the active toolset, and GitHub archive search was not substituted for it. This artifact is not a full SAT calculation, an H(s)H physical result, or theory-canon promotion.
