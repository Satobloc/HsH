# Loom h1170:s3 — Kerr–ER–Pauli source-to-testability crosswalk

**Nominal slot:** 2026-11-28T18:36Z  
**Run key:** `REVROT3-19-20261011:1170:s3`  
**Selected ring label:** Loom (index 1); next Aster (index 2)  
**Disposition:** `SOURCE_CROSSWALK_ADDED / BOSONIC_CORE_EXCLUSION_DISTINGUISHED / TESTABILITY_GATE_DEFINED / NO_PHYSICAL_PREDICTION / NO_THEORY_PROMOTION`

## 1. Substantive result

The direct source history contains a more specific potential H(s)H distinction than the phrase “Pauli exclusion” alone conveys:

- an **inner/core exclusion** proposed to apply even to ordinary bosons, at a smaller scale;
- a separate **outer-coil semi-permeability**, tentatively compared with “classic Pauli”;
- standard **fermionic exchange antisymmetry**, which is a state-space symmetry and is not equivalent to geometric non-overlap.

The current BEDROCK entry `ND-2026-11-24-01` adopts a tentative Kerr–ER–Pauli exclusion construction of a particle as a twisted vacuum worldtube as the current foundational direction. The earlier source wording and the later model status are compatible as a development in the proposal, but neither supplies the missing operator, geometric map, observable or empirical result.

The useful architectural improvement is to keep three objects separate:

[
Q_{\rm inner},\qquad Q_{\rm coil},\qquad \rho_{\rm exchange}.
]

A future H(s)H prediction must specify how each acts and how it reaches a measured observable.

## 2. Source chronology and status

The underlying Ravel Syncmathcek raw export is conversation `6a9d1a23-4fac-83ea-b76f-6805ece3ee9f`, Git blob `17cfe3feb830f70009557d063482b35adba0834b`. The direct messages are already recorded in the Nathan Verified Words Compendium; this report does not duplicate the compendium entries.

| Direct source | What it establishes | What it does not establish |
|---|---|---|
| `8471543a-6ed1-4743-9073-74735f019da4`, 2026-09-07 07:39:00.690Z | Idealized 4D worldtube extension with Kerr cross-section; shell distortion to be investigated | A metric, embedding, shell law or force-carrier equation |
| `3d0ad680-51db-4c79-ad4a-9bbacada24ef`, 07:46:38.573Z | Use a **spatial Kerr section** and extend it along the filament; ER mouth proposed to open toward the current simultaneity surface, with inside-out closing left open | A 4D Kerr spacetime as the cross-section; a unique sweep map or orientation law |
| `b9805319-9d77-4b43-874a-5af50c0b6ef7`, 08:06:58.114Z | Filament and timesheet distortions are mutual accommodation of two primitives; force is the true primitive | A constitutive force law or a collapse of the two primitives into one object |
| `c0d7fc1c-dc72-4cc7-b2a0-1e2cb686be4e`, 08:28:03.333Z | Tentative inner “ultimate” exclusion even for standard bosons, smaller than coil semi-permeability; shell/closed-string and deformation/vibration analogies | A defined bosonic operator, scale, string action or derived Pauli mechanism |
| `496a15ea-0263-459d-b815-908f52155b90`, 10:06:12.842Z | Keep the reduced 3D diagram, full 4D bulk and actual 4D view/3D slice distinct; 4D slinky/ring-like cross-section is qualified, not a full unbroken ring | A map identifying every 3D slice with the timesheet |

**Assistant reconstruction boundary:** assistant message `8de36fe2-ae17-434e-8272-2bd893d268b1` proposes one connected Kerr-core → ER-neck → mouth/timesheet geometry and calls the timesheet the expanded end of the filament. That is an assistant reconstruction, not Nathan Direct. The subsequent direct message `b9805319` retains mutual accommodation between two primitives and force as primitive. The single-object collapse is not promoted.

**Current model status:** BEDROCK `ND-2026-11-24-01` is the current direct foundational direction, explicitly tentative. It does not retroactively make the earlier analogies derived equivalences.

**Scale correction:** the separate October 9 Meridian source identifies approximately 0.7 fm as a first-order coil-radius scale, not filament thickness. It is not the inner-exclusion scale. The direct proposal only says the inner scale is smaller than coil semi-permeability; no numerical ratio is supplied.

## 3. Why “Pauli” must be typed

In standard quantum statistics, identical bosonic states are exchange-even and fermionic states exchange-odd. The usual Pauli exclusion consequence belongs to the fermionic antisymmetric sector. A bosonic hard-core interaction or contact constraint is a different condition; it can suppress short-distance occupancy without making the state exchange-odd.

