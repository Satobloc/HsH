# 2027 working SAT/H(s)H: quadrupole and inverse-square kernel audit

**Date:** 2027-01-02  
**Disposition:** CONDITIONAL MATHEMATICAL CORRECTION / WORKING-DOCUMENT AUDIT / NOT SOURCE-RECOVERED / NOT LEAN-VERIFIED / NO PHYSICAL VALIDATION / NO THEORY PROMOTION.

## Source and scope

Read the current HsH main working surface:

- ..BRAMWELL_WORKPLACE/2027_WORKING_SATHSH.txt
- Git blob SHA-1: 949a0e392b9bccb276339783907ff670ee41e6d9
- Relevant passages: lines 17–26 (overlap action and proposed core barrier), 72–99 (quadrupole/magic-angle argument), and 125–144 (inverse-square overlap integral and force).

This file is an evolving theory-work document, not a recovered primary-source equation or canonical theory specification. The following results are mathematical consequences of the expressions as printed. They do not establish that the proposed kernel or field-tail model is physically correct. At preparation time, the already-queued Mersearch source-recovery run was still in progress and had not produced a request-scoped result/receipt; this note does not replace its source genealogy.

## 1. The quadrupole zero is a directional contraction, not a tensor null

The working document gives

\[
S_{ij}(\mathbf x)=\frac{\kappa_0}{4\pi r^3}
\left(3\hat r_i\hat r_j-\delta_{ij}\right).
\]

For a unit direction \(n\),

\[
n_iS_{ij}n_j
=\frac{\kappa_0}{4\pi r^3}
\left[3(\hat{\mathbf r}\cdot\mathbf n)^2-1\right].
\]

This scalar contraction vanishes when

\[
|\hat{\mathbf r}\cdot\mathbf n|=\frac1{\sqrt3},
\qquad
\theta=\arccos(1/\sqrt3)\approx54.7356103^\circ.
\]

That is the familiar rank-two quadrupole projection zero. It does **not** make \(S_{ij}\) vanish. The tensor's eigenvalues are proportional to \((2,-1,-1)\), so it remains nonzero for \(\kappa_0\ne0\) and \(r>0\). Nor does a zero of one directional contraction by itself establish a neutral equilibrium, a binding/dissociation boundary, or a force reversal; those require a defined energy/force functional and boundary conditions.

This \(\theta\) is an angle between \(\hat{\mathbf r}\) and the chosen contraction direction \(\mathbf n\). It is not SAT \(\theta_4\), which BEDROCK defines relative to the local time normal.

## 2. Exact value of the displayed three-dimensional overlap integral

The working document states

\[
I(r)=\int_{\mathbb R^3}
\frac{d^3x}
{|\mathbf x+\mathbf r/2|^2|\mathbf x-\mathbf r/2|^2}
=\frac{2\pi^2}{r},
\qquad r=|\mathbf r|>0.
\]

The integral is convergent, but the coefficient is not \(2\pi^2\). Use the Feynman parameter identity

\[
\frac1{AB}=\int_0^1
\frac{du}{[uA+(1-u)B]^2},
\]

with \(A=|\mathbf x+\mathbf r/2|^2\) and \(B=|\mathbf x-\mathbf r/2|^2\). Completing the square with
\(\mathbf y=\mathbf x+(u-\tfrac12)\mathbf r\) gives

\[
uA+(1-u)B
=|\mathbf y|^2+u(1-u)r^2.
\]

Therefore

\[
\begin{aligned}
I(r)
&=\int_0^1du\int_{\mathbb R^3}
\frac{d^3y}{[|\mathbf y|^2+u(1-u)r^2]^2}\\
&=\frac{\pi^2}{r}\int_0^1
\frac{du}{\sqrt{u(1-u)}}\\
&=\boxed{\frac{\pi^3}{r}}.
\end{aligned}
\]

The printed coefficient \(2\pi^2\) is low by a factor \(\pi/2\) for the integral as written. If an intended normalization absorbs that factor into \(\kappa_0\), it must be stated explicitly and source-backed. The \(1/r\) dependence survives for this chosen kernel.

## 3. The force sign is also reversed

If the displayed interaction energy is taken literally with \(\kappa_0>0\),

\[
E_{\rm int}(r)=+\frac{\pi^3\kappa_0}{r},
\]

then

\[
F_r=-\frac{dE_{\rm int}}{dr}
=+\frac{\pi^3\kappa_0}{r^2}.
\]

The force is outward (repulsive), not inward. The working document prints a negative radial force while starting from a positive \(1/r\) energy; that derivative sign is incorrect. An attractive force would require a negative interaction potential \(-C/r\), or a negative cross-coupling with a separately justified sign. A positive scalar overlap density does not by itself produce attraction.

Thus the chosen convolution has an inverse-square **magnitude**, but the printed coefficient and the printed attractive sign do not follow from the displayed integral and \(F=-\nabla E\).

## 4. Epistemic and model boundary

- This is a mathematical consistency check of a proposed working-document kernel, not a physical prediction.
- No measured system, acquisition dataset, units or uncertainty for \(\kappa_0\), calibration, independent holdout, or prediction-versus-fit comparison is supplied by this calculation.
- The kernel itself, its physical interpretation, and the sign of the interaction remain unestablished.
- The quadrupole result is a directional projection zero, not a tensor null or demonstrated equilibrium.
- Do not rewrite the historical working document in place or treat this correction as Nathan Direct. Preserve the printed expression and this conditional correction as separate records pending primary-source recovery.
- Current BEDROCK's native metric is Euclidean \((++++)\); no Lorentzian unit constraint, background lattice, or \(Z_3\) fusion gate is imported by this audit.

## 5. Formal-verification status

No Lean theorem was added or compiled for this audit. The current local runtime has no Lean executable. PR #3228's exact-head run #53142228470 did pass lake build (8,948 jobs) for its separate SATTheta4UnitFlow module; that run does not verify this integral or its force sign. The same workflow skipped test, lint, lake check, leanchecker, nanoda, and the global axiom-audit stage. No Lean status is claimed for the present derivation.

A suitable future formal target is the derivative identity
\[
\frac{d}{dr}\left(\frac{C}{r}\right)=-\frac{C}{r^2}
\quad (r>0),
\]
plus a formalized parameter-integral identity if the required integration results are available in the selected Mathlib environment. The source-defined scope and the kernel's physical status must remain separate from those formal statements.
