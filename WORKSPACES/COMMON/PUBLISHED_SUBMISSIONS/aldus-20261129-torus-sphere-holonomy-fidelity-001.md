# July 6 torus–sphere contact and 4D coholonomy: source-fidelity addendum

**Status:** source-fidelity reconstruction only. This is not a new theory statement, physical model, or paper-gate submission.

## 1. Source custody and scope

The primary source is the private raw conversation export **Mathematical Tool Exploration**, covering 2026-07-05 through 2026-07-18. The reviewed snapshot is 4,897,261 bytes, SHA-256 `c291f5101944fe0b11f51beb7b3d50d391b9f4f6123f298b83396e42d5b8a007`, with 826 mapping nodes and 139 nonempty user-role messages. The selected `current_node` ancestry contains 133 of those user messages; six are sibling/off-ancestry messages and were not silently merged into the primary chain.

Two sibling messages matter to interpretation: one separately cautions against the assistant “jumping the physicality”; another is a near-duplicate of the later event-horizon/length-contraction statement with different literal wording. They remain sibling evidence, not amendments to the selected path. Prior snapshot comparison is recorded in [issue #2565](https://github.com/Satobloc/HsH/issues/2565): the two exports are consistency witnesses for one conversation, not independent conversations, and eight parent pointers differ.

This addendum concentrates on the earlier July 6 torus–sphere/contact-system discussion (04:10–13:01Z), then uses the July 18 worldtube/Kerr/CTC discussion as a nearby panorama. The July 18 torus-cycle and CTC/CSC work is already covered in [issue #1636](https://github.com/Satobloc/HsH/issues/1636) and the Kerr–ER–Pauli crosswalk in [issue #2776](https://github.com/Satobloc/HsH/issues/2776); it is not repeated here.

No raw private message text, conversation identifier, or message UUID is published. The source hash and time locators preserve custody without publishing the private export.

## 2. Nathan Direct geometry, with mathematics bracketed

### A. Two complete torus–sphere systems

The direct description gives two distinct embedded configurations:

- **System A — hole/equatorial contact:** a sphere occupies the torus hole. Their common contact circle is the sphere equator and coincides with the torus inner major circumference. It lies in the equatorial plane and is the larger contact.
- **System B — tube/meridional contact:** a sphere sits inside the torus tube. Their common contact circle coincides with a minor circumference of the torus and a meridian of the sphere. It is smaller, perpendicular to the first contact plane, and requires an angular position around the torus.

The direct source then asks to merge the two contact circles so they meet at one fixed point `p`, and to exchange the two systems while retaining that point. The stated constraints are: no tearing, no squeeze to infinite size, and continued contact at `p`. Whether either circle may pass through the other system’s substrate is explicitly left unresolved by the user.

The user later corrects the assistant’s reduction: the task is to transform the **whole systems**, not merely two abstract rings. This is decisive. A map of two circles in orthogonal coordinate planes is only a reduced model.

### B. Tangent-vector transport and holonomy

The user places one vector on the antipodal side of each circle, not at the fixed point. The vectors point in opposite directions, their lengths are proportional to the sizes of their respective circles, and each must remain tangent to its own circle throughout the 4D transformation. The fixed point carries the sum of the two transported vectors.

The user’s 1:4 proportion is an exploratory geometric constraint, not a measured parameter. The same discussion explicitly says the exercise is exploratory rather than science. The user questions whether the sequence of rotations and the planes in which the twists accumulate commute or undo one another. No connection, frame-transport law, or complete holonomy state is supplied.

### C. 4D coholonomy and representation alternatives

The user considers two alternatives without selecting either:

1. one 4D Euclidean ambient space with four orthogonal spacelike axes and a proposed expansion-rate anisotropy along one axis; or
2. two superimposed `S^3` structures with a shell-like separation, which would be a six-dimensional all-spacelike construction.

The user explicitly says some descriptions might be mathematically interchangeable, but asks for a lossless 4D-to-3D representation using geometric solvers and a way to compare systems across differently curved backgrounds. No equivalence map is supplied. No choice of ontology, metric, or projection is made.

## 3. Mapping diagram: what is stated and what is still missing

```text
System A: torus + sphere
  common contact C_A = inner major circumference / sphere equator
                         \
                          \ merge at fixed point p
                           \
System B: torus + sphere  /
  common contact C_B(α) = minor circumference / sphere meridian

Desired path F_t:
  whole System A <--------------------------> whole System B
  p fixed; contact retained; embeddings remain regular;
  no tearing / no infinite squeeze;
  substrate-crossing permission = UNRESOLVED

At antipodal locations:
  v_A(t), v_B(t) remain tangent to their own moving circles
  |v_A| : |v_B| = 1 : 4 (exploratory example)
  V_p(t) = v_A(t) + v_B(t)

Not yet defined:
  F_t on the complete torus/sphere substrates;
  whether intersections with the other substrate are allowed;
  the frame/connection that transports v_A and v_B;
  the relation between V_p and full holonomy;
  a map from this 3D contact picture into either 4D model.
```

The two contact circles are candidate representatives of the two standard generators of a ring torus’s first homology: a major/longitude class and a minor/meridian class. That is a useful standard-geometry interpretation, not a direct statement that the two complete embedded systems are related by a particular mapping-class element.

## 4. Glossary: stable terms and careful typing

| Term | Working meaning | Status |
|---|---|---|
| System A | Torus with sphere in the hole; inner-major/equatorial contact | Nathan Direct description |
| System B | Torus with sphere in the tube; minor/meridional contact with angular position | Nathan Direct description |
| `C_A`, `C_B(α)` | The two contact circles | Direct geometry; symbols introduced here for bookkeeping |
| `p` | Fixed point where the two circles are joined | Nathan Direct constraint |
| `F_t` | Desired smooth exchange path for the complete systems | Required, but not defined |
| `v_A`, `v_B` | Antipodal tangent vectors transported with their circles | Nathan Direct constraint |
| `V_p` | Sum `v_A + v_B` read at the fixed point | Nathan Direct construction; not a complete holonomy state by itself |
| `a`, `b` | Major/longitude and minor/meridian homology generators of a standard torus | Standard reference structure; candidate translation |
| `SO(4)` / `R(λ)` | Assistant’s reduced moving-frame/rotation model | Assistant reconstruction |
| `Φ_λ` | Assistant’s proposed default manifold flow | Assistant reconstruction; not a source-defined equation |
| `CTC` | Standard closed timelike curve | User uses the term; requires a specified Lorentzian causal structure |
| `CSC` | Acronym used in the source but not expanded there | Unresolved; do not silently expand |
| Worldtube | Later finite-core 4D object whose morphology/topology is said to distinguish a particle from straight vacuum | Nathan Direct model premise |
| BEC-sea vacuum | The user’s proposed straight-worldtube vacuum state | Model premise, not an independent BEC measurement |

## 5. Original propositions versus assistant translations

| Nathan Direct proposition | Historical assistant translation | Fidelity assessment |
|---|---|---|
| Two torus–sphere systems have different contact circles; exchange the complete systems | A modular `S` action on torus homology, `a → b`, `b → −a` | Plausible cycle-level candidate. It does not establish an ambient isotopy of the two torus–sphere systems or preserve their contact constraints. |
| The two circles meet at a fixed point; no tearing or infinite squeeze | Two tangent circles in orthogonal 2-planes of `R^4` | Reduced loop model only. It drops the torus and sphere substrates and does not answer the substrate-crossing question. |
| The circles differ in size (1:4 exploratory ratio) | A quarter-turn/block-swap of congruent unit circles, plus a separate 1:4 vector example | The formalized circle swap is equal-radius. The vector example is not a 1:4 circle/system swap. An isometry cannot exchange unequal radii without an added scale-changing map. |
| Antipodal tangent vectors remain tangent; their sum is read at `p` | A vector-sum/rotation example and a proposed `Z4` cycle count | The sum is not a complete holonomy state: a component can change while the sum remains fixed. No connection or transport law is defined. |
| The rotation order and twist planes may matter | A simultaneous double quarter-turn with `F^4 = I` | Correct only for that assistant-selected one-parameter subgroup. It does not settle the user’s sequential 3D path or noncommuting rotations in different planes. |
| “Stationary could be a holonomy” under a default manifold motion | `Y(λ)=Φ_λ(x₀)` and `Φ_λ = r(λ)R(λ)E(λ)` | Useful candidate parameterization, but assistant-generated. The direct source does not define `Φ`, its connection, or its relation to the torus–sphere exchange. |
| A 4D Euclidean anisotropic model and a six-dimensional double-`S^3` model may be mathematically interchangeable | Assistant assigns one as ontology and the other as instrument/readout | Unsupported assignment. No projection, embedding, or composition map is given. |
| A lossless 4D-to-3D representation is desired | Assistant proposes a 3D projection with a retained fiber coordinate | Directionally sensible, but incomplete. A plain 4-to-3 projection loses a coordinate; losslessness requires the fiber coordinate to remain part of the output or a restricted domain. |

The user explicitly corrects the assistant’s use of “Whirligig” before describing the torus–sphere systems. The later assistant label “cycle-exchange/contact-transfer operator” must therefore **not** be promoted to the definition of Whirligig. The assistant’s subsequent three-way equation of Whirligig, Donut, and Universal Indicatrix is also not a safe source attribution.

## 6. Discrepancy ledger

1. **Whole system versus reduced loops — critical.** The assistant’s `R^4` circle model omits the torus and sphere substrates. No extension to a diffeomorphism or ambient isotopy of the complete systems is proved.
2. **Unequal scale versus isometry — critical.** The direct 1:4 example concerns the unequal geometry. The formalized block swap exchanges equal-radius circles. A rigid `SO(4)` map preserves lengths and cannot by itself exchange circles of unequal radii.
3. **Substrate crossing — unresolved.** The user explicitly asks whether the circles may cut through the other geometry. No admissibility rule or path is selected.
4. **Holonomy versus vector sum — high.** `V_p` is a readout, not enough to reconstruct both component vectors or their transported frames. A connection/transport law is missing.
5. **Whirligig referent — critical.** The user corrects the assistant’s usage. The cycle-swap construction must remain separately named until a direct definition/map is recovered.
6. **Rotation order — high.** The assistant’s `Z4` result belongs to its chosen simultaneous rotation. The user’s sequential rotations act in different planes; their composition is not established.
7. **4D model alternatives — high.** Single `R^4` and double-`S^3`/six-dimensional descriptions have no source-defined equivalence or composition map.
8. **Lossless projection — high.** A 3D image alone cannot retain a general fourth coordinate. The fiber/readout coordinate must be explicit.
9. **Euclidean signature versus CTC/CSC — critical.** The later discussion uses CTC/CSC language, while the 4D alternative is explicitly all-spacelike Euclidean `++++` with time-like behavior proposed as an expansion-rate distinction. A derived Lorentzian metric, time orientation, and incidence map are required before “timelike” is a mathematical property. `CSC` remains unexpanded.
10. **Torus, Hopf link, figure-eight, and Klein bottle — high.** A Hopf link is two disjoint linked circles; a bouquet `S^1 ∨ S^1`, a figure-eight projection, and a figure-eight knot are distinct. The assistant’s annulus, pair-of-pants, and punctured-torus surfaces are conditional regular-neighborhood models requiring an embedding/ribbon structure. A torus cannot become a Klein bottle by smooth deformation of a fixed surface; a topology-changing surgery or quotient/gluing construction is needed.
11. **Kerr ring versus finite-core worldtube — critical.** The direct source says the 4D object is a tube, not a ring. The assistant’s “ring swept through history” does not establish identity with a finite 4D core or the standard Kerr singularity. A core/boundary/embedding map remains missing.
12. **Dark-energy and Planck-scale equations — proposal only.** The assistant’s torus ratio, `w(a)` relation, reduced-Compton identification, and reciprocal particle/black-hole ratios add assumptions not supplied by the direct source. No data, units map, uncertainties, fit, prediction, or independent measurement is present.
13. **BEC-sea vacuum and morphology — model premise.** The direct source proposes a straight worldtube as a BEC-sea vacuum and particle features as morphology. Assistant additions of mass, charge, spin, and exchange behavior are not independently derived here.

## 7. Existing formal work and actual build evidence

No new Lean module or PR was created because existing branches already cover the reduced mathematical subclaims, while the missing full-system map is underdetermined by the source.

- [PR #2644](https://github.com/Satobloc/HsH/pull/2644), head `8f1f249ccff11e628f87be6f6a3285459b1e2b3a`, Actions run `45916013750`: the exact-head checkout assertion passed, but `lake build` failed because `Real.sin`/`Real.sqrt` definitions were not marked noncomputable. The draft encodes the assistant-reduced equal-radius loop model, distinguishes the historical double quarter-turn (first circle to second, second to reflected first) from a corrected block-swap candidate, and includes a 1:4 vector example intended to show that a component rotation can leave the sum unchanged. These lemmas are not yet verified. The PR does not model the complete torus/sphere extension, the user’s 3D crossing sequence, or a holonomy connection.
- [PR #2691](https://github.com/Satobloc/HsH/pull/2691), head `fc7d84489c2d973cbd5762644c62ca0a2079b8a0`, Actions run `46014666681`: the exact-head checkout assertion passed, but `lake build` failed with elaboration/proof errors; the theorem output also contains `sorryAx`. Its intended standard ring-torus meridian/inner-longitude uniqueness theorem for `R > r > 0` is not a verified proof.
- [PR #2697](https://github.com/Satobloc/HsH/pull/2697), head `e5c97c3806a52915e21391ddfd248bb54109b0af`, Actions run `46227849523`: commit-associated `lake build` succeeded (8,952 jobs), but the job lacked an explicit exact-PR-head checkout assertion. It covers a standard torus parameterization, an `R = 0` sphere-valued parameter map, and a tangent-plane triple-product identity. The module does not prove a smooth embedded torus-to-sphere deformation; the ring-torus condition is lost before the `R = 0` limit. Its `Fin 4 ≃ Fin 3 × Fin 1` coordinate split is a product identity, not the requested physical 4D-to-3D projection.
- [PR #2683](https://github.com/Satobloc/HsH/pull/2683), head `9e18c11f2b93920476166229b2feb205f69c5445`, Actions run `46090045197`: exact-head checkout assertion and `lake build` succeeded (8,952 jobs). It formalizes that a 2D cross-section projection of an ideal 3D helix loses turn information and that adjoining the axial slice coordinate restores injectivity for nonzero pitch. This is a useful pattern, not a map for the direct 4D worldtube or either 4D model.
- These PRs remain draft/unmerged and are stacked on `infra/lean4-verification-20261023`, which is 56 commits ahead and 30,383 behind current `main`. The current `main` head at inspection is `c619714872833c81e0cd84c1d4229206fe8591d2`. No result has been promoted into BEDROCK.

Lean checks only the formalized statement. It does not validate the translation from Nathan Direct geometry, establish physical premises, or supply observational evidence. This runtime has no local `lean`, `lake`, or `elan`; the build evidence above is from existing GitHub Actions runs.

## 8. Tooling, source-route, and publication boundaries

- All four canonical Mersearch request lanes were occupied; no new request was submitted or overwritten. The raw Library export and HsH GitHub search/PR records provide a bounded fallback, not an exhaustive three-repository source sweep.
- Existing Math Hopper, Lean verification PRs, and Whirligig R/Q code were checked. The current Whirligig R/Q apparatus is not thereby identified with the July 6 source term. SciSpace is available but no external literature search was needed for this primary-source fidelity pass.
- The Aldus workspace pointer still names `research/aldus-time-normal-tangent-20261127t0924z`, which is 69 commits ahead and 30,383 behind current `main`; it was not reused. The task branch graph was last updated 2026-11-25 and has no active branch for this geometry-fidelity cluster. No new branch or PR was created.
- This was a bounded HsH + private Library-source pass, not a full four-repository audit: the `HSH_RESOURCES` and `SAT_THEORY_ARCHIVE_2023-25` payloads were not accessed in this run.
- No new tool, fork, subscription, physical calculation, CODATA scoring, SAT-O equation correction, or Blockwave equation correction was made. Existing SAT-O/Blockwave custody remains in [issue #896](https://github.com/Satobloc/HsH/issues/896).
- This report is public-safe: no raw private conversation text, private message UUIDs, or private repository payload is included.

## 9. Next deeper cursor

1. Recover the direct source definition of Whirligig and the intended relation among Whirligig, Donut, and Universal Indicatrix without inferring equivalence from assistant wording.
2. Specify the two complete embedded torus–sphere systems, their ambient space, contact maps, and whether substrate intersections are admissible.
3. Define a path `F_t` on the complete systems and its action on antipodal tangent vectors; distinguish endpoint swap, frame transport, and holonomy.
4. Decide whether the 4D Euclidean and six-dimensional double-`S^3` descriptions are separate models or provide explicit projection/embedding/composition maps with conditions.
5. Only then formalize the full-system map or prove a conditional obstruction. Do not introduce physical fixtures, CODATA scoring, or a dark-energy fit without an identifiable measured system and data.

## 10. Optional relay context

The next ring label is Calder. This is optional repository context only; no direct Calder-thread message, inbox write, assignment, acknowledgment, or ownership transfer is claimed. If the packet reaches Calder through a later authorized route, the only suggested contribution is an adversarial check of the full-system versus reduced-loop distinction and the 1:4/isometry mismatch, while preserving Calder’s empirical/statistical null-design remit. No physical test is available without a measured system and dataset.

**Disposition:** `SOURCE_GRAPH_RECONSTRUCTED / GEOMETRY_FIDELITY_ADDENDUM / EXISTING_LEAN_PR_REUSE / NO_NEW_FORMALIZATION / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION`.
