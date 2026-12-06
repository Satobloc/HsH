# Worldline derivation audit

Geometric Foundations of the Zero-Parameter Worldline Ensemble (2026), synced 18-page PDF

## Scope and provenance

Selected key identities and proof obligations; not a complete audit of Eqs. 1–59. Numerical parameters below are dimensionless stress-test values, not physical estimates.

The original synced PDF was read across all 18 pages. Ambiguous formulas were visually checked on pages 5, 14, 15 and 17. Equation and page references below refer to that version. This is a mathematical consistency audit, not experimental validation. No external metrological claims were revalidated.

8 checks verified conditionally; 5 discrepancies; 6 proof obligations.

## Main findings

The fixed-coefficient Euler–Lagrange equation follows from the printed operational action. The claimed positive-parameter real harmonic frequency does not. The local fourth-order operator has growing parameter modes; this is not, by itself, a physical-time instability conclusion. Numerical substitutions for the mass ratio and Planck constant do not reproduce their printed values. The gravity worked example uses the inverse anchor ratio to the printed formula.

## Assumptions

The action check freezes κ, λs, k and treats R and G as prescribed. The root plot uses dimensionless local parameters, fixed G=H₀=R e₁ and a constant background radius. The functional-k and expanding-background cases are explicitly separated.

## Detailed checks

### EL · Fourth-order Euler–Lagrange equation — Verified
**Source:** Eqs. 9–11 · pp. 6–7 · **Type:** factor / sign

All four components follow by symmetry. Two integrations by parts require δH=δH′=0 at endpoints. Fixed κ, λs and k; prescribed G and R.

Residual / obligation: `0`
Assumptions: Clamped variations; coefficients independent of H

### KFUNC · Functional coupling contributes extra variation — Obligation
**Source:** Eq. 24 vs Eq. 11 · p. 12 · **Type:** missing step

If k=K[H,G], variation adds (1/2)||H−G||² δK (with the corresponding nonlocal functional derivative). Eq. 11 is only the frozen-k equation.

Residual / obligation: `extra functional-derivative term`
Assumptions: Must specify regulated overlap kernel and its H-dependence

### MODE · Harmonic substitution has a positive fourth derivative — Verified
**Source:** Eq. 12 · p. 7 · **Type:** sign

d⁴ cos(ωλ)/dλ⁴ = +ω⁴ cos(ωλ), not −ω⁴ cos(ωλ).

Residual / obligation: `0`
Assumptions: As stated in the check.

### STAB · Claimed real periodic frequency — Discrepancy
**Source:** Eqs. 3, 12 · pp. 4, 7 · **Type:** sign / stability

For κ, λs, rh² > 0 the printed ω⁴=−2λs rh²/κ has no real nonzero ω. For κu⁽⁴⁾+a u=0 with a>0, roots include positive real parts; not every solution is bounded. A sign flip alone does not make all fourth-order modes stable.

Residual / obligation: `ω⁴ + 2λs rh²/κ > 0`
Assumptions: Positive stiffness and restoring coefficient; λ is the path parameter, not automatically physical time

### HESS · Radial and tangential linearization — Verified
**Source:** Eq. 9 · nearby constant-radius case · **Type:** extension

Around H₀=G=R e₁: radial coefficient 4λsR²+k; three tangential coefficients k. Fixed G and k. This is a local test, not the full expanding-background dynamics.

Residual / obligation: `Matrix([[4*R**2*ls + k, k, k, k]])`
Assumptions: As stated in the check.

### BC · Boundary data do not guarantee closure or uniqueness — Obligation
**Source:** §2.3 · p. 7 · **Type:** proof

A fourth-order vector equation needs four scalar conditions per component (16 in 4D). Clamped endpoint data alone do not prove nonlinear BVP existence, uniqueness, or holonomy closure.

Residual / obligation: `Provide a boundary-value theorem and closure map`
Assumptions: As stated in the check.

### B · Projection constant arithmetic — Verified
**Source:** Eq. 6 · p. 5 · **Type:** numeric

3/(4π) = 0.238732414638. Arithmetic only: the packing-to-projection argument remains a proof obligation.

Residual / obligation: `0`
Assumptions: As stated in the check.

### MU · Mass-ratio formulas disagree with printed recovery — Discrepancy
**Source:** Eq. 7 vs Eq. 41 · pp. 5, 17 · **Type:** factor / transcription

Body √3/(2B⁵) = 1116.795558799; appendix 3/(2B⁵) = 1934.346649507; printed target 1836.152. Both were visually checked against the PDF. Relative body difference: -39.17739%.

Residual / obligation: `Body numerator √3; appendix numerator 3`
Assumptions: As stated in the check.

### HBAR · Planck-scale numerical substitution — Discrepancy
**Source:** Eq. 28 · p. 14 · **Type:** numeric

m₀ c ℓf B = 5.721992812e-35 J s, versus printed 1.054e−34 J s (ratio 0.542884). Uses the paper’s rounded anchors, not fitted values.

Residual / obligation: `ratio = 0.542883568`
Assumptions: As stated in the check.

### G · Gravity formula and worked substitution disagree — Discrepancy
**Source:** §6.4 · p. 15 · **Type:** units / inverse factor

Printed c²(m₀/ℓf)Ω gives 1.07218990e-34 with units kg m s⁻², not G. The worked 7.879e11 corresponds to ℓf/m₀; that inverse gives 6.65681988e-11 m³ kg⁻¹ s⁻². Inversion is a candidate correction, not a derivation of Ω.

Residual / obligation: `m₀/ℓf versus ℓf/m₀`
Assumptions: As stated in the check.

### UNITS · Coupling dimensions are inconsistent — Discrepancy
**Source:** §2.2 and Eq. 24 · pp. 7, 12 · **Type:** units

