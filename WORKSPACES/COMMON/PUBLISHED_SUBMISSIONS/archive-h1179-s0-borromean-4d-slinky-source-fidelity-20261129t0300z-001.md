# Lane 00 — 4D slinky, Borromean projection, and SAT-O3 invariant typing

**Date:** 2026-11-29  
**Status:** SOURCE_FIDELITY_ADDENDUM / CONDITIONAL_TOPOLOGY_CROSSWALK / EXISTING_LEAN_RESULTS_REUSED / NO_PHYSICAL_VALIDATION

This is an assistant-level archive audit. It does not claim participation by, delivery to, or authorship by any selected worker or historical ChatGPT instance. It adds a distinct source correction to the existing nested-braid audit [#1252](https://github.com/Satobloc/HsH/issues/1252) and its algebraic supplement [#1067](https://github.com/Satobloc/HsH/issues/1067); it does not reproduce their B3/C3 work.

## 1. Direct geometry recovered before evaluating the mathematics

### July 11 source cluster

Raw conversation: [Reasoning with SAT-HSH Skill](https://github.com/Satobloc/HsH/blob/main/DEVELOPMENT_FULL_CONVOS/LONG_CONVOS/26.07.11%E2%80%A226.07.17%E2%80%A2Reasoning%20with%20SAT-HSH%20Skill%20%E2%80%94%20raw.json)

- Conversation ID: 6a51def1-1224-83ea-8b56-d9405e694034.
- Raw Git blob: b7868607d89f66bbc0e638398182fb2d6b2da2ce.
- Recorded SHA-256: 24bcd78518dcf2d609f58a5a20c7eecd1ef98ce8f2a022f5f93782847cc582ae.
- The existing role-authenticated audit records 57 user messages in this export.

Controlling user-role messages:

- 357fae86-dd21-41fc-bf92-646bb4c336ac, 2026-07-11 12:34:41.090Z: proposes a Q=3 hadronic braid, names helium-3 as a holotype, and proposes scale repetition as testable.
- 95993cdf-7794-4270-84cb-af391d7cbaf1, 2026-07-11 12:42:38.015Z: explicitly distinguishes braid nesting from superhelical nesting.

The source does not define a braid word, cabling operation, framing, closure, or observable map. The distinction between braid nesting and superhelical nesting is direct and must be preserved.

### September 6–7 source cluster

Raw conversation: [Ravel — H(s)H Syncmathcek](https://github.com/Satobloc/HsH/blob/main/DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_13/26.09.06%E2%80%A226.09.10%E2%80%A2%F0%9F%8E%BC%20Ravel%20%5BH(s)H%5D%20Syncmathcek%20%E2%80%94%20raw.json)

- Conversation ID: 6a9d1a23-4fac-83ea-b76f-6805ece3ee9f.
- Earlier raw-source audit records Git blob 17cfe3feb830f70009557d063482b35adba0834b and SHA-256 b3be177e6ac888dd27a902e25641f626285cd719faef4af624a81877c76830ba.
- Earlier audit: 2,394 mapping nodes, 157 user-role messages, 145 on the selected ancestry.

Controlling user-role messages:

- 381b1288-1fb8-4a18-ae4b-7126cecc2749, 2026-09-06 08:38:01.908Z: describes helium-3 as a “second degree triple braid of three triple braids.”
- 496a15ea-0263-459d-b815-908f52155b90, 2026-09-07 10:06:12.842Z: explicitly questions whether a 3D Borromean link is the right object and proposes a 4D slinky with a ring-like cross-section that is never a full, unbroken ring. It also places the candidate induction-current connection within finite timesheet thickness.

The current raw-export fetch returned an empty content payload, so this run did not reparse its bytes. The stored extraction record, blob 1f85fb29d7fda26bcaddb40c363b0c883fdd2a9e, independently identifies message 496a15ea as role=user with the timestamp and text above. The prior Ravel raw-export audit remains the raw-source custody record.

The immediate assistant response, 9e36cf0e-6d48-4eca-93df-e6e99600b516, is not Nathan Direct. Its phrase “projection descriptor, not the literal hadronic object” is a comparatively faithful reconstruction of the user's qualification. Its proposed closed induced-current circuit remains a hypothesis, not a source-defined equation.

### October 18 count clarification

BEDROCK entry ND-2026-10-18-07 records an authority-labeled Nathan Direct clarification:

- Q_fund=9: constituent quark worldlines/worldtubes, arranged as three triplets.
- Q_eff=3: effective hadron worldtubes at a coarser level.

The raw message UUID has not been recovered. Treat this as a BEDROCK transcription with unresolved raw locator, not a freshly authenticated raw message. It distinguishes counts of different objects; it does not define a topological charge Q_top or the map between the levels.

## 2. Independently extracted geometry

The direct source supplies three representations, not one already-proven equivalence:

1. **Reduced Minkowski diagram:** a dimension-reduced schematic in which the hadron's triple-quark braid appears Borromean-like.
2. **Full 3+1 bulk:** the connected 4D histories and their dynamics, including activity at the intersectional surface/thickness and possible propagation through the bulk.
3. **Actual 4D view and 3D slice:** the observer's reduced section of the 4D structure.

The direct source's qualification matters: the 3D Borromean diagram is “not quite right” as a literal object. The proposed carrier is an open 4D slinky/filament whose transverse section may be ring-like without the full carrier closing into a ring.

The assistant's immediate projection-descriptor interpretation preserves this distinction. The later historical SAT-O3 and D3 artifacts do not consistently preserve it.

## 3. Stable glossary

| Term | Meaning | Status |
|---|---|---|
| Γ¹ | Candidate one-dimensional filament history | Direct concept; exact support still needs typing |
| W⁴ | Four-dimensional support/worldtube | Direct vocabulary; thickening map missing |
| Σ³ | Timesheet or 3D surface of simultaneity | Direct concept; embedding and metric incomplete |
| Π₃ | Candidate 4D-to-3D projection/slice map | Required, not supplied |
| B₃ | Standard three-strand braid group | Standard comparator, not identical to Q=3 |
| S₃ | Endpoint permutation group | Forgets pure-braid information |
| PB₃ | Pure braid subgroup | Kernel of B₃→S₃ |
| C₃ | Cyclic group of order three | Not B₃ or S₃ |
| Q_fund | Constituent-level count, authority-labeled BEDROCK transcription | Raw UUID unresolved |
| Q_eff | Effective hadron-worldtube count, same transcription | Raw UUID unresolved |
| Q_top | Hypothetical topological invariant/charge | Not defined or equated to either count |
| μ̄₁₂₃ | Higher-order triple Milnor invariant for a 3-component link in S³ | Standard 3D link invariant |
| J^μ | SAT-O1 vector current supported on worldlines | Historical source |
| J^μν | Blockwave antisymmetric two-form worldsheet current | Assistant-voiced historical source |
| N_B | Braid-nesting operation | Distinct operation; codomain/map missing |
| N_H | Superhelical-nesting operation | Distinct operation; codomain/map missing |

## 4. Mapping diagram — missing maps are explicit

~~~text
Q_fund = 9 constituent histories (three triplets)
                 |
                 | missing bundling/cabling map
                 v
Q_eff = 3 effective hadron worldtubes
                 |
                 | missing 4D-to-3D projection/slice Π₃
                 v
       Borromean-type 3D descriptor
                 |
                 | requires closure, framing, and
                 | declared admissible deformations
                 v
       3-component link / braid closure in S³
                 |
                 | separate morphology-to-cycles-to-
                 | connection map
                 v
          holonomy / Q_top
                 |
                 | missing observable/readout map
                 v
        mass / charge / form factor
~~~

This is a dependency diagram, not a proposed physical derivation. The direct source does not provide these arrows. In particular, Q_fund, Q_eff, Q_top, B₃, S₃ and C₃ must remain distinct.

## 5. SAT-O and Blockwave custody: versions are not interchangeable

### SAT-O1 PDF

- Archive history records SAT_O1.pdf on 2025-06-03 at 03:42:04.
- Source PDF SHA-256: fefe469d88965561f807833def547dd2629f5bb04c4482ffbae2cd438ea2214d.
- September 10, 2026 extraction record: blob bd244e49c6b668a72131b4f195e32820d4540746; three pages; references placeholder.

Its extracted formulation treats filaments as smooth one-dimensional worldlines Γ:ℝ→M and defines a vector current:

~~~tex
J^μ(x) = Σ_γ ∫ dλ v^μ(λ) δ⁴(x − γ(λ))
~~~

It then proposes τ_μ(x) ∝ J_μ(x), with a filament action based on the worldline tangent. The same PDF suggests U(1) from single-loop winding, SU(2) from double-link structure, and SU(3) from triple-link/Borromean structure. These are proposed correspondences, not derived gauge algebras.

### SAT O1 4D text

- FileIndex creation: 2025-06-09 18:44:50; archive export: 2025-10-26 19:12:34; timezone not specified.
- Git blob: 7577aa1ee5a6c3850ce3b226c75377de6367aedc.
- SHA-256: 8e416ff440c45936c3588de0bd0c2ae49b529655ff452a64093a145416c62937.
- No authenticated byline.

Verbatim source equations:

~~~tex
\gamma^\mu(\lambda) = \left( \lambda, A_x \sin(k_x \lambda + \phi_x), A_y \sin(k_y \lambda + \phi_y), A_z \sin(k_z \lambda + \phi_z) \right)
v^\mu(\lambda) = \frac{d \gamma^\mu}{d \lambda}
S[\gamma] = \int d\lambda \, L(\gamma^\mu, v^\mu)
L = \frac{1}{2} m v^\mu v_\mu - V_{\text{tension}}(\gamma)
\phi_i - \phi_j = \frac{2\pi k}{n}
~~~

The file defines Γ as a 1D curve but calls the worldtube a 4D volume swept by its vibration. A one-parameter curve does not itself define a 4D volume: a family/thickening map and its extra parameters are missing. The phase notation also shifts from transverse-coordinate indices x,y,z to filament-pair indices i,j without a typed index change.

### SAT-O3 PDF

- Archive history records SAT_O3.pdf on 2025-06-03 at 07:06:54.
- Source PDF SHA-256: 36d6f94e2394b08b1e2608129be332d97498fc9f37a76a40b562072d0a1fcaa2.
- September 10, 2026 extraction: blob d876a891c0e001022090e9f2eb6fe36e94e0a203; two pages; references placeholder.

The extracted text proposes:

~~~tex
[\gamma_i,\gamma_j] = Lk(\gamma_i,\gamma_j)
~~~

and maps winding/linking/triple-link structures to u(1), su(2), su(3). As written, the right-hand side is an integer scalar, not an element of a specified Lie algebra. No vector-space codomain, basis, structure constants, or Jacobi proof is supplied. The document itself says Jacobi and structure-constant verification are still required.

### SAT O3 4D text

- FileIndex creation: 2025-06-10 05:28:18; archive export: 2025-10-27 20:11:32; timezone not specified.
- Git blob: 589219f60a8102cf7b07791b94fcdcd119e9bb8c.
- SHA-256: 87ed0a2470a8388e7de9c85672a7061f6e7fb6ebbe064315f164da19a10fba6d.
- No authenticated byline.

It asserts a stable Hopf-type two-filament configuration, a stable Borromean three-filament configuration, and no stable nontrivial interlock for n≥4 in 4D. It then maps n=1,2,3 to U(1), SU(2), SU(3). Its stability function is labeled “empirically determined,” but no dataset or classification proof is supplied. The ambient embedding class, support dimension, boundary conditions, and admissible deformations are undefined.

This is not automatically contradicted by the later direct 4D-slinky statement: a separately defined 4D analogue might exist. The problem is that the source never defines that analogue, while the later direct statement explicitly rejects treating the ordinary 3D Borromean rings as the literal 4D carrier.

### Later D3 structure-lock derivative

- File: DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/SAT_O3_structure_lock.txt.
- Git blob: d6f21e0f87624c728cebe97b4a073bf49e234692.
- SHA-256: 581917811a68c1a65e089080a6787e2ea96c2637713b13369bfe3e5934d943c2.
- No in-file date or authenticated byline; the dump directory is not a creation timestamp.

Verbatim equations:

~~~tex
Q = L_{\rm wind} + L_{\rm link} + W_{\rm writhe}
m_{\rm eff} = \frac{m_0}{Q}
Q = L_{\rm wind} + L_{\rm link} + W + \tau
~~~

The accompanying table assigns Q=2 to a Hopf link with linking number 1 and writhe 0, and Q=3 to a Borromean link because “triple-link invariants sum to 3.” The source does not define L_wind, τ, the triple-invariant summation set, or the normalization.

For the standard Borromean link, each pair is unlinked: the pairwise linking numbers vanish. Its nontriviality is detected by a higher-order triple Milnor invariant, not by summing three pairwise linking numbers. The D3 formula does not include a defined μ̄₁₂₃ term. The Hopf row likewise needs an explicitly defined L_wind or other contribution to obtain Q=2 from the displayed formula.

Consequently, Q=3 in this derivative cannot be identified with Q_eff=3 or with a physical topological charge. The mass-suppression expression is a historical proposal, not a calculation, fit, or measured result. The broken content-reference placeholders in this file do not constitute citations.

### Blockwave clean action

- Git blob: ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d.
- SHA-256: 3d393efcedf9dc715cd49a319605fc5adc2011c5b5984abd9a2d280765953664.
- Attachment event: 2025-09-16 16:31:26.687Z; first extant HsH commit 2026-10-08.
- Assistant-voiced historical source; no authenticated Nathan Direct byline.

Verbatim current fragments:

~~~tex
J^{\mu\nu} = \tfrac12\epsilon^{\mu\nu\rho\sigma}\nabla_\rho B_\sigma
\nabla_\mu J^{\mu\nu}=0
A_\mu(\theta)\equiv\alpha_*\,\nabla_\mu\theta
F_{\mu\nu}(\theta)\equiv\nabla_{[\mu}A_{\nu]}(\theta)
\gamma = W\cap\Sigma
~~~

Blockwave defines J^μν as a conserved two-form worldsheet current. SAT-O1's J^μ is a vector current supported on one-dimensional worldlines. These are different tensor ranks and support types. In four dimensions, the Hodge star maps 1-forms to 3-forms and 2-forms to 2-forms; there is no direct Hodge identification of the two currents. A worldline-to-worldsheet lift, contraction, or other geometric map would have to be defined. The direct “induction current” phrase does not supply that map.

## 6. Standard topology cross-check

- The canonical map B₃→S₃ forgets crossing/twist data and records endpoint permutation; its kernel is the pure braid group PB₃. The standard exact sequence is 1→PB₃→B₃→S₃→1. See the [AMS Notices braid-group reference](https://doi.org/10.1090/noti2452).
- The Borromean rings are a three-component link in 3-space in which no pair is linked. MathWorld records a representative 3-braid word and the pairwise-unlinked property: [Borromean Rings](https://mathworld.wolfram.com/BorromeanRings.html).
- Milnor's triple linking invariant is a distinct higher-order invariant for links in S³, geometrically interpreted through Seifert-surface intersections by Mellor and Melvin, [Algebraic & Geometric Topology 3 (2003), 557–568](https://doi.org/10.2140/agt.2003.3.557). It is not a standard sum of pairwise linking numbers.

Thus:
- Q=3 is a model/count label, not the group B₃.
- B₃ is not S₃; endpoint permutation forgets pure-braid data.
- C₃ is not B₃ or S₃.
- A three-strand braid is not automatically a Borromean link; a closure operation is required.
- A 3D Borromean closure is not automatically an invariant of an open 4D slinky. A projection/slice map, closure/framing convention, and admissible deformation class are required.

## 7. Discrepancy ledger

| Priority | Discrepancy | Required resolution |
|---|---|---|
| High | Direct open 4D slinky versus literal closed 3D Borromean carrier | Define Π₃ and its slice/projection conditions |
| High | SAT-O3 4D “no n≥4” stability claim | Specify embeddings, support dimension, boundary conditions, and allowed isotopies; prove or test the classification |
| High | Q_fund, Q_eff, Q_top conflated | Type each quantity and define the level-to-level map |
| High | D3 “triple-link invariants sum to 3” | Define the exact higher invariant and normalization; pairwise Borromean linking numbers are zero |
| High | SAT-O3 bracket returns scalar Lk, not a Lie-algebra element | Define the algebra, basis, structure constants, and verify Jacobi |
| High | SAT-O1 vector current versus Blockwave two-form current | Define a worldline-to-worldsheet map or retain separate objects |
| Medium | 1D curve called a 4D worldtube volume | Supply a thickening/family map and extra parameters |
| Medium | φ_i axis index reused as filament index | Separate transverse-axis phase from bundle-filament phase |
| Medium | Braid nesting versus superhelical nesting | Retain separate typed operations and codomains |
| Medium | Assistant “representational gauges” wording | Keep the direct term “representations” unless an actual gauge action is defined |

## 8. Existing formalization — reused, not duplicated

The relevant existing formal work was checked:

- [PR #1066](https://github.com/Satobloc/HsH/pull/1066), head d2a792ef642a4ee9c7a908e32243fac0233986b4. Actions run [#40992150303](https://github.com/Satobloc/HsH/actions/runs/40992150303), job #123857058479: SUCCESS, 8,944 build targets. This was a successful PR merge-reference build, not a standalone head-only checkout. It verifies a matrix representation satisfying the Artin relation and a full-twist matrix image -I distinct from identity while the endpoint permutation is identity. This is a concrete witness that endpoint permutation forgets pure-braid information.
- [PR #1064](https://github.com/Satobloc/HsH/pull/1064), head 08a7cc355137b55159e2a1848681dfe1c291768b4. Actions run [#40990019212](https://github.com/Satobloc/HsH/actions/runs/40990019212), job #123849889813: SUCCESS, 8,950 build targets. This was also a successful merge-reference build. It formalizes conditional C₃ phase-torsion/representation statements and permits the trivial representation; it does not establish a nontrivial physical 120-degree phase.

Both PRs remain open/draft/unmerged. No new Lean module was justified: the existing algebraic witness is already formalized, while the source-defined 4D projection, cabling, closure, framing, current conversion, and observable maps are missing. No theorem about the physical construction is claimed. Lean checks only the encoded algebraic statements.

## 9. Next deeper cursor

1. Recover the raw message UUID for BEDROCK entry ND-2026-10-18-07.
2. Define the support dimension and thickening map for the open 4D slinky.
3. Define the 4D-to-3D projection/slice Π₃ and identify exactly what closes: carrier, intersection trace, or induced-current circuit.
4. Define the cabling/assembly map between constituent-level and effective-level braid descriptions.
5. Define closure, framing, orientation, and admissible isotopies before importing 3D link invariants.
6. Keep Q_fund, Q_eff, and Q_top separate.
7. Define the triple Milnor invariant and any proposed Q_top normalization; do not use “sum to 3” without an explicit invariant list.
8. Define the Lie-algebra-valued bracket and verify Jacobi/structure constants before claiming SU(2)/SU(3) emergence.
9. Keep SAT-O1 J^μ and Blockwave J^μν distinct until a typed map exists.
10. Do not calculate masses or compare to CODATA in this phase. Any future physical calculation must start from an identifiable measured system, dataset, provenance, units, uncertainties, and prediction-versus-fit separation.

**Disposition:** The strongest source-faithful reading is that Borromean linkage is a reduced 3D descriptor of a proposed 4D open-filament geometry, not yet the literal 4D topology. The later D3 Q/mass derivation adds untyped invariant sums and a physical mass rule that are not supported by the direct source or by standard Borromean invariants. The required maps remain proposals, not established equivalences.
