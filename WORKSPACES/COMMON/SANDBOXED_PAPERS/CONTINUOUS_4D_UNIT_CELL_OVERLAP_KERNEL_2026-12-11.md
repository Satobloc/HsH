# Continuous 4D Unit Cell: exact two-hypersphere overlap kernel

**Date:** 2026-12-11  
**Status:** DERIVED GEOMETRIC CANDIDATE / SYMBOLIC CAS + NUMERIC CHECKS PASS / LEAN AND INDEPENDENT REVIEW PENDING  
**Lane:** Unit Cell (continuous, non-lattice)  
**Signature:** Euclidean (++++)  
**Excluded:** 24-cell or other lattice, discrete site structure, (Z_3), fusion gates, and any assumption of identical cells.

## 1. Source and scope

The 2026 archive file `_AUTO_EXTRACTED_TEXT/UNIT CELL.txt` (source PDF SHA-256 `28f85d6310875367496abe145dd9576a45cf4f368b19c8487b1b7670aa387e62`) contains a progression from 2D overlapping circles to 3D spheres and 4D hyperspheres. It names overlap-dependent potential/resistance and relative rotational contributions, but its 4D notes also prescribe a 24-hypersphere 24-cell lattice. The current Unit Cell foundation explicitly excludes lattice and (Z_3); this artifact therefore isolates only the continuous two-body overlap geometry and does not carry over the lattice prescription or any old action.

The purpose is to replace an unspecified “4D overlap hypervolume” with an exact formula that can later be used as one candidate ingredient in a continuous Unit Cell model. It is not yet a constitutive law: the energy coefficient, sign, material interpretation, rotational terms, and many-body closure remain open.

## 2. Geometry

Let two closed Euclidean 4-balls be
[
B_1={xin\mathbb R^4:\|x-c_1\|\le R_1},\qquad
B_2={xin\mathbb R^4:\|x-c_2\|\le R_2},
]
with separation (d=\|c_2-c_1\|). The overlap volume is
[
V_{\cap}(d;R_1,R_2)=\operatorname{Vol}_4(B_1\cap B_2).
]

For a 4-ball of radius (R), the volume is
[
V_4(R)=\frac{\pi^2}{2}R^4.
]

Define the 4D spherical-cap volume cut by a hyperplane at signed axial coordinate (a\in[-R,R]):
[
C_4(R,a)=\frac{4\pi}{3}\int_a^R(R^2-x^2)^{3/2}\,dx.
]
With (\theta=\arccos(a/R)), integration gives the closed form
[
C_4(R,a)=\frac{4\pi R^4}{3}
\left(
\frac{3\theta}{8}
-\frac{\sin(2\theta)}{4}
+\frac{\sin(4\theta)}{32}
\right).
]
Extend by (C_4(R,a)=V_4(R)) for (a\le -R) and (C_4(R,a)=0) for (a\ge R).

## 3. Exact overlap, all radius/separation regimes

The regimes are:

1. **Disjoint:** (d\ge R_1+R_2\Rightarrow V_{\cap}=0).
2. **One ball contained in the other:** (d\le |R_1-R_2|\Rightarrow V_{\cap}=V_4(\min(R_1,R_2))).
3. **Partial overlap:** otherwise, the common boundary lies in the perpendicular bisector plane at
[
x_0=\frac{d^2+R_1^2-R_2^2}{2d}
]
measured from (c_1) toward (c_2). The overlap is the sum of the two caps:
[
V_{\cap}=C_4(R_1,x_0)+C_4(R_2,d-x_0).
]

This expression is symmetric under (R_1\leftrightarrow R_2) and is continuous at the containment and disjoint boundaries.

For equal radii (R_1=R_2=R), (x_0=d/2), so
[
V_{\cap}(d;R,R)=2C_4(R,d/2).
]
At (d=0), this reduces to (\pi^2R^4/2); at (d=2R), it vanishes.

## 4. Separation derivative and geometric force scale

In the partial-overlap regime, differentiating the overlap volume with respect to center separation gives minus the 3-ball cross-sectional volume at the common boundary:
[
\frac{dV_{\cap}}{dd}
=-\frac{4\pi}{3}\rho^3,
\qquad
\rho=\sqrt{R_1^2-x_0^2}
=\sqrt{R_2^2-(d-x_0)^2}.
]
This follows by differentiating the cap integrals; the boundary terms cancel because the two cross-sections have equal radius.

If, as a *candidate constitutive choice only*, a pair energy is (U(d)=\chi V_{\cap}(d)), then
[
F_d=-\frac{dU}{dd}
=\chi\frac{4\pi}{3}\rho^3
]
in the partial-overlap regime. Here (\chi) has units energy/length(^4), so (F_d) has units energy/length. A positive (\chi) gives a separating force; a negative (\chi) gives an attractive force. Geometry alone does not select the sign or value.