With H and λ lengths, all three Lagrangian terms have units M L⁻¹ T⁻² using §2.2 coefficients. But Eq. 24 gives [m₀c²/ℓf²]=M T⁻², not the stated [k]=M L⁻³ T⁻² for dimensionless Ω. Reconcile the parameter and action conventions.

Residual / obligation: `Eq. 24 differs by L³`
Assumptions: As stated in the check.

### GEO · Fixed sphere geodesic; expanding-radius extension — Verified
**Source:** Eq. 27 · p. 14 · **Type:** extension

For ||X||²=R(λ)² and X″ parallel to X, X″=[R′²+RR″−||X′||²]X/R². Eq. 27 follows when R is constant. Expanding R requires the extra radial terms.

Residual / obligation: `X·X″ = R′²+RR″−||X′||²`
Assumptions: R>0; constrained kinetic action; X″ normal to sphere

### SPEED · Arc length versus time parameter — Obligation
**Source:** §6.1 vs §1.1 · pp. 5, 14 · **Type:** units

For Euclidean arc length λ, ||dX/dλ||=1, not c. Substituting c requires a time parameter and consistent rescaling of coefficients.

Residual / obligation: `Specify λ and all derivative units`
Assumptions: As stated in the check.

### ISO · Spectral scaling is not an isomorphism proof — Obligation
**Source:** Eqs. 29–32 · p. 14 · **Type:** proof / missing map

n=ℓ+1 gives ℓ(ℓ+2)=n**2 - 1, not 1/n². A specified mode-to-frequency law, amplitude normalization, and invertible structure-preserving GR↔QM map are absent. Eq. 31 also drops k(H−G) without stating k=0 or H=G.

Residual / obligation: `Need explicit operators, domains, and intertwining map`
Assumptions: As stated in the check.

### UV · Finite regulator is not a UV convergence proof — Obligation
**Source:** Eqs. 13, 25 · pp. 8, 12 · **Type:** limits

A bounded curvature and a fixed positive regulator do not prove finiteness of all observables or the ε→0 limit. Supply the proximity kernel, measure, domain, and a dominating bound.

Residual / obligation: `ε>0 statement distinct from ε→0 convergence`
Assumptions: As stated in the check.

### METRIC · Lorentzian signature needs a defined projection — Obligation
**Source:** §1.2 · p. 5 · **Type:** proof

For a real full-rank map J, a pullback Jᵀ I J is positive definite, not Lorentzian. A different effective-metric construction must be explicit. Radial expansion alone is not the missing metric map.

Residual / obligation: `Specify effective metric, clocks and causal structure`
Assumptions: As stated in the check.

### LIMIT · Hydrogen ladder conditional limit — Verified
**Source:** Eq. 29 · p. 14 · **Type:** limit

For fixed positive prefactor C=ℏωℓf²/(2R²), Eₙ=−C/n² tends to 0 from below; E₂/E₁=1/4. This verifies an imposed ladder, not the physical derivation.

Residual / obligation: `0`
Assumptions: As stated in the check.

### TC · Technetium worked arithmetic — Verified
**Source:** Eqs. 17–18 · p. 10 · **Type:** numeric

From the stated rounded inputs: mlinear=6.202471509e-25 kg; Meff=1.625667782e-25 kg. Checks substitution only; external evaluated-mass accuracy and the origin of S are not verified.

Residual / obligation: `vs printed Meff: 0.004170%`
Assumptions: As stated in the check.

### FD · Clamped first variation versus finite difference — Verified
**Source:** Eq. 11 · independent numerical test · **Type:** numeric

8,193-point quadrature on [0,1]; h=R+0.1cos(2πλ), G=R, δh=sin²(πλ). Central energy difference at ε=1e−5 versus ∫EL δh: absolute residual 3.345e-11. This probes one smooth path, not all solutions.

Residual / obligation: `3.344525e-11`
Assumptions: As stated in the check.

## User identities

Expressions are parsed through a restricted arithmetic AST, not Python eval. A zero symbolic residual is a conditional algebraic identity under the declared real/positive symbol assumptions. Numerical samples (12 positive-domain samples, deterministic seed 42) can falsify but cannot prove an identity. Integer n,l samples start at 1. Domains and singular points are not exhaustively covered.

- **Fourth derivative of a harmonic mode**: Verified; residual `0`; maximum sampled residual 0.0.
- **S3 spectrum under n=l+1**: Verified; residual `0`; maximum sampled residual 0.0.
- **Dropped coupling: Eq. 30 to 31**: Discrepancy; residual `k*(-g + h)`; maximum sampled residual 2.1238442923762206.

## Nearby proof extension

The constant-radius geodesic result extends to a prescribed varying radius: differentiating X·X=R² twice gives X·X″=R′²+RR″−||X′||². With X″=aX and R>0, divide by R² to obtain X″=[R′²+RR″−||X′||²]X/R². SymPy verifies the twice-differentiated constraint identity. This extension does not prove GR–QM equivalence.

The Hessian of (λs/2)(||H||²−R²)² at H=R e₁ is 4λsR² e₁e₁ᵀ. Adding frozen coupling kI yields one radial coefficient 4λsR²+k and three tangential coefficients k. SymPy checks this matrix exactly.

## Formalization status

Lean and Lake were not installed in this environment. No machine-checked Lean proof is claimed. The requested alternative—extension to a nearby case—is supplied and symbolically checked above. The full isomorphism, UV convergence and emergent-signature statements remain open obligations.

## Reproduce

Run all cells in worldline_audit.ipynb with Python, sympy and numpy installed. It contains the complete audit engine, parameter values, identity inputs and plots. No hidden source files or external APIs are needed.