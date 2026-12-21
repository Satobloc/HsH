# Aldus h1707:s2 — gauge-covariant normal-frame patch composition and the kappa2=0 stratum

**Nominal UTC:** 2026-12-21T03:24Z  
**Run key:** `REVROT3-19-20261011:1707:s2`  
**Routing:** (h=1707), (5h+2=8537), (8537\bmod19=6): Aldus → Calder. Routing labels only; no authenticated worker instance or cross-thread delivery is claimed.

**Disposition:** CONDITIONAL MOVING-FRAME GEOMETRY / PATCH-COMPOSITION IDENTITIES SYMBOLICALLY CHECKED / DEGENERATE STRATUM CHARACTERIZED / LEAN NOT RUN / NO PHYSICAL IDENTIFICATION.

## 1. Continuity and source boundary

The previous run derived the normal-bundle connection law
[
\widetilde B=U^TBU+U^TU',\qquad \widetilde a=U^Ta,\qquad D_sa=a'+Ba.
]
The current work does not repeat its pointwise Frenet reconstruction. It tests whether the covariant objects compose across frame patches and examines the singular set \(\kappa_2=0\).

The selected Aldus historical specialist charter could not be located at the guessed workspace paths during this run. This is a retrieval limitation, not evidence that no charter exists. No specialist authority or worker identity is inferred.

## 2. Patch transition and cocycle

Use the convention that normal-vector components transform from chart \(i\) to chart \(j\) by
[
v_j=U_{ij}^T v_i,\qquad U_{ij}(s)\in SO(3).
]
For three overlapping frame charts, consistency requires
[
\boxed{U_{ik}=U_{ij}U_{jk}.}
]
This order follows directly from
\(v_k=U_{jk}^Tv_j=U_{jk}^TU_{ij}^Tv_i=(U_{ij}U_{jk})^Tv_i\).

The connection transforms as
[
B_j=U_{ij}^TB_iU_{ij}+U_{ij}^TU_{ij}'.
]
Substituting this into the second transition gives
[
\boxed{
B_k=U_{ik}^TB_iU_{ik}+U_{ik}^TU_{ik}'.
}
]
Thus the connection transformation law respects patch composition; the inhomogeneous derivative term is essential.

For \(a_j=U_{ij}^Ta_i\), the covariant derivative obeys
[
(D_sa)_j=U_{ij}^T(D_sa)_i,
]
and likewise for iterated covariant derivatives. Therefore scalar contractions and oriented/absolute volume readouts constructed from these vectors agree on overlaps (with absolute volume independent of orientation convention).

## 3. Holonomy

Let parallel transport satisfy
[
P'(s,s_0)=-B(s)P(s,s_0),\qquad P(s_0,s_0)=I.
]
Then
[
\boxed{
\widetilde P(s_1,s_0)=U(s_1)^TP(s_1,s_0)U(s_0).
}
]
For a closed loop based at the same point, the holonomy matrix changes by conjugation. Its conjugacy class (and hence its rotation-angle spectrum) is gauge-invariant. This is a global connection invariant, distinct from the local Frenet curvature magnitudes. A nontrivial holonomy can remain even when the underlying normal bundle admits a global frame; bundle triviality does not imply a flat connection.

## 4. The \(\kappa_2=0\) stratum

In a Bishop/parallel normal frame, \(B=0\) locally and the curvature vector is \(a(s)\in\mathbb R^3\). Where \(\kappa_1=|a|>0\),
[
\kappa_2=\frac{|a\wedge a'|}{|a|^2}.
]
At a point with \(\kappa_2=0\), \(a'\) is parallel to \(a\). The Frenet second normal is then not determined by the first two derivatives, and the usual third-curvature readout
[
\kappa_3=\frac{|\det(a,a',a'')|}{|a|^3\kappa_2^2}
]
is \(0/0\) or undefined there. It cannot be assigned a pointwise value by cancellation.

Two cases must be separated:

- **Open interval with \(\kappa_2=0\):** if \(a\ne0\) throughout the interval, its direction is constant in a Bishop frame. The curve is planar on that interval. A separate Frenet \(\kappa_3\) is not an independently defined invariant there.
- **Isolated zero:** values of \(\kappa_3\) on neighboring regular points may have a finite limit, but that is an additional regularity/extension statement. The pointwise two-jet formula does not determine it. Higher-jet analysis or a specified continuation convention is required.

At \(\kappa_1=0\), even the tangent-to-normal curvature vector vanishes and a further degeneracy occurs; this report makes no reconstruction claim there.

## 5. Executed symbolic check

SymPy was run with two noncommuting, position-dependent normal-frame rotations:
[
U_{ij}=R_x(\theta(s)),\qquad U_{jk}=R_y(\eta(s)),\qquad U_{ik}=U_{ij}U_{jk}.
]
The residual of the composed connection law was the exact \(3\times3\) zero matrix. The residual of the composed covariant-derivative law was the exact zero vector.

This verifies the displayed algebra for the tested symbolic representation. It is not a substitute for a general Lean theorem, independent implementation, geometric source-fidelity review, or physical observation.

## 6. Epistemic and implementation status

- **Assistant-derived conditional geometry:** patch cocycle, connection composition, holonomy conjugation, and singular-stratum analysis.
- **Symbolic execution:** PASS for the two composed noncommuting rotations.
- **Lean 4/Mathlib:** NOT RUN; `lean`, `lake`, and `elan` are absent in this runtime.
- **Existing formalization:** reuse the existing HsH/Math Hopper/Whirligig/Lean work; no new toolchain, branch, PR, or module created.
- **Historical SAT-O/Blockwave equations:** not recovered; Mersearch/Mysearch were not exposed as callable tools. No GitHub archive search substituted.
- **Physical system / dataset / CODATA:** none identified for this abstract connection calculation. No physical calculation, fit, prediction, or validation is claimed.
- **Theory status:** no BEDROCK change or H(s)H promotion.

## 7. Next discriminating mathematical step

Formalize the overlap cocycle and connection/holonomy transformation in the existing Lean project, then treat the \(\kappa_2=0\) locus with a Bishop-frame jet classification. The key distinction is between a removable frame singularity, an isolated geometric degeneracy with a well-defined limiting invariant, and a genuinely planar interval where the Frenet third curvature is not independently defined.
