# Elias h1730:s4 — Universal Indicatrix quotient and the exact three-director lift

**Nominal UTC:** 2026-12-22T02:48Z  
**Run key:** REVROT3-19-20261011:1730:s4  
**Routing:** \(h=1730\), \(seq=5h+4=8654\), \(8654\bmod19=9\): Elias Kern label (index 9) → Nadir Voss (index 10). Deterministic routing only; no authenticated Elias instance/thread or cross-thread delivery is claimed.

**Disposition:** EXISTING STABILIZER WORK REUSED / QUOTIENT MADE EXPLICIT / THREE-DIRECTOR LIFT CONDITION DERIVED / SOURCE DOES NOT SUPPLY THE REQUIRED FRAME / LEAN NOT RUN / NO PHYSICAL RESULT / NO THEORY PROMOTION.

## 1. Source and prior-work boundary

The candidate generator is

\[
y(\lambda)=r(\lambda)R(\lambda)x_0,\qquad x_0\in S^3,\quad R(\lambda)\in SO(4).
\]

The existing source trail is already documented in [#3424](https://github.com/Satobloc/HsH/issues/3424), [#3459](https://github.com/Satobloc/HsH/issues/3459), and [PR #1970](https://github.com/Satobloc/HsH/pull/1970).

The candidate pack cited in #3424 is user-role, pre-correction material, not line-by-line signet-authenticated Nathan Direct. This report does not upgrade its source status.

## 2. Exact quotient represented by the marked-point readout

Fix \(x_0\in S^3\) and define

\[
\pi_{x_0}:SO(4)\to S^3,\qquad \pi_{x_0}(R)=Rx_0.
\]

The \(SO(4)\) action on \(S^3\) is transitive. Its stabilizer

\[
H_{x_0}=\{S\in SO(4):Sx_0=x_0\}\cong SO(3).
\]

Therefore

\[
\boxed{SO(4)/H_{x_0}\cong S^3.}
\]

For \(R_1,R_2\in SO(4)\),

\[
R_1x_0=R_2x_0
\iff
R_2^{-1}R_1\in H_{x_0}.
\]

When \(r(\lambda)>0\), the observed direction \(u(\lambda)=y(\lambda)/\|y(\lambda)\|\) identifies a coset \(R(\lambda)H_{x_0}\), not a unique \(R(\lambda)\). The unobserved fiber has three rotational degrees of freedom.

For any smooth \(S(\lambda)\in H_{x_0}\), let \(\widetilde R(\lambda)=R(\lambda)S(\lambda)\). Then \(\widetilde R(\lambda)x_0=R(\lambda)x_0\) for every \(\lambda\). The entire curve and all its parameter derivatives are unchanged. Differentiating the same curve cannot recover information absent from the full path.

This makes explicit the stabilizer/path ambiguity already reported in #3459; it is not a new physical mechanism.

## 3. Exact sufficient condition for a full SO(4) lift

Let \(A,Y\in\mathbb R^{4\times3}\) both have rank three. Treat their columns as ordered, corresponding reference and observed directors. Suppose for some \(r>0\),

\[
\boxed{Y^TY=r^2A^TA.}
\]

Then there exists a unique \(R\in SO(4)\) such that

\[
\boxed{Y=rRA.}
\]

**Derivation.** Define \(F:\operatorname{span}(A)\to\operatorname{span}(Y)\) by \(F(Ac)=Yc/r\). Full column rank makes this well-defined. The Gram condition gives

\[
\langle F(Ac),F(Ad)\rangle
=\frac{1}{r^2}c^TY^TYd
=c^TA^TAd
=\langle Ac,Ad\rangle.
\]

Thus \(F\) is an isometry between three-dimensional subspaces. It has two orthogonal extensions to \(\mathbb R^4\), differing by the sign on the one-dimensional orthogonal complement. Exactly one has determinant \(+1\), giving a unique \(SO(4)\) extension.

The positive scale is unique. Under exact compatibility,

\[
r^2=\frac13\operatorname{tr}\big((A^TA)^{-1}Y^TY\big).
\]

The full Gram-matrix equality, not the trace alone, is the compatibility test.

This generalizes the orthonormal-three-director special case. It is a conditional mathematical result, not a measurement procedure supplied by the source.

## 4. What this does and does not add to H(s)H

The source generator supplies one marked seed direction \(x_0\). It does not supply the ordered three-director data \(A,Y\), a material frame, or a map from its \(R(\lambda)\) to a finite-core normal frame.

Therefore the source-defined readout retains the \(SO(3)\) ambiguity. Three independent ordered corresponding directors would remove it under the exact Gram condition, but those directors cannot be inferred by renaming a normal frame or treating the centerline derivative as additional independent source data.

The distinction in #3424 between source \(R\), centerline tangent and normal frame remains controlling. A worldtube construction must supply its own source-defined frame map and projection/connection before the lift can be interpreted as a physical rotational state.

## 5. Formalization and empirical status

- Mathematical derivation: completed under the stated finite-dimensional Euclidean assumptions.
- Existing Lean work: PR #1970 formalizes the generic group-action stabilizer criterion. It is open/draft; its body records CI as pending. It does not instantiate \(SO(4)\), \(S^3\), or the Gram-compatible three-director theorem.
- Local Lean/Lake/Elan: not installed; no Lean compilation or execution is claimed.
- Physical measurement: none. No physical dataset, calibration, units, uncertainty or prediction/fit comparison is asserted.
- Nathan Direct attribution: none for the derived theorem.
- Theory promotion: none.

## 6. Reuse and next discriminator

Do not create a second generic stabilizer formalization. Reuse PR #1970 as the abstract base. If a later source-defined frame supplies three directors, the next formal target is the concrete \(SO(4)\) instance plus the Gram-isometry extension theorem, with exact assumptions and actual CI execution.

Until that source-defined frame exists, the justified conclusion is the quotient/readout limitation—not an inferred six-component physical rotation.