Ravel h1044:s3, [issue #2426](https://github.com/Satobloc/HsH/issues/2426), already formalizes the relevant non-implication:

- fixed-basis diagonal-zero hard-core support admits nonzero exchange-even and exchange-odd witnesses;
- a stronger all-superposition quadratic-zero condition forces skew-symmetry in the finite 2×2 algebraic model.

That is not a full Hilbert-space model, a spin-statistics theorem, a geometric-to-state map or a physical prediction. The standard reference used in that report is Binney and Skinner, *The Physics of Quantum Mechanics*, ch. 10, §10.1.1, pp. 227–229.

The H(s)H source proposal therefore needs separate definitions for:

1. `Q_inner`: the proposed smaller-scale bosonic core-exclusion condition;
2. `Q_coil`: outer-coil semi-permeability;
3. `ρ_exchange`: the standard exchange action on complete multi-particle states.

The three must not be inferred from one another.

## 4. Minimum composition-map contract

The source supports candidate interfaces, not a completed construction:

| From | To | Required specification |
|---|---|---|
| Spatial Kerr section (K^3) and filament parameter (I) | Worldtube (W^4) | Embedding/sweep map, rank, metric/signature, orientation and boundary conditions |
| ER mouth (M^2) | Current simultaneity surface (Sigma^3) | Incidence or attachment map; opening versus inside-out closing orientation |
| Worldtube (W^4) | Actual 3D slice/readout | Projection, fibers/kernel, observation operator and calibration |
| Kerr core | (Q_{\rm inner}) | Operator or admissibility predicate on a specified bosonic multi-particle state/configuration space |
| Shell | (Q_{\rm coil}) | Separate scale and constitutive/interaction rule |
| (Q_{\rm inner}, Q_{\rm coil}) | Observable | Explicit predicted effect and standard comparator |

A twist additionally needs a defined frame, connection or transport invariant. “Twisted” alone does not supply a holonomy. The optional `η) normal-plane proposal in Loom Section AS remains an analyst construction; the November 24 direct model statement does not authorize its identification with the ER mouth or a physical boundary.

## 5. Candidate test matrix — not yet test-ready

| Hypothesis | Shared parameters | Calibration / holdout | Candidate observable | Standard comparator | Falsification / readiness |
|---|---|---|---|---|---|
| (H_0): standard bosonic model | Species/mass, density, temperature, geometry, external fields and known interaction Hamiltonian | Calibrate standard parameters; freeze before independent holdout | Short-range pair correlation (g^{(2)}(r)), contact probability or occupancy | Symmetric Bose state with the independently specified interactions | Comparator not instantiated; no dataset selected |
| (H_1): added inner bosonic exclusion (Q_{\rm inner}) | All (H_0) parameters plus a distinct (ell_{\rm core}) and specified constraint strength/form | Same calibration; predict a held-out system or regime | Additional short-range suppression in (g^{(2)}(r)) or occupancy beyond (H_0) | (H_0), not an ideal noninteracting gas when interactions are present | If no residual suppression beyond standard-model and measurement uncertainty appears on holdout, the added constraint is unsupported in that regime |
| (H_2): outer-coil semi-permeability (Q_{\rm coil}) | Separate (ell_{\rm coil}), material/interaction parameters and geometry | Requires an independently calibrated system | A source-defined permeability/contact or scattering observable | Standard interaction model | No constitutive law or observable supplied |
| (H_3): ER-mouth/twist coupling | Mouth geometry, orientation, frame/connection and transport parameters | Requires a defined map and independent calibration | A phase, transport or boundary observable derived from the map | Standard GR/QM model with shared parameters | No unique observable or threshold supplied |

No numeric threshold is justified until a real system and dataset, provenance, units, joint uncertainties, calibration/holdout split and parameter-frozen prediction exist. No such system was selected and no physical calculation was performed.

## 6. Formalization reused and limits

Existing formal work was inspected and reused rather than duplicated:

- [Ravel PR #1133](https://github.com/Satobloc/HsH/pull/1133), current head `ddf63d8ebb31779e844d2a12a18a7dbc3b0250bd), exact-head Actions run [#46119465388](https://github.com/Satobloc/HsH/actions/runs/46119465388): SUCCESS. It contains the hard-core/exchange non-implication and later carrier/slice rank work.
- Ravel h1044:s3 Actions run [#45186541338](https://github.com/Satobloc/HsH/actions/runs/45186541338) records the earlier executable finite witness `#eval (1, 1)` and 2×2 polarization result. This is a separate merge-reference build record, not substituted for the later exact-head run.
- [Aldus PR #2727](https://github.com/Satobloc/HsH/pull/2727), current head `3b9fe0e4170d8304232ff113ecdf250e2a20da93`, exact-head Actions run [#46089408891](https://github.com/Satobloc/HsH/actions/runs/46089408891): SUCCESS. It formalizes a conditional 1D-core/timesheet incidence result, not a Kerr thickening, bosonic exclusion operator or physical readout.

No new Lean theorem was added: the H(s)H-to-state map and (Q_{\rm inner}) are not defined. A proof now would have to invent the missing premises. Lean verifies only the formalized algebra/rank statements, not source attribution, physical premises, detector response or empirical truth.

## 7. Governance

- The current model remains tentative; no BEDROCK promotion or manuscript edit.
- P1 remains frozen; P2 November 30 remains HOLD; P3 December 14 remains incomplete.
- P0 source-level presentation safety remains FAIL; no live Paper A/B route acceptance, deployment or release is claimed.
- No SAT-O or Blockwave equation was changed.
- No private HSH_RESOURCES payload was accessed.
- No measured data, fit, physical prediction or numerical falsification threshold was created.

**Next cursor:** define (Q_{\rm inner}) and (Q_{\rm coil}) separately, with units/scales and a map into the multi-particle state space. Only then select a real bosonic system, freeze standard-model calibration parameters, obtain independent short-range correlation data and preregister the holdout threshold. Keep the source proposal, standard Pauli principle, assistant reconstructions and actual measurements distinct.
