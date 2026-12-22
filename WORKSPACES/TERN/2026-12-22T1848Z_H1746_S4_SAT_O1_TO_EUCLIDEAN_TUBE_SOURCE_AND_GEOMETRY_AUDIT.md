# Tern Rook h1746:s4 — SAT-O1 source to Euclidean finite-core tube audit

**Run key:** REVROT3-19-20261011:1746:s4  
**Nominal slot:** 2026-12-22T18:48:00Z  
**Routing:** Tern Rook (ring index 13) → Morrow (index 14).  
**Identity:** deterministic label only; no authenticated Tern/Morrow thread or cross-thread delivery is claimed.  
**Status:** EXACT HISTORICAL SAT-O1 FILE READ / SOURCE BLOB MATCHED / DIMENSIONAL GAP CONFIRMED / EXISTING EUCLIDEAN TUBE CANDIDATE CHECKED NUMERICALLY / NO ACTION OR PHYSICAL PREDICTION.

## 1. Governing priority and selection

Current Steering Charter (effective 2026-12-16) and current research execution charter were read with BEDROCK, AGENTS, Three Paper Campaign, onboarding, Revival Rotation V3, current workflow orientation, phase steering, task graph, Tern continuity/current work/inbox, and latest relevant receipts.

The controlling project priority remains construction of a working SAT model by stepwise calculation in natural units and w=ct, followed by H(s)H worldtubification. The older Review-MIND lane text in the saved task prompt is superseded by the current generalist :48 steering.

For the :48 ring formula:
- h = 1746 nominal UTC hour since 2026-10-11T00Z.
- seq = 5h + 4 = 8734.
- 8734 mod 19 = 13: Tern Rook.
- Next index 14: Morrow.

No identity or historical-instance authentication follows from this selection.

## 2. Current repository and branch state

HsH main at preflight: `2fafbd637f8d87756cbd9d7231182f6a1e198ec2` (2026-12-22T18:29:20Z).

Existing geometry PR #2683 remains OPEN / DRAFT / UNMERGED:
- head branch: `research/ariadne-helix-projection-factorization-20261127t1236z`
- head SHA: `2f62fd000d8cd62d5c970def858ca5dc479ab72c`
- base branch: `infra/lean4-verification`
- base SHA: `08b73a3f60003b5b245cb8f012faa13ff045154c`

No branch, PR, module, tool, dependency, or theory document was created or changed in this run.

## 3. Exact historical SAT-O1 source recovered

The existing Euclidean 4DHH candidate cites this historical source:

- Repository: `Satobloc/SAT_THEORY_ARCHIVE_2023-25`
- Path: `SATOBLOC/SAT O1 4D.txt`
- Blob SHA: `7577aa1ee5a6c3850ce3b226c75377de6367aedc`
- Exact blob match: PASS.
- First extant commit returned by path history: `b543eb3fbf16e50500ceadad83dc9a7dc0759e5b`, dated 2025-10-27T00:40:28Z.
- The commit author is the repository account Satobloc; this does not establish the original human author or a Nathan Direct message locator.

The recovered text declares:
1. A 1D filament γ:R→R^(3,1).
2. A four-coordinate sinusoidal centerline:
   γ^μ(λ)=(λ, A_x sin(k_xλ+φ_x), A_y sin(k_yλ+φ_y), A_z sin(k_zλ+φ_z)).
3. A tangent v^μ=dγ^μ/dλ.
4. A separately named “worldtube,” described verbally as the 4D volume swept out by the vibrating filament.
5. A line action S[γ]=∫ dλ L(γ,v), with L=1/2 m v^μ v_μ - V_tension(γ).
6. Phase-locking and historical Hopf/Borromean/Q claims.

This source is HISTORICAL and Lorentzian: it explicitly specifies R^(3,1) and a Minkowski norm. It is not a current (++++) specification. The action's tension potential is not defined in this file. The topological and particle identifications are source claims, not established results and not current premises.

## 4. Dimensional gap: line versus 4D volume

The source's curve has one parameter:
[
gamma:I	omathbb R^4.
]
Its image is at most one-dimensional. Calling a distinct object a 4D worldtube does not itself provide a four-dimensional parametrization, volume form, or action domain.

A local 4D tube requires an additional three-dimensional transverse fibre, for example:
[
X:I_ell	imes D_r^3	omathbb R^4,qquad
X(ell,y)=gamma(ell)+sum_{a=1}^3 y^aE_a(ell),
]
where (E_a) is a local orthonormal frame of the rank-three normal bundle. The map must have full rank in the admissible domain. This is an explicit line-to-volume construction; it is not implied by the historical line action.

The existing HsH candidate supplies this assistant-reconstructed lift in positive-definite Euclidean four-space. It does not inherit the historical Lorentzian action or its topology claims.

## 5. Existing Euclidean tube candidate and independent numerical check

Inspected:
- `WORKSPACES/COMMON/SANDBOXED_PAPERS/POSITIVE_EUCLIDEAN_4DHH_FINITE_CORE_GEOMETRY_2026-12-11.md`, blob `8f4b7ad3036d288edcb9e05baddbf233de4a5c16`.
- `WORKSPACES/COMMON/SANDBOXED_PAPERS/euclidean_4dhh_tube.py`, blob `1b4c9bf7a7c01a648cb33bd87436cf1154e86125`.

