# h1240:s0 - Moving-plane geometry, tube boundary, and the 2D area-Jacobian gate

**Disposition:** SOURCE-FIDELITY AUDIT / CONDITIONAL ALGEBRA / NO PHYSICAL TEST / NO THEORY PROMOTION.

**Execution note:** The nominal ring label is Aldus. This is assistant-level source reconstruction, not authenticated Aldus-thread participation. No cross-thread delivery is claimed.

## 1. Primary source cluster

### 2024 line, helix, and moving-plane construction

Source: [DIMENSIONAL GRAVITY raw conversation](https://github.com/Satobloc/HsH/blob/main/DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_11/24.03.22%E2%80%A226.06.01%E2%80%A2DIMENSIONAL%20GRAVITY%20%E2%80%94%20raw.json), conversation 252d05c0-22ed-4ea2-a474-7966ab13145a, Git blob 2cea1924266418e19b825b95ae51e6b7cbace7e1, 466 mapping entries and 138 user-role messages.

Relevant direct user messages:

- 2024-03-22 15:20:20Z, aaa2269b-7eab-4781-9454-647098d6747f: the static configuration is a one-dimensional line intersecting a two-dimensional plane at one point. The assistant had jumped ahead by introducing time; the user explicitly corrected that. The two intersections are points S and H, not a helical trace on the static plane.
- 2024-03-22 15:29:30Z, aaa2d0b1-017d-453e-b95a-b23915f87d32: after motion is separately introduced, a plane moving along the lines makes the helical-line intersection trace a circle around the straight-line intersection. Its angular rate depends on helix pitch and plane speed.
- 2024-03-22 15:35:10Z, aaa2a1cc-e884-4f6a-800f-8afc29ab221a: the circular radius is not set by pitch. It is the fixed radial separation between the straight axis and the helix.
- 2024-03-22 16:57:54Z, aaa2a868-90fa-439f-9d9d-4cf95519ab91: the construction is lifted one dimension: 4D strings intersect a 3D time surface at particle points.
- 2024-03-22 17:17:48Z, aaa25d94-62d9-441e-92e9-75d4dbfc1522: a proton is proposed as three intertwined strings; twist and bend are proposed to govern its motion.
- 2024-03-23 03:44:26Z, aaa26f3d-e831-49cd-976e-a85c5e3b749d: spherical expansion is optional, and the whole model is explicitly an abstraction/heuristic rather than an assertion of the universe's true nature.

These are geometric and kinematic descriptions. No Nathan Direct equation for the moving-plane or helix motion was recovered in this cluster.

### 2026 tube, core, boundary, and timesheet construction

The Library-held raw export is identified in [source-custody issue #2839](https://github.com/Satobloc/HsH/issues/2839): conversation 6aecede1-4c08-83e9-abc4-da64f59a4f51, 1,150 mapping entries, 8,331,175 bytes, SHA-256 875cded95fc0c693c610f2d4b58e5966fd4f407c4b3384d6927da601bba5413d.

Relevant direct user messages:

- 2026-11-08 18:05:28Z, bcbe9ee8-b621-4a40-9edb-b34c17783be5: a tentative 4D tube region around a 1D core, bounded by a 3D boundary. The mouth, timesheet intersection, Kerr/ER reading, and possible 2D worldsheet reduction are tentative.
- 2026-11-08 18:36:17Z, f9356192-0ec6-4a9c-ab53-ab76bf75c42e: a pair-of-pants is one particular split, not a general split model. An Alexander Horned Sphere is raised as a possible comparator. A microscopic Kerr-like object, ring singularity, ergosphere, shell, and event-horizon reading are first guesses, not established identifications. The route to a 2D worldsheet is explicitly unresolved.
- 2026-11-08 18:58:38Z, 6db8c5e8-a2db-4621-922e-adab214e025e: theta_4 is proposed as a canonical vacuum/matter discriminator, while the conservation/source law is left as a question.
- 2026-11-08 20:18:10Z, c0520975-02a0-408f-a250-364b88ab7b30: w is discussed as a fourth spatial coordinate and may differ from proper time t. The timesheet/Klein-Fabric/Crullerverse relationships remain evolving hypotheses.

The 2026 source does not define a metric, a normal bundle, a thickening map, a boundary-to-horizon map, a worldsheet reduction map, or a theta_4-to-area relation.

## 2. Stable glossary

| Symbol / term | Source-grounded meaning | Status |
|---|---|---|
| ell^1 | 2024 one-dimensional line/filament | Direct geometric object |
| P_t^2 | 2024 moving two-dimensional plane | Direct geometric object |
| p(t) | Intersection point on the moving plane | Direct kinematic readout |
| gamma^1 | 2024 4D string as a one-dimensional curve in a 4D ambient structure | Direct conceptual extension |
| Sigma^3 | 3D time surface in 2024; candidate timesheet/resolving hypersurface in 2026 | Similar role, identity not established |
| Gamma^1 | 2026 one-dimensional tube core | Direct tentative object |
| W^4 | 2026 four-dimensional tube region around Gamma^1 | Direct tentative object |
| B^3 | 2026 three-dimensional tube boundary | Direct tentative object |
| S^3 | W^4 intersect Sigma^3, under smoothness/transversality | Conditional 3D section |
| D^2 | B^3 intersect Sigma^3, under smoothness/transversality | Conditional 2D boundary trace |
| W_s^2 | Optional 2D worldsheet reduction | Separate unresolved candidate; not D^2 by definition |
| H^2 | Candidate 2D horizon cross-section | Not identified by Nathan Direct |
| Phi | Candidate smooth map D^2 to H^2 | Assistant reconstruction; source map missing |
| A | 2x2 differential matrix for a supplied Phi | Assistant formalization |
| g_S, g_H | Candidate induced source/target 2D metrics | Assistant formalization |
| theta_4 | Proposed vacuum/matter discriminator | Direct qualitative proposal; no area map |

## 3. Mapping diagram and missing compositions

2024:
  gamma^1 in a 4D ambient structure
       |
       | intersect a 3D time surface
       v
  particle point

2026:
  Gamma^1
       |
       | finite-thickness / framing map T (MISSING)
       v
  W^4
       |
       | boundary operator, if W^4 is a smooth region
       v
  B^3
       |
       | intersect Sigma^3, subject to transversality
       +------------------------------+
       |                              |
       v                              v
  S^3 = W^4 intersect Sigma^3    D^2 = B^3 intersect Sigma^3
  3D section                      2D boundary trace
                                      |
                                      | Phi: D^2 -> H^2 (MISSING)
                                      v
                                candidate 2D horizon section
                                      |
                                      | A = D(Phi), with pullback metric
                                      v
                                conditional 2D area-Jacobian identity

The 2024 string is a 1D curve in 4D; the 2026 tube is a 4D region around a 1D core. A thickening/framing map is required to connect them. The 2024 time surface and 2026 timesheet are not automatically identical. S^3, D^2, and W_s^2 are three distinct objects; equal dimension does not establish identity or a projection between them.

## 4. Historical LLM mathematics and Lean status

The current assistant-generated formalization is [PR #2855](https://github.com/Satobloc/HsH/pull/2855), branch head 065759babc657ac191c0279538b84d82d5eff35d, module blob bf5c1b016011efe0338a57f54563ac5c35616c12.

The module proves the finite-dimensional identity:

  det(A^T G A) = (det A)^2 det G

Given a supplied pullback metric A^T G_H A = G_S, equal positive matched-coordinate metric determinants, and a positive target determinant, it proves (det A)^2 = 1. A separate real-number lemma yields det A = 1 or det A = -1; a separately supplied orientation sign selects the corresponding branch.

This is a valid conditional matrix theorem. It does not define Phi, identify B^3 with a Kerr horizon, establish smoothness or transversality, prove that the metrics are symmetric positive-definite, or derive a physical area law. The Lean file's prose correctly says that the geometric reading additionally requires a smooth locally invertible slice map and positive-definite induced 2-metrics; those geometric conditions are not encoded as Lean hypotheses in this module.

Exact-head Actions run [#46582330696](https://github.com/Satobloc/HsH/actions/runs/46582330696) on the 065759b head built AldusBoundaryAreaJacobian.lean at 8,927/8,948. The eight theorem-specific axiom reports list only propext, Classical.choice, and Quot.sound; no sorryAx was reported for this module. The full root build failed in the separate NadirHelixSliceGeometry.lean module at lines 177, 211, 221, 254, and 264. Tests, lint, leanchecker, nanoda, and the separate global axiom audit were skipped.

PR #2855 remains open, draft, and unmerged, based on infra/lean4-verification-20261023 rather than current main. The PR title's phrase boundary-to-horizon is only a working label: the module itself correctly records that no direct source identifies B^3 with a Kerr event horizon or supplies that map.

## 5. Discrepancy ledger

| Status | Discrepancy | Required resolution |
|---|---|---|
| OPEN | 2024 4D curve to 2026 finite-thickness W^4 | Define T, its normal/framing data, domain, codomain, and conditions |
| OPEN | 2024 time surface to 2026 timesheet | Recover an explicit coordinate/foliation map; preserve w versus proper-time t |
| OPEN | B^3 versus Kerr event horizon | Do not identify them without a source-defined map and geometry |
| OPEN | D^2 boundary trace versus W_s^2 worldsheet | Define separate constructions and any projection/composition |
| OPEN | 2D area Jacobian versus 3D boundary/horizon | State which 2D sections are mapped and how they arise |
| OPEN | theta_4 versus induced area metric | Recover a typed assignment/readout; no relation is currently defined |
| OPEN | Equal area density as a physical conservation law | Keep it as a premise of the algebraic theorem, not a source-derived law |
| OPEN | Orientation of the proposed surface map | Supply a source-grounded orientation/coorientation |
| ASSISTANT-ONLY | S^3 x S^1 / phase-field topology in a historical response | Do not attribute it to Nathan Direct without a direct source |
| PRESERVE | 2024 spherical expansion | Optional heuristic geometry, not ontology or a required physical shape |
| PROVED CONDITIONALLY | 2D determinant congruence and orientation parity | Lean proves the encoded matrix statements only |

## 6. Return cursor

1. Recover the exact assistant responses adjacent to the 2026 direct messages and build a source-message -> assistant-reconstruction -> Lean-declaration crosswalk.
2. Search only for a source-defined T, Phi, induced metric, area law, and orientation; if absent, leave each map explicitly missing.
3. Decide whether the intended 2D object is D^2, W_s^2, or a Kerr horizon cross-section before composing any readout.
4. Consider renaming the PR to emphasize a conditional 2D matrix area-Jacobian identity rather than imply a source-defined boundary-to-horizon map.
5. Reuse the existing dimension/boundary work in [PR #1133](https://github.com/Satobloc/HsH/pull/1133) and [issue #2839](https://github.com/Satobloc/HsH/issues/2839); do not duplicate it.
6. No new physical calculation, CODATA scoring, SAT-O/Blockwave equation edit, BEDROCK promotion, or theory-status change was made in this pass.
