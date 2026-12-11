# Pythagorean-comma / B / alpha scale audit
**Date:** 2026-12-11  
**Branch:** `research/comma-B-alpha-scale-audit-20261211`  
**Status:** exact arithmetic and source-equation audit; physical geometry-to-observable derivation remains open.

## 1. User-directed research question

The December 9 Nathan input says the Pythagorean comma may be the correction to historical (B), or part of it, and relates this to (alpha) as an asymptotic function and to nonlinear local/global scaling. The instruction is to investigate that relationship geometrically, not to insert a correction factor. This report therefore tests arithmetic consequences and identifies what a physical derivation must supply.

## 2. Exact comma geometry

The conventional comma is
[
C_P=\frac{(3/2)^{12}}{2^7}=\frac{531441}{524288}
=1.0136432647705078125.
]
Its octave-logarithmic defect is
[
\epsilon=\log_2 C_P=12\log_2(3/2)-7
=0.019550008653874178\ldots
]
and the associated angular representation is
[
\phi_P=2\pi\epsilon=0.12283632712925599\ldots\;\mathrm{rad}.
]
The conditional opposite-isoclinic SO(4) construction doubles the *relative* phase:
[
2\phi_P=0.24567265425851198\;\mathrm{rad}.
]
That doubling is algebraically correct only if the two planes undergo equal-magnitude opposite rotations and the observable is the cross-plane bilinear phase. It is not itself a physical transport law.

A literal helix representation of the musical construction is
[
H(k)=\left(\cos\frac{2\pi k}{12},\;\sin\frac{2\pi k}{12},\;
k\log_2\frac32\right),\quad k=0,\ldots,12.
]
After twelve fifth-steps the projected circle closes, while the vertical coordinate has advanced (7+\epsilon) octaves. The residual rung separation is exactly (\epsilon). This is a faithful geometric rendering of the *arithmetic construction*, not yet an H(s)H worldtube derivation: the 3:2 and 2:1 ratios and integers 12 and 7 are imported by the musical definition.

## 3. B arithmetic audit

The historical base value is
[
B_0=\frac{3}{4\pi}=0.238732414637843.
]
For the historical mass relation (\mu=3/(2B^5)), invert it using the cited CODATA target (\mu=1836.15267343):
[
B_\mu=\left(\frac{3}{2\mu}\right)^{1/5}
=0.24123287565685633.
]
Thus
[
\frac{B_\mu}{B_0}-1=0.0104739066238932,
]
a 1.04739066% increase over (B_0).

**Important source arithmetic correction:** the December 9 source text states that (B_{stable}=0.24177) gives approximately 1825.04. Direct evaluation gives
[
\frac{3}{2(0.24177)^5}=1815.84680658617,
]
not 1825.04. The exact (B_\mu) required by the stated mass equation is 0.24123287565685633, which is *below* 0.24177 by 0.222163%. This is an arithmetic inconsistency in the supplied text, not a physical refutation of the underlying geometric conjecture.

## 4. Does the raw comma supply the B correction?

Test the most immediate dimensionless transformations without fitting:
- (B_0 C_P=0.241989504180050), which overshoots (B_\mu).
- (B_0 C_P^{1/5}=0.239380306385388), which is far below (B_\mu).
- (B_0 C_P^{-1/5}=0.238086276433532), also below.
- (B_0 C_P^{1/12}=0.239002156155629).
- (B_0 C_P^{1/7}=0.239195015247289).

The exponent that would force (B_0 C_P^p=B_\mu) is
[
p=\frac{\ln(B_\mu/B_0)}{\ln C_P}=0.768903373983384.
]
This is a *fit exponent*, not a derivation. It must not be adopted. The simple comma multiplier and obvious root operations do not reproduce the required B shift.

## 5. Alpha comparison

Using (\alpha^{-1}=137.035999) as a reference, the required fractional shift in (B) is about (1.4353\alpha). This numerical relation is not an explanation. A coefficient of 1.4353 cannot be introduced as a bridge constant; it must follow from a geometric response calculation.

The December 9 proposal of scale-dependent/asymptotic (\alpha) is more promising as a *research direction* than treating (\alpha) as a fixed multiplier, but the current sources do not yet define a scale variable, a beta function, a geometry-dependent coupling, or a readout map that would calculate it. Standard QED running (\alpha(\mu_{RG})) is not interchangeable with an H(s)H geometric scale function without an explicit identification of the scale and observable.

## 6. Geometric scaffold: what is legitimate now

The circle-of-fifths helix is an exact visualization of the arithmetic closure defect. The SO(4) relative-phase result is a conditional representation. The previously tested equal-amplitude ((p,q)=(2,3)) embedded-curve normal holonomy gives 2.2204376112538373 rad, not 0.2456726543 rad; choosing its amplitude angle to force the latter is a forbidden match-by-selection. These results must remain distinct.

No background grid, unit-cell lattice, or Z3 fusion gate is assumed. A unit-cell coordinate patch or discretization may be used as a temporary numerical scaffold only, with a continuum/removal test. A discrete threefold structure is admissible only if it follows from the geometry and its admissible boundary/transport conditions.

## 7. Candidate-family implications

- **4DHH:** recover the actual source-supported curve generator and distinguish it from later generated six-block action assemblies. A curve action does not define a finite-core worldtube or timesheet coupling by itself.
- **Unit Cell Lagrangians:** retain the particle-only and local toy actions as candidate local dynamics, but do not interpret the historical cell as a physical background lattice.
- **Particle Zoo (nolattice):** it explicitly labels itself tentative and contains a single-filament superhelix construction; its later particle identifications and imposed winding choices require separate derivation.
- **Blockwave:** its (J^{\mu\nu}) is a conserved two-form/worldsheet-current candidate. Its metric/flow/phase action contains optional coefficients and couplings; no map has yet been established from this current to the newer FIE (F^4,\Sigma^3,I^3) geometry.
- **SAT-O:** useful for broad sector coverage, but its formalism is not the lead architecture.

## 8. Required next derivation

The missing object is not another numerical multiplier. It is a source-faithful geometric transport/readout map:
1. Specify the ambient geometry and the typed filament/worldtube, timesheet and intersection objects.
2. Define the physically distinguished material directions/frames on successive sections.
3. Derive the connection/transport operator from the candidate current geometry and calculate its return map.
4. Determine whether a noncommensurate closure defect is forced by that transport, rather than imported from musical ratios.
5. Derive the local-to-global scale map and the scale dependence of the relevant response/coupling. Only then test whether its asymptotic behavior yields a correction to (B) and whether (\alpha) participates.
6. Propagate the same derived map into particle and gravity sectors; do not independently tune each sector.

**Current verdict:** the arithmetic comma is exact; the helix picture is exact as an arithmetic construction; the SO(4) doubling is conditional; no current result derives the comma from H(s)H geometry or derives the required B correction. The immediate source audit also identifies an incorrect (B_{stable})-to-mass calculation in the December 9 text.