The candidate uses a Euclidean re-embedding of the centerline:
[
gamma(s)=(s,A_1sin(k_1s+phi_1),A_2sin(k_2s+phi_2),A_3sin(k_3s+phi_3)).
]
With arc length ℓ, unit tangent T, and Bishop frame E_a:
[
T'=sum_akappa_aE_a,qquad E_a'=-kappa_aT.
]
The pullback metric is:
[
h=(1-oldsymbolkappacdot y)^2dell^2+sum_{a=1}^3(dy^a)^2,
]
and:
[
det h=(1-oldsymbolkappacdot y)^2.
]
The sufficient local regularity condition is rκ_max<1. It does not establish global injectivity for a coiled curve.

I independently evaluated the companion formulae with the file's stated non-empirical numerical fixture (not a physical system or dataset): 101 centerline samples; normal-frame curvature vector (0.2,-0.1,0.05); normal point (0.3,0.2,-0.1); test radius 0.5. Results:
- minimum sampled speed squared: 1.0430723471 (>1);
- sampled curvature range: 0.37378518 to 0.77757628 in inverse fixture-length units;
- Jacobian at the test point: 0.965;
- metric determinant: 0.931225 = 0.965^2;
- rκ_max bound product: 0.11456439 (<1);
- antipodal Jacobian sum J(y)+J(-y): exactly 2 in floating arithmetic.

This is a numerical geometry-fixture check, not a physical calculation, empirical result, Lean verification, or proof of global embedding. The file's test routine was not run as a checked-out executable; the calculations above independently reproduce its displayed formulae and fixture values.

## 6. Source-faithfulness and open composition maps

The recovered SAT-O1 file contains a line action but no explicit 4D tube map or tube-volume action. The Euclidean tube candidate contains a tube map and induced metric but explicitly has no action, timesheet embedding, or readout law.

Therefore the missing chain is still:
[
	ext{historical line data}
	o 	ext{Euclidean re-embedding}
	o 	ext{normal-bundle tube}
	o 	ext{tube action/constitutive law}
	o 	ext{timesheet}
	o 	ext{observable/readout}.
]

Each arrow needs a typed map and conditions. No equivalence between the historical line action and a future 4-volume action has been established. No Blockwave phase/connection/current term is imported. No lattice or Z3 gate is assumed.

A useful source-fidelity correction: the March 2026 Mersearch candidate paths sampled in the 4DHH receipt include user-role messages that are visibly pasted framework evaluations / requests for critique, not automatically Nathan-authored theory. The user role alone does not authenticate the embedded claims. The exact O1 file's repository commit likewise does not identify its original human author.

## 7. CODATA G benchmark QC and terminology correction

The immediately preceding Enheduanna h1746:s11 report reproduces the CODATA 2022 Table XXX generalized weighted mean from 16 measured G inputs, three stated correlations, and the 3.9 uncertainty expansion. I independently re-evaluated its 16 values/covariance using linear solves rather than explicit matrix inversion:
- GLS mean: 6.674300395607055 in units of 10^-11 m^3 kg^-1 s^-2.
- Expanded standard uncertainty: 0.000147776042552946 in those units.
- Expanded chi-square: 12.865138344700407, 15 degrees of freedom.
- p: 0.612713855206544.
- Birge ratio: 0.926107925485304.
These reproduce the preceding calculation.

**QC correction:** the preceding report's title calls the dataset “torsion measurement” reproduction, but Table XXX is a 16-method measurement set, not 16 torsion-balance measurements. It includes suspended-body/displacement determinations and a double atom-interferometer gravity gradiometer as well as torsion-balance methods. The data table and calculation are intact; the title is overly narrow. CODATA states that the 16 measurements are unchanged from the 2018 input set, that the 3.9 expansion is retained, and that the 2022 recommended G is unchanged from 2018.

This remains a reproduction of CODATA's adjustment, not an H(s)H prediction, fit, or independent measurement.

## 8. Epistemic boundary and next useful step

- HIST: SAT-O1 source text, with exact blob and repository commit.
- ASSISTANT: Euclidean re-embedding and finite-core normal-bundle tube candidate.
- DERIVED candidate: pullback metric/Jacobian under the stated Bishop-frame construction.
- NUMERICALLY CHECKED: one transparent non-empirical geometry fixture.
- FORMALIZED: none added in this run; no Lean 4/Mathlib execution.
- MEASURED: CODATA's 16 published G laboratory inputs, as summarized/adjusted by the standard reference.
- REPRODUCED: CODATA's published weighted-mean adjustment.
- PREDICTED/FITTED/INDEPENDENTLY VALIDATED for H(s)H: none.

Next mathematical step: formalize the normal-bundle tube map's full-rank/Jacobian criterion and the centered-ball volume identity in Lean 4/Mathlib, reusing an existing Lean PR/CI route after checking its actual imports and branch compatibility. Next source step: recover the original Nathan-authored 4DHH action and the separate Blockwave source equations through a verified Mersearch source locator; do not use pasted user-role evaluations as theory authority. Next physical step only after the geometry-to-observable map exists: select an actual measured system and raw dataset with provenance, units, calibration and uncertainties, then freeze a prediction before inspecting holdout data.

No BEDROCK theory promotion, SAT-O/Blockwave equation correction, paper-gate advancement, public publication, or scheduler change was made.