## 5. What this does and does not establish

**Established within the stated Euclidean geometry:** the exact two-ball overlap volume, its limiting regimes, its radius/separation symmetry, and its separation derivative.

**Not established:** that a physical Unit Cell is a 4-ball; that physical matter overlaps this way; the value or sign of (\chi); whether overlap produces resistance, attraction, exclusion, or a more complex response; rotational or torsional energy; many-body non-additivity; a cell population or tiling; or any particle/field identification.

For a collection of (N) balls, a naive pair sum
[
U_{\mathrm{pair}}=\sum_{i<j}\chi_{ij}V_{\cap}(d_{ij};R_i,R_j)
]
is only a first candidate. It double-counts shared triple and higher-order intersection regions whenever the intended physical energy is volumetric and non-pairwise. A many-body correction must be derived from the intended material/interaction semantics, not inserted for convenience.

## 6. Next discriminating work

1. Compare pairwise-additive and union-volume/overlap-counting energies for three or more balls.
2. Derive gradients with respect to each center and radius, including containment/disjoint transitions.
3. Test asymmetric radii and couplings before imposing symmetry.
4. Determine whether the source's (T-V+R+\Omega) decomposition can be given consistent dimensions and variational meaning without importing its lattice.
5. Cross-check this continuous UC kernel against 4DHH tube cross-sections: a normal-disk tube and a 4-ball overlap are different geometric objects unless an explicit map relates them.

**Disposition:** exact continuous overlap geometry recovered and extended; no lattice, (Z_3), action, material law, or physical validation asserted.


## 7. Verification update (2026-12-25)

**Disposition:** CAP DERIVATIVE PASS / PARTIAL-OVERLAP DERIVATIVE PASS / BOUNDARY AND SYMMETRY CHECKS PASS / LEAN NOT RUN / NO PHYSICAL CLAIM.

The original equations and domain definitions above are unchanged. This update records checks of the closed-form cap and two-ball overlap formula.

### Symbolic checks

For
[
C_4(R,a)=rac{4pi R^4}{3}left[
rac{3	heta}{8}-rac{sin(2	heta)}4+rac{sin(4	heta)}{32}
ight],qquad 	heta=arccos(a/R),
]
the computer-algebra derivative simplifies exactly to
[
rac{partial C_4}{partial a}
=-rac{4pi}{3}(R^2-a^2)^{3/2}.
]

For the partial-overlap regime
[
|R_1-R_2|<d<R_1+R_2,qquad
x_0=rac{d^2+R_1^2-R_2^2}{2d},
]
the cross-sectional radius satisfies
[
ho^2=R_1^2-x_0^2=R_2^2-(d-x_0)^2.
]
Differentiating the two-cap sum and using equality of the two cross-sections cancels the terms proportional to (x_0'(d)), leaving
[
rac{dV_{cap}}{dd}=-rac{4pi}{3}ho^3.
]
The symbolic residual for this identity is exactly zero.

Boundary checks returned
[
C_4(R,-R)=rac{pi^2R^4}{2},qquad C_4(R,R)=0,
]
and the equal-radius reduction returned zero residual.

### Numerical checks

A 40-decimal-digit quadrature comparison between the integral definition and closed form passed for equal- and unequal-radius partial overlaps. Additional cases covered concentric containment, the containment boundary, radius-swap symmetry, and external tangency/disjointness. Central finite differences agreed with the analytic overlap derivative to within (3.2	imes10^{-12}) for the tested partial-overlap cases.

A normalized visualization was generated for ((R_1,R_2)=(1,1)) and ((2,1)), showing the containment, partial-overlap, and disjoint regimes. It is a geometric rendering only.

### Formalization and epistemic limits

- Lean 4/Mathlib: **NOT RUN**. No `lean`, `lake`, or `elan` executable is available in the current runtime.
- Existing PR #1133 covers a conditional slice-preserving retraction interface, not this cap/overlap derivative. Existing PR #3228 is a historical 2023–24 SAT Lagrangian audit, not this theorem. Neither was modified.
- Wolfram symbolic evaluation and high-precision numerical quadrature are checks, not a Lean proof and not independent peer review.
- This is a Euclidean geometric volume identity. No material coefficient, constitutive law, physical force, measured system, dataset, units, uncertainties, fit, prediction, or CODATA comparison is introduced.
- The result does not establish that a physical Unit Cell is a 4-ball or that this overlap volume governs any observed interaction.

The artifact remains a **derived geometric candidate**. No BEDROCK theory tier, paper gate, or physical interpretation is promoted. The next formalization target remains the exact cap/overlap identity, on an authorized existing Lean work surface, with the source-to-formalization translation reviewed separately.
