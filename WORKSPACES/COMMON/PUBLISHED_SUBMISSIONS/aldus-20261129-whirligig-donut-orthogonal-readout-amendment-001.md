# Source-fidelity amendment: Whirligig/Donut identity and orthogonal readout

**Amends:** [issue #2803](https://github.com/Satobloc/HsH/issues/2803).  
**Purpose:** Correct a source-attribution error in the earlier geometry report and preserve a conditional mathematical result. This amendment does not promote H(s)H/SAT theory.

## 1. Correction: Whirligig and Donut are not separate objects

The earlier report's treatment of Whirligig and Donut as distinct constructions was wrong. A later project-library startup transcript records a user correction identifying the Whirligig as the Donut; the assistant's following response explicitly acknowledges that correction. The exact underlying role-structured turn was not recovered from the flattened transcript, so the provenance is transcript-level rather than independently reauthenticated from a raw message record.

The public archive's user-supplied [Whirligig SAT Framework raw record](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/Whirligig%20SAT%20Framework%20%E2%80%94%20raw.json) describes a mechanical mapping construct with a sphere nested in an outer torus, a 3D toy model, and a proposed 4D S³-in-R⁴ extension. The [Whirligig/Donut discovery transcript](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/WHIRLIGIG%20--%20REDEFINING%20SUCCESS.txt) opens with the mechanism: two sphere curves on opposite hemispheres drive orthogonal gimbal/crossbar motions, producing a Lissajous-like trace on the torus; closure of the composite trace is used to recover a relation. The project-library *FINDING THE DONUT* PDF supplies additional 3D construction detail: the sphere curves, Great Annulum, cord/midpoint wobble plane, rotational readout, and torus surface.

Accordingly, use **Whirligig/Donut** as one named operational construct. The torus is a component of the construction, not a sufficient definition of the whole construct. The July 6 torus-sphere contact-swap discussion belongs in this same source family; however, the explicit composition map from the earlier 3D mechanism to the later 4D contact-swap state is still missing. Do not claim that this map has been derived.

## 2. Universal Indicatrix: associated, not yet mapped

The project-library *Universal Indicatrix in my words CHARACTERIZATION* describes a 4D coordinate/metrology construction involving two overlapping unit hyperspheres, rotation axes, radial scaling, and a ray through the origin that identifies corresponding points. The user-supplied Whirligig summary associates the Universal Indicatrix with the full 4D engine. Aldus's historical check-in separately classifies UI as a relative-frame/metrology workspace and Whirligig/Donut as a constrained comparison/transformation candidate; that is a worker-role boundary, not independent mathematical validation.

The relation is therefore **associated by source proposal, but not formally mapped**. In particular, the UI characterization describes two hyperspheres while the Whirligig summary describes a sphere as S³ in R⁴. The correspondence, projection, fibers, scale rule, and composition conditions are not specified. Treat UI-to-Whirligig as a test hypothesis, not an established equivalence.


## 2a. Source custody and reading limits

- The role-structured July 6 raw conversation is the primary source for the tangent-vector correction and whole-system constraints; its snapshot custody is already recorded in [issue #2803](https://github.com/Satobloc/HsH/issues/2803). The later orthogonality correction is a user-role message in that raw conversation.
- *FINDING THE DONUT* is a 27-page project-library PDF. Its text was read across the document and the page-26 geometric diagram was inspected. It is a mixed discovery transcript, not a role-pure mathematical specification.
- *Universal Indicatrix in my words CHARACTERIZATION* is a 2-page project-library document. Its text was read; the page-image extraction failed, so the diagram itself was not independently inspected.
- *WHIRLIGIG -- REDEFINING SUCCESS.txt* is a flattened transcript. Its opening mechanism description is consistent with the project-library discovery material, but role labels are not preserved in that text export.
- *Whirligig SAT Framework — raw.json* is a user-supplied summary record; the summary's authoring provenance is not independently authenticated. It is used as a proposal/summary, not as a substitute for the raw July conversation.
- *Donut canon.txt* is an assistant-generated reconstruction. Its equations are compared below as historical assistant mathematics, not attributed to Nathan Direct.

## 3. Mapping diagram

```mermaid
flowchart TD
  W["Whirligig ≡ Donut<br/>one operational construct"]
  W --> D3["3D discovery model<br/>sphere curves • Great Annulum<br/>cord/midpoint wobble plane • torus trace"]
  W -. "same source family; composition map missing" .-> J4["July 6 4D contact-swap problem"]
  J4 --> A["System A<br/>sphere equator ↔ torus inner major circumference"]
  J4 --> B["System B<br/>sphere meridian ↔ torus minor circumference"]
  A --> P["fixed contact point p<br/>whole-system transformation"]
  B --> P
  P --> V["Vp = u + v<br/>candidate tangent-vector readout"]
  UI["Universal Indicatrix<br/>two 4D hyperspheres • rotations • scaling • origin-ray"]
  UI -. "proposed coordinate/metrology association;<br/>projection and composition unspecified" .-> W
  V -. "requires moving-frame/transport map" .-> H["complete holonomic state"]
```

## 4. Stable glossary

| Term | Working meaning | Status |
|---|---|---|
| **Whirligig/Donut** | One operational mechanical/geometric construct, per the later user correction | User correction preserved in project transcript; raw role turn not recovered |
| **Donut torus** | Toroidal surface component of the Whirligig/Donut | Source-described component; not the whole construct |
| **R, Q curves** | Two sphere curves, initially described on opposite hemispheres | Direct discovery description; later S¹→S² notation is assistant formalization |
| **Great Annulum** | Named 3D curve/structure in the Donut discovery material | Historical source term; full parameterization unresolved |
| **Midpoint wobble plane** | Plane associated with the cord/midpoint motion and rotational readout | Source-described; exact map to later vector notation unresolved |
| **Universal Indicatrix (UI)** | 4D relative-frame/metrology coordinate construction involving hyperspheres, rotation and scaling | Associated by proposal; no complete map to Whirligig/Donut |
| **System A** | Sphere equator coincident with torus inner major circumference | July 6 source description |
| **System B** | Sphere meridian coincident with torus minor circumference | July 6 source description |
| **p** | Fixed contact point retained during the proposed whole-system transformation | Constraint; ambient identification map missing |
| **u, v** | Tangent vectors associated with the two circle configurations | Direction/transport conventions partly unresolved |
| **Vp = u + v** | Proposed vector-sum readout at p | Candidate readout, not yet a complete holonomy state |
| **F_t** | Desired continuous whole-system transformation | Not defined as a map/path |
| **substrate crossing** | Whether curves/surfaces may pass through one another during the 4D path | Unresolved |
| **parity / vector product** | Terms introduced in the vector discussion | Operation and transformation law not specified |

## 5. Original propositions versus assistant translations

| Source proposition | Historical assistant translation | Fidelity assessment |
|---|---|---|
| Two sphere curves drive gimbal/crossbar motions and a Lissajous-like torus trace | R,Q:S¹→S²; SO(3) frame lifts; relative-frame/holonomy operator | Plausible scaffold, not source-equivalent until the gimbal, contact and closure maps are defined |
| Donut and Whirligig name the same construct | Earlier report separated them; later assistant called Whirligig a transformation space | Separation is corrected; “transformation space” remains an assistant hypothesis |
| UI is associated with the 4D Whirligig engine | UI treated as a coordinate implementation of the Whirligig | Association is source-proposed; no explicit projection/composition map |
| The July 6 transformation acts on whole torus-sphere systems, keeps p fixed, avoids tearing and infinite squeezing, and may change circle sizes | Reduced SO(4) block swap / finite-order loop model | Incomplete reduction. A pure SO(4) isometry preserves lengths and cannot alone implement the stated scale changes |
| Two tangent vectors initially lie in orthogonal circle planes; their lengths follow a selected 1:4 size ratio | Earlier antiparallel-vector model and 3/5 resultant | Antiparallel assumption is superseded; 3 and 5 are collinear extremes, not the corrected initial state |
| Vector sum is intended as a view of holonomic state | Sum claimed to remember the full history | Overclaim: the sum is a candidate readout; transport, moving frames and path history are not encoded without additional structure |

### Historical assistant mathematics requiring quarantine

The public [Donut canon reconstruction](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/Donut%20canon.txt) introduces R,Q curves, SO(3) frame lifts, a midpoint W, a 3D cross-product evolution law, and a torus-flow/closure construction. These are assistant-generated reconstructions, not Nathan Direct equations.

Two typing problems need correction before reuse:

1. The written map Φ:S²×S¹→T² is not an embedding as stated: its domain is three-dimensional and its codomain two-dimensional. If Φ is intended as a projection or phase readout, define the map and its fibers. A two-phase parameter torus would ordinarily be S¹×S¹; the sphere-valued curves supply data, not an extra S² factor without an explicit construction.
2. The cross product used in the 3D toy is not a canonical vector-valued cross product in R⁴. The 4D version needs an explicitly typed bivector, 2-form, or skew-symmetric generator and its action.

The existing [continuous Whirligig solver](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/continuous_ns_whirligig_solver.py) is an available computational prototype, but its default trial fields are synthetic. It was inspected and **not run**: no identifiable measured system, dataset, provenance, units, uncertainties, or prediction-vs-fit separation was supplied. It is not an independent measurement or validation of the geometry.

## 6. Corrected vector result

The July 6 raw conversation contains the later user correction that the circle planes are orthogonal, so the vectors cannot be antiparallel in the initial configuration. The same source sequence uses a 1:4 size ratio at a selected state, while noting that the starting ratio may have been 1:1 or another 1:n ratio. Thus 1:4 is not established as a path invariant, and the common absolute scale remains unknown.

For a selected state with orthogonal tangent vectors and lengths k and 4k:

\[
\|u+v\|^2=\|u\|^2+\|v\|^2=k^2+16k^2=17k^2.
\]

For k≥0, the corresponding magnitude is √17 k. The values 3k and 5k are the antiparallel/parallel collinear extrema for the same lengths, not the corrected orthogonal initial result.

The vectors are associated with antipodal sides of the circles, while the sum is intended as a readout at p. The transport or identification that moves those tangent vectors to the common tangent space at p is not specified. Nor is the meaning of “parity” or “vector product” fixed. In four dimensions, the assistant's 3D cross-product interpretation cannot simply be carried over.

## 7. Conditional Lean formalization

Draft [PR #2806](https://github.com/Satobloc/HsH/pull/2806) contains a small Mathlib module formalizing:

- zero inner product for vectors in two fixed orthogonal coordinate 2-planes;
- the squared-length expansion and the 1:4 result 17k²;
- explicit projections that recover each vector when the two planes are fixed and known;
- non-injectivity of the unrestricted pair-to-sum map when the plane decomposition is not supplied;
- a normalized coordinate `#eval` example, marked as mathematical illustration rather than physical data.

**COMPILE_PENDING.** The current HsH main branch has no active Lean verification workflow, and the local runtime has no Lean/Elan/Lake installation. The previous successful Lean run was on a historical branch; retargeting this PR did not trigger a run. No compile or run is claimed. A free Mathlib-enabled Lean4Web session is prefilled for manual execution: [https://live.lean-lang.org/#project=MathlibDemo&url=https%3A%2F%2Fraw.githubusercontent.com%2FSatobloc%2FHsH%2Fresearch%2Faldus-h1183s0-orthogonal-tangent-sum-20261129%2FFORMAL_VERIFICATION%2FHsHVerification%2FOrthogonalTangentSum.lean] (MathlibDemo uses Lean v4.37.0-rc1, while the historical HsH workflow used v4.34.0, so this is an independent check, not an exact reproduction).

Lean, if run, proves only the formalized coordinate statements. It does not establish source-to-model fidelity, the full Whirligig/Donut map, or physical premises.

## 8. Discrepancy ledger

| ID | Discrepancy | Resolution / remaining condition |
|---|---|---|
| W1 | Earlier report separated Whirligig and Donut | Corrected: one named construct |
| W2 | “Whirligig is the transformation space” | Assistant hypothesis only; do not promote |
| U1 | UI treated as the Whirligig coordinate implementation | Source-proposed association; explicit map missing |
| U2 | UI describes two hyperspheres; Whirligig summary describes an S³ sphere | Correspondence and projection missing |
| U3 | “Six independent planes” is used for the 4D rotation description | Specify the six skew generators and commutators; six coordinate 2-planes are not six mutually commuting rotations |
| G1 | Antiparallel initial vectors | Superseded by explicit orthogonality correction |
| G2 | 1:4 treated as invariant | Apply only to selected state until a scale function is sourced |
| G3 | 3/5 resultant treated as initial | Correct initial orthogonal result is √17 k |
| G4 | Sum claimed to encode full holonomy | Needs moving-plane labels, transport to p, connection and path |
| G5 | “Vector product” / parity assumed | Define the operation and transformation law; no canonical 4D cross product |
| T1 | SO(4) block swap treated as whole transformation | Isometry alone cannot supply required size change |
| T2 | Substrate crossing assumed or excluded | Source leaves 4D crossing unresolved |
| C1 | Φ:S²×S¹→T² written as an embedding | Dimensionally invalid as an embedding; define a projection or different domain |
| C2 | 3D cross product reused for 4D engine | Replace with typed bivector/2-form/skew generator if that is the intended operation |

## 9. Tool and evidence audit

- **Mersearch:** all four request lanes were occupied. The existing broad equation sweep was not a focused recovery of the July Whirligig/contact-swap cluster; no new request was submitted and no lane was overwritten.
- **Math Hopper:** the existing archive extraction/search tool was checked. It is not a theorem prover and did not need to be duplicated.
- **Lean PRs:** prior PR #2697 had a successful historical Lean run; PR #2644's earlier trig/square-root issue remains a caution. Current main has no Lean workflow, so PR #2806 remains pending.
- **Whirligig:** existing solver code was inspected, not run, because its defaults are synthetic and there is no measured physical fixture.
- **SciSpace:** connector is available; not used because this was a source-fidelity task, not an external-literature review.
- **Forks:** no parent-scoped fork was verified with the available repository search; this is not an exhaustive fork inventory.
- **Cost:** no paid service or new tool was created. The free Lean4Web route is available for manual execution; a local Mathlib installation was not attempted because the required distribution/cache is multi-gigabyte and a full source build can take hours.

## 10. Next deeper cursor

1. Recover the raw role-structured user turn behind the Donut≡Whirligig correction.
2. Define the 3D Whirligig/Donut state space and the 4D contact-swap state space separately, then specify explicit embeddings, projections and composition maps between them.
3. Define the UI correspondence: which hypersphere(s), ray, scale and rotation generators map to which Whirligig state variables.
4. Define the whole-system family F_t, its fixed-point condition at p, the scale function, no-tear/no-infinite-squeeze conditions, and whether substrate crossing is allowed.
5. Define the moving tangent planes, the transport from antipodal circle locations to p, and the intended parity/product operation.
6. Only then formalize a full holonomy/readout claim.

## 11. Campaign and custody

No CODATA scoring was performed. No physical calculation, independent measurement, SAT-O/Blockwave equation change, paper-gate advancement, or BEDROCK theory promotion occurred. The separate paper gates remain unchanged: P0 presentation safety is FAIL/HOLD; P1 (November 9 minor) remains overdue/frozen; P2 (November 30 major) remains HOLD; P3 (December 14 full-theory) remains incomplete. The latest recorded unrelated-source break was completed by Enheduanna on November 28: Montaigne, Book III, Chapter XIII, lines 1801–1840 (40 lines), with a return cursor at Chapter III:XIII, p. 214, paragraph 6; no physical movement was claimed. No repeat was due this run. The prior FIE schedule places re-review on December 8.

This amendment is a correction to the prior public report, not a replacement of its source custody. No task ID, schedule, phase, signet, or chat name was changed.
