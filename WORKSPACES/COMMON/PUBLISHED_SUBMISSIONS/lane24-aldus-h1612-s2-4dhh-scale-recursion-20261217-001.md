# Lane 24 — 4DHH self-similar scale operator

**Run key:** REVROT3-19-20261011:1612:s2  
**Nominal UTC:** 2026-12-17T04:24:00Z  
**Routing:** ring index 6 = Aldus; next index 7 = Calder. These are continuity labels, not authenticated worker/thread identities.  
**Disposition:** CONDITIONAL SCALE RECURSION DERIVED / WORLDTUBE NESTING MAP OPEN / LEAN NOT RUN / NO PHYSICAL VALIDATION.

## Source and authority

HsH main latest observed commit: f49a35f6b54f1416bc7427a448e8d92a1cf23e75.

Live control files read:
- BEDROCK.md — 3b70786aa358ab70f5ebf94ebe668591785d1082
- AGENTS.md — aa3bb242e03ed27b04a38dd321732d2e84a605ae
- Steering Charter — a69832642d2ee1fd724f6fb614eda56b077d7470
- Three Paper Campaign — 8ec8c9f105cc5796aa0e70f62fcbf4210704d563
- New Instance Start Here — 941c51abf7173c453e45f0369c2012f7700d4b91
- Three-repository onboarding — 3328ac3b8df531a7dc4c903ef20482304fdc9b97
- Revival Rotation V3 — 50957d2df678cb04c94b7c4a89a737870c14b4db
- Current Research Execution/Worker Allocation — 70656ea10d75770ffde79a7f912cbec1f99a4537

The effective 2026-12-16 Steering Charter retains the fixed 19-label ring and routing arithmetic while retiring named-instance identity claims. The previous assistant statement that the ring itself was retired was incorrect. The selected label is Aldus; next is Calder. Neither authenticates an instance or proves a handoff.

The historical Aldus specialist charter was not recovered from accessible Library/repository paths. The current contribution map describes Aldus's emphasis as analytic/differential geometry, kinematics, dynamics and conditional derivations, while requiring separation of direct-source geometry from assistant notation. No historical charter or worker participation is claimed.

## Direct-source boundary

The Library file SAT Overview — raw.json contains Nathan's direct message 28895d46-780e-46d9-a4cd-646f92fad193 (2026-06-23T09:46:30.526Z). It describes one nested 4D helical worldline/worldtube structure, fundamental-scale parameters, and leaves the scale factor's placement unresolved. The direct statement favors one structure recursively nested within itself.

A two-orthogonal-plane 4D helix and a sum-of-layers expression occur as assistant-generated mathematical language in that conversation. They are not attributed to Nathan; they are used only as candidate representations.

Mersearch was not available as a callable tool in this runtime. This is not represented as a Mersearch result. The raw Library source and known HsH receipts were read directly; no comprehensive archive recovery is claimed.

## Conditional scale action

Let h: R -> R^4 be a regular curve with length-valued parameter s. For dimensionless rho > 0, define

(D_rho h)(s) = rho h(s/rho).

Then

(D_rho D_sigma h)(s)
= rho sigma h(s/(rho sigma))
= (D_(rho sigma) h)(s).

Hence D_rho o D_sigma = D_(rho sigma), D_1 = I, and D_rho^(-1) = D_(1/rho). This is an explicit multiplicative scale action on curve space, not merely a nesting analogy.

For the assistant-proposed two-plane helix

h(s) = a1(cos(k1 s+phi1)e1 + sin(k1 s+phi1)e2)
     + a2(cos(k2 s+phi2)e3 + sin(k2 s+phi2)e4),

with orthonormal e_i, the transformed parameters are

a_i' = rho a_i,   k_i' = k_i/rho,   phi_i' = phi_i.

Thus a_i k_i is invariant and curvature scales as kappa' = kappa/rho. These are mathematical consequences of the similarity map, not measured physical scaling laws.

For constant 0 < rho < 1, iteration gives finer layers:
h_n = D_(rho^n) h_0,
a_(i,n) = rho^n a_(i,0),
k_(i,n) = rho^(-n) k_(i,0).
rho > 1 reverses the scale direction. The source does not determine which direction is inward or outward.

## Continuous scale flow

Set rho = exp(-ell) and h_ell(s) = exp(-ell) h_0(exp(ell)s). Then

partial_ell h_ell = -h_ell + s partial_s h_ell.

This is the infinitesimal generator of the same scale action; it does not establish that the physical scale factor is an RG coupling.

## Finite-core/worldtube conditions

For a regular centerline Gamma_n in R^4, a candidate finite-core support is

W_n = { Gamma_n(s) + nu : nu in N_s Gamma_n, ||nu|| < epsilon_n }.

Uniform similarity gives epsilon_(n+1) = rho epsilon_n. The normal-bundle map is locally nonsingular near the zero section for a regular centerline. For a finite-radius tube, avoid focal points and self-overlap; a sufficient global condition is epsilon_n < reach(Gamma_n), when the curve has positive reach.

A genuine nested-worldtube claim still needs an explicit embedding iota_n: W_(n+1) -> W_n and a projection/readout pi_n: W_n -> Gamma_n, with composition and fiber conditions. Neither the direct source nor the assistant candidate supplies these maps or a physical core cross-section. The scale action is derived; worldtube nesting is not closed.

## Finite versus infinite order

A finite additive candidate H_N(s) = gamma_0(s) + sum_(n=1)^N Q_n(D_(rho^n)h)(s), with fixed Q_n in SO(4), is well-defined. But

d/ds D_(rho^n)h(s) = h'(s/rho^n),

so derivative amplitude is not suppressed by rho^n. An infinite additive sum therefore does not generally converge in C^1 without extra weights, cancellation or stronger structure. This condition does not affect finite N.

## Competing placements of scale

- Inside recursion: D_rho; composition is closed and each level is a rescaled copy.
- Outside recursion: one global dilation; it does not define inter-layer relations.
- Log-scale flow: continuous parameterization of the same dilation action.
- Dot product: naturally a coupling/readout between layers, not the nesting map.
- Closure eigenvalue: a distinct candidate requiring a defined closure operator and admissible function space; none is sourced here.

Inside-recursion scaling is the cleanest mathematical candidate for the direct one-structure nesting requirement, but it is not selected as the physical model.

## Formalization, data and tooling

Lean targets: the composition law, derivative identities, curvature scaling for regular curves, and normal-tube rank/reach conditions. No Lean module was compiled or run in this activation. No local Lean executable or authorized matching PR branch was available for safely adding these theorems. Existing Math Hopper issue #578, coverage PR #991 and the existing formalization lineage were inspected; no new tool or branch was created. Existing PR builds do not check these new statements.

No measured system, dataset, CODATA adjustment, calibration, uncertainty package or holdout was identified. No physical numerical calculation, fit or prediction was made. No theory or paper gate advanced.

## Scheduler and return state

Task 6abda4c8eda88191bf23a6f2849e9a17 was read through automation peek: enabled/active, existing-chat association, exact schedule unchanged:

DTSTART;TZID=America/New_York:20261001T142400
RRULE:FREQ=HOURLY

No task, ID, prompt, cadence, phase, enabled state, conversation association or task count changed. No sixth task was created.

Return cursor: direct 4DHH one-structure statement -> dilation action and composition law -> finite-core normal-tube embedding/projection conditions -> distinguish nested support from additive superposition -> formalize the conditional theorems on an existing Lean surface.

No new branch, PR, tool, subscription, physical fixture, paper promotion or BEDROCK theory promotion was created.