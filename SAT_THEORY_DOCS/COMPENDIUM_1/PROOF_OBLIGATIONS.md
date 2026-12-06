# H(s)H adaptation: minimal typed equation architecture

This is a source-grounded formalization blueprint, not an adopted physical theory.

## Layer 0: ambient arena
- Current controlling exact kinematics: Minkowski spacetime as baseline.
- Historical SAT Euclidean 4-block remains available as a source-specific representation, but a time coordinate in that block is not automatically a physical Lorentzian time without a declared simultaneity map and induced metric.
- Lean structure: `AmbientModel`, `Metric`, `WorldtubeDomain`, `ReadoutMap` with explicit type parameters and no silent signature changes.

## Layer 1: Universal Indicatrix kinematics
Historical: `y(λ)=r(λ) R(λ) x₀`, `R(λ)∈SO(4)`, `Ω=Rdot R⁻¹`, `ydot=rdot R x₀ + r Ω R x₀`.
Typed consequence: `Ωᵀ = -Ω`; `RᵀR=I`; `RᵀRdot` is skew. A decomposition of velocity into radial and rotational components is exact. A scalar rotational-energy expression involving `||Ω||_F²` needs separate interpretation and must not be conflated with point speed: `||Ω y||²` is the point-specific rotational speed squared.

## Layer 2: constrained sphere geodesic
Historical Source A: `X'' + (||X'||²/R²)X=0`.
Hypotheses: `X·X=R²`, `X·X'=0`, parameterization regular, and sphere constraint differentiated twice. This equation expresses vanishing tangential acceleration for a constrained free geodesic. It is a special limit, not the universal worldtube dynamics.

Historical Source B plus-sign expression is rejected and corrected in the source-specific way recorded in LEAN_STATUS.md.

## Layer 3: finite-core worldtube
Let centerline `γ:I→M` be regular and let `K_s` be a positive-extent fiber in the normal bundle. Define `F(s,u)=γ(s)+N_s u` only once a specific metric and normal frame have been chosen. Formalize separately:
- rank/immersion: `det(dFᵀ dF)>0` for Euclidean model or metric-appropriate nondegeneracy;
- local normal-coordinate focal bound;
- global injectivity / reach;
- material transport and frame twist, if physically specified.
Do not infer global embedding from local Jacobian positivity.

## Layer 4: physical time/readout
Specify timesheet `Σ`, normal/time field, projection or intersection map, and actual measured observable. Prove which properties are invariant under allowed reparameterizations and coordinate changes. Establish observational-map fibers and identifiability before claiming information preservation.

## Layer 5: variational dynamics
Only source-backed action with typed units and admissible variations is formalized. Distinguish hard constraints (Lagrange multiplier or constrained manifold) from soft penalty terms. Stability requires second variation on the admissible tangent space, not just a stationary Euler-Lagrange solution.

## Lean plan
Module split:
1. `SAT.Geometry.SphereGeodesic`
2. `SAT.Kinematics.UniversalIndicatrix`
3. `HSH.Worldtube.NormalBundle`
4. `HSH.Worldtube.Embedding`
5. `HSH.Readout.Timesheet`
6. `HSH.Information.ObservationalMap`
7. `SAT.HSH.Variational.Stability`

Each module should contain theorem statements with assumptions and independent test examples only where permission/data rules allow. No imported axiom may silently assert the physical mechanism under investigation.

## Newly recovered source-grounded finite-core predecessor
`Satobloc/HsH/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/loom-finite-core-fiber-bending-20261023t23z-001.md`, blob `330b0daef9e8cb8e3b397cad1dbc810ec30e8f55`, gives the exact Euclidean normal-tube map `F(s,y)=X(s)+Σ yᵢNᵢ(s)`, with relatively parallel normal frame, `J=1-κ⃗·y`, and offset-fiber curvature `κ_y=|κ⃗|/J` on `J>0`. It explicitly labels the quadratic fiber bending density a comparator, not a derived SAT action. The H(s)H formalization should reuse this exact geometric layer (after independent Lean checking) and keep the conditional energy functional separate. Local `J>0` does not establish global embedding; global reach remains a separate theorem.
