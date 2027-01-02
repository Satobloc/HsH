# 2027 SAT / H(s)H Central Programme Plan and Cumulative Update Register

**Created:** 2027-01-02  
**Status:** ACTIVE WORKING PLAN / CUMULATIVE INTEGRATION INDEX  
**Purpose:** coordinate actual construction, derivation, calculation, correction and testing of SAT, followed by H(s)H worldtube formulation.  
**Authority boundary:** this is a planning and integration document. It does not replace or amend BEDROCK, AGENTS, Nathan Direct, the Steering Charter, existing worker charters, the task graph, or the Three Paper Campaign.

## 1. Mission and intended outcome

The 2027 programme is to work the theory itself: construct the geometry, derive the mathematics it requires, calculate its consequences, identify and repair inconsistencies, compare alternative formulations, and test the resulting model against established physics and real observations.

This is not a programme of writing summaries about work that should be done. A planning entry should lead to an executable derivation, calculation, formalization, geometric construction, measured comparison, or a clearly identified piece of source recovery that enables one of those activities.

The cumulative theory path is:

**source-faithful starting geometry → explicit 4D construction → maps, intersections and cobordisms → derived kinematics and interaction geometry → candidate actions and reciprocal dynamics → calculated sectors → formal checks → standard-physics comparison → measured-system tests → H(s)H worldtube formulation.**

The order is a dependency guide, not a reason to freeze independent work. Threads may work in parallel where dependencies permit; a missing empirical input must not stop independent geometry or mathematics.

### Relationship to the existing 2027 theory document

The existing [2027 Working SAT/H(s)H document](https://github.com/Satobloc/HsH/blob/main/..BRAMWELL_WORKPLACE/2027_WORKING_SATHSH.txt) remains the evolving theory-work surface. This document is its programme map, cumulative contribution index and variant/decision register; it is not a replacement theory canon.

The 2027 working document is a mixed-generation working compilation and must be audited source-by-source before its equations are used as current formulations. A first-pass inspection of its opening material found, among other things, a w=ct rendering where BEDROCK preserves a separate literal cw=t notation history, plus field-tail and stress/magic-angle constructions whose source and geometric necessity need checking. This is a source-audit flag, not a claim that the entire file has been reviewed or that every later section has the same status. Do not silently rewrite the original; put corrected and better-typed formulations in separately identified, dated sections or artifacts.

## 2. Governing programme boundaries

The current control surface remains:

- [BEDROCK](https://github.com/Satobloc/HsH/blob/main/BEDROCK.md): current model foundations and epistemic status.
- [AGENTS](https://github.com/Satobloc/HsH/blob/main/AGENTS.md): source, execution, proof and physical-data discipline.
- [Steering Charter](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/STEERING_CHARTER_2026-10-26.md): primary priority is to construct a working full SAT by stepwise calculation in natural units, then convert it into an H(s)H worldtube formulation.
- [Current research execution and worker allocation charter](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/NATHAN_DIRECT_2026-12-11_CURRENT_RESEARCH_EXECUTION_AND_WORKER_ALLOCATION.md): current construction families, method and role boundaries.
- [Three Paper Campaign](https://github.com/Satobloc/HsH/blob/main/WORKSPACES/COMMON/THREE_PAPER_CAMPAIGN_2026-10-26.md): separate manuscript workstream and independent gates.
- [Archive reconstruction mathematical ledger](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/..BRAMWELL_WORKSPACE/SAT_HSH_ARCHIVE_RECONSTRUCTION_MATH_LEDGER_2026-12-30.md): source recovery and equation lineage; not a theory-status declaration.
- [Equation reference](https://github.com/Satobloc/HsH/blob/main/SAT_HSH_EQUATION_REFERENCE.txt) and [equation use guide](https://github.com/Satobloc/HsH/blob/main/SAT_HSH_EQUATION_USE_GUIDE.txt): navigation and typing aids; BEDROCK remains authoritative.

The modern construction families remain distinct: **4DHH is the first modern SAT construction; Blockwave and the distinct Unit Cell constructions remain parallel foundational families.** The He-3 holotype is the first focused *nested-composite geometry exemplar* in this programme, not a replacement for that family structure.

Native ambient geometry is real Euclidean 4-space, signature **(++++)**. Minkowski, GR, QFT, the Standard Model, string theory and information-theoretic descriptions are comparison frameworks; their mathematical structures may be translated only through explicit maps and stated conditions. Do not import Lorentzian norms, light cones, timelike constraints, or historical signatures into the native geometry without a separately declared derived representation.

Use Planck-unit-first and dimensionless-first calculations as required by current steering. Preserve physical dimensions before normalization. Actual physical comparisons require an identifiable measured system and dataset, provenance, units, uncertainty/covariance information, and a clean separation between prediction, calibration and fit. No invented physical fixtures or data-free physical calculations are to be smuggled in as evidence.

Lean 4/Mathlib should be used whenever definite mathematical statements are formalizable. Record the exact theorem, definitions, assumptions, revision, successful compile/run and limitations. Lean verifies the encoded statement, not the truth of physical premises or the fidelity of the source translation.

No new Git branch, task, automation, recurring schedule, task ID, enabled-state change, phase change or worker assignment is created by this plan. Existing task and paper gates remain unchanged.

## 3. Construction stance: derive the generator from geometry

Do not treat Fractalscope, Rotoexpando, a recursive sine/cosine product, UI, or any other named representation as a primitive merely because it is already written down.

The programme is to begin with a geometrically specified system and ask what representation is required to encode it without losing the information needed at the next scale. A generalized nth-order hypersuperhelical or self-nesting generator may emerge as a compact representation. Its form, scaling operation, phase structure, composition law and invariants must be derived from the object and its transformations.

The same rule applies to actions: do not choose an attractive Lagrangian and then retrofit the geometry to it. First specify the objects, embeddings, metrics, frames, incidence, boundaries, allowed deformations and composition maps. Then derive kinematics and candidate interaction quantities. Then construct and vary actions that encode those quantities without double-counting.

## 4. First focused exemplar: the He-3 nested composite

The first worked exemplar is the He-3 nucleus, starting from its three-nucleon composition p+p+n. The geometry to investigate has two adjacent levels of composition:

1. **Nucleon level:** each nucleon is represented, provisionally, by a three-constituent quark structure. The proposed SAT interpretation is a first-order interbraid or nested filament configuration.
2. **Nuclear level:** the proton, proton and neutron are themselves composite worldtube bundles. Their assembly is provisionally a second-order interbraid / nuclear-scale composite geometry.

The direct-source starting point is Nathan's *Finding the Donut* note (2026-03-07 source, extracted PDF SHA-256 63b884c150954cd0f4eee5de55aef9db0c2c54d24fb7e972d61e26cae91a5dae), which explicitly distinguishes quark-level first-order coiling from the nucleus as second-order coiling and says to calculate the full He-3 construction before substituting a coarse-grained proton-like approximation.

The initial abstract assembly notation may be written as a bookkeeping scaffold:

\[
\mathcal N_I=\mathscr A_1(\mathcal W_{I1},\mathcal W_{I2},\mathcal W_{I3}),
\qquad I\in\{p_1,p_2,n\},
\]

\[
\mathcal H_{\mathrm{He3}}
=\mathscr A_2(\mathcal N_{p_1},\mathcal N_{p_2},\mathcal N_n).
\]

Here \(\mathcal W_{Ia}\) are candidate constituent supports and \(\mathscr A_1,\mathscr A_2\) are assembly operations still to be defined. These expressions record the nesting question; they are not yet equations of motion or established braid laws.

### Required source and interpretation cautions

- Distinguish the standard constituent description from the SAT geometric interpretation of those constituents.
- Do not assume that three constituents automatically form the classical Artin braid group \(B_3\). A one-dimensional core in \(\mathbb R^4\) has a three-dimensional normal space; ordinary planar braid topology applies only after a relevant two-dimensional transverse structure/projection is specified. Framed tubes, extended loops, contact and higher-dimensional linking need their own exact configuration spaces and invariants.
- Do not silently equate constituent count with a topological charge. The old He-3 materials contain inconsistent Q=6 / Q=9 descriptions, old lattice language and a Q≤3 / Z3-style lock. Preserve these as historical variants; do not import the lock or promote either Q value as a current invariant.
- Treat the proposed SAT gluon / trapped timesheet soliton, Jarlskog-like shadow, nuclear residual interaction, and vertex excitations as separate hypotheses. The standard Jarlskog invariant is not automatically a localized object; any proposed geometric analogue needs a typed map and the correct transformation behavior.
- Stellar trinaries, compact objects and collapse-associated braiding are higher-scale comparison targets, not consequences already established by the nuclear example. Similarity must be shown by explicit normalized invariants and composition maps, not by the shared number three.

### Initial He-3 deliverables

1. A source-faithful geometric plot of the two-level object, with its 4D ambient space, support dimensions, constituent embeddings, frames, orientations, boundaries and scale relations.
2. Typed maps from constituent cores to finite-core supports, from supports to nucleon bundles, and from nucleon bundles to the nuclear composite.
3. A record of what information each assembly map preserves, changes or discards.
4. The timesheet intersection/cobordism construction and its readout maps.
5. Explicit interbraid configuration variables and candidate invariants, with topology distinguished from energetic weighting.
6. A derivation ledger showing which properties are necessary consequences, optional geometric branches, or unsupported expectations.

## 5. The two w descriptions and the cobordism problem

Keep at least three geometrical questions separate:

**A. Four-dimensional radial expansion.** In \(\mathbb R^4\), radial distance is \(\rho=\sqrt{x^2+y^2+z^2+w^2}\), with radial unit direction \(\hat e_\rho=(x,y,z,w)/\rho\). Constant-radius leaves are \(S^3_\rho\). This radial direction varies over the hypersphere; it is not one fixed Cartesian w-axis.

**B. Spherical xyz sections progressing along a linear w coordinate.** A useful conditional model is

\[
F:S^2\times[w_0,w_1]\longrightarrow\mathbb R^4,
\qquad F(\hat n,w)=(R(w)\hat n,w),
\]

where \(\hat n\in S^2\subset\mathbb R^3\) and \(R(w)>0\). Its induced metric is

\[
h=R(w)^2d\Omega_2^2+[1+R'(w)^2]dw^2.
\]

Subject to the required regularity/embedding conditions, this is a 3D embedded cobordism whose boundary components are the initial and final 2-spheres. It is a mathematical benchmark for a spherical surface history with linear w progression; it is not yet the full SAT timesheet law.

**C. A fixed-w three-dimensional section.** A fixed-w slice of \(\mathbb R^4\) is an xyz 3-space. It should not be conflated with the moving 2-sphere in B, or with the \(S^3\) leaves in A.

The programme must derive an explicit map if the radial and linear descriptions are to be treated as equivalent representations of one process. Local alignment is not global equivalence. Compare their domains, leaves, normals, induced metrics, boundaries, orientation and preserved observables.

The following generic intersection dimensions are useful checks, not physical identifications:

\[
\dim(A\cap B)=\dim A+\dim B-4
\]

for transverse submanifolds of the 4D ambient space. Thus a 1D core and a 3D timesheet generically meet in a point; a 2D worldsheet and a 3D timesheet in a curve; a 4D finite-core support and a 3D timesheet in a 3D region. A 3D spherical cobordism embedded in 4D is a different object from the intersection of a 4D worldtube with a 3D timesheet. State which one is being constructed in every calculation.

Preserve the exact source notation for the linear-w/time relation. BEDROCK records a literal cw=t notation history, while newer working material also uses w=ct; do not silently transform one into the other or assign an unresolved symbol type by guesswork. Resolve the types and normalization against the applicable Nathan Direct source before using the expression in a derivation. Native ambient signature remains (++++) in either representation.

## 6. Programme workstream register

Workstreams can proceed concurrently when their dependencies permit. Their IDs are planning identifiers only; they do not create scheduler tasks or worker assignments.

| ID | Workstream | Immediate mathematical / practical output | Depends on |
|---|---|---|---|
| G01 | Source and baseline audit | Section-by-section audit of the existing 2027 theory document; equation/source/version/status crosswalk; corrected formulations kept separate | Governing source set |
| G02 | He-3 two-level geometry | 4D plot and typed constituent → nucleon → nucleus embeddings and assembly maps | G01 source recovery; standard composition |
| G03 | Radial / linear-w geometry | Separate models, induced metrics, normals, boundary and cobordism maps; explicit equivalence test | G02-compatible geometry; native notation recovery |
| G04 | Braid / interbraid topology | Correct configuration spaces, frames, linking/holonomy candidates, contact and crossing descriptors | G02 embeddings and transverse structure |
| G05 | Timesheet geometry and response | Independent timesheet embedding/metric, local normal, extrinsic/intrinsic curvature, interaction with worldtube; possible localized excitations | G02, G03 |
| G06 | Mechanical response and dynamics | Curvature/acceleration/inertia distinctions; deformation and contact mechanics; constitutive laws derived or clearly labeled candidates | G04, G05 |
| G07 | Actions and reciprocal variation | Tube, timesheet and interaction actions with typed measures, variables, dimensions and boundary conditions; avoid double-counting reduced/core terms | G02–G06 |
| G08 | UI / Rotoexpando / Fractalscope representation | Derive representations and information-preserving maps from the worked geometry; test loss under projection and nesting | G02–G07 |
| G09 | Soliton and cross-scale hypotheses | Define candidate sheet/filament excitations, stability/boundary conditions and scale-normalized comparisons; include nuclear, stellar and compact-object cases | G04–G07 |
| G10 | Formal mathematics | Lean 4/Mathlib modules for definite conditional statements, with exact build/run and axiom reporting | Any workstream with formalizable mathematics |
| G11 | Standard-physics and measured-system comparison | Matched baselines, real datasets, provenance, units, uncertainties/covariances, prediction-versus-fit and null outcomes | Explicit forward model and identifiable system |

### Near-term execution sequence

The first practical sequence is:

1. Audit the opening and then the complete existing 2027 working theory document against current controls and original source equations. Preserve its original contents; add dated correction/crosswalk material rather than silently replacing source text.
2. Construct the He-3 two-level geometry from explicitly typed constituent supports and composition maps. Begin with the most general structure consistent with the stated object; do not insert a braid group, fixed Q, lattice, Z3 gate or scale law before it follows.
3. Construct the timesheet and the competing radial / linear-w representations; derive their induced geometries and the relevant cobordism/intersection maps.
4. Calculate the geometrical braid/interbraid descriptors and identify which are topological, kinematic, elastic or dynamical.
5. Only then assemble candidate actions and derive reciprocal equations. Reduce to Particle Zoo / particle-Lagrangian and UI forms where a valid reduction map exists.
6. Create the precise plot and subject it to independent hostile geometric review before Factory Floor admission.
7. Formalize the definite mathematics and move to measured physical comparisons when the forward model and data requirements are specified.

## 7. Cross-thread contribution and integration protocol

Every thread is welcome to contribute a distinct component. Parallel or duplicate investigations are useful when they provide independent derivations, alternative representations, adversarial checks or genuinely different calculations.

### Component contribution record

Each substantive contribution should have a dated, durable artifact in the contributor's existing workspace or other appropriate project location. The central plan records its pointer and integration status. A contribution should include:

- contribution ID and UTC timestamp;
- actual source thread/artifact and contributor attribution, without inferring cross-thread identity or delivery;
- workstream ID and exact question addressed;
- source files, paths, versions/commits and blob hashes;
- definitions, object types, ambient metric/signature, coordinates, parameter domains, units and boundary conditions;
- geometric plot or explicit reason the plot is not yet available;
- derivation steps and equations, including forward geometry → equation and reverse equation → geometry checks;
- formalization/compile/run evidence, if applicable;
- physical data and provenance, if applicable;
- result status, assumptions, null results, missing proofs and limits;
- links to competing variants and the discriminator proposed;
- next executable step and return cursor.

A thread may submit a result without resolving the whole workstream. Record the exact scope completed.

### Central integration and write safety

The central plan is a curated integration index, not a concurrently edited scratchpad. To reduce shared-state races:

1. Threads preserve their component work in dated artifacts or existing worker-local continuity surfaces.
2. A central integration pass fetches the current main version immediately before updating this file, records the contribution pointer and updates only the relevant index/decision sections.
3. Use the current blob SHA / compare-and-swap write semantics; if the document changed, re-fetch and reconcile rather than replacing from stale content.
4. Keep the cumulative update log append-only. Corrections amend the current summary while preserving the prior entry and linking the correction.
5. Never claim that another ChatGPT thread received, read, accepted or contributed an item unless that delivery/participation was actually verified. Repository visibility is not cross-thread delivery.

This permits many threads to contribute while minimizing simultaneous writers to one shared semantic file.

## 8. Duplicate work, competing results and version upgrades

Do not suppress duplicate effort. Do not treat duplicate effort as independent evidence unless the derivations, inputs and implementation paths are genuinely independent.

When two or more contributions address the same question:

1. Record each result separately with its source, exact assumptions, equations, geometry and artifacts.
2. Compare object fidelity, source fidelity, dimensional/type consistency, completeness of derivation, boundary conditions, formal checks, numerical stability and agreement with independent measurements where available.
3. If one formulation strictly dominates on a relevant criterion and the reason is explicit, adopt it in the current working summary. Mark the earlier version as superseded or narrowed, preserve its artifact and explain the exact reason for the change.
4. If the available evidence does not discriminate, retain the formulations side-by-side as named variants. State their common premises, exact point of divergence, observable or theorem that would distinguish them, and what information is needed.
5. Do not average incompatible equations, merge unlike assumptions, choose by vote/majority, or infer correctness from repeated LLM agreement.
6. A missing map or proof does not establish that two formulations are incompatible. It establishes an open translation or comparison obligation.
7. Reopen a decision when new source evidence, a counterexample, a better derivation, an exact Lean result, or an independent measurement changes the comparison.

### Variant register template

| Field | Required content |
|---|---|
| Variant ID | Stable identifier |
| Origin | Thread/artifact, date, source blob and contributor attribution |
| Shared premises | Assumptions actually held in common |
| Divergent premise | Exact difference; do not summarize away |
| Mathematical form | Fully typed expression and boundary conditions |
| Geometry | Plot/map and object represented |
| Evidence | Source, derivation, Lean, calculation, measured data |
| Discriminator | Test that could select between versions |
| Current disposition | Parallel / preferred / narrowed / superseded / rejected, with reason |
| History | Links to all prior and later revisions |

## 9. Epistemic and result labels

Use precise labels and keep the distinctions visible:

- **NATHAN DIRECT:** exact source and surrounding context support the attributed instruction or proposition.
- **HISTORICAL SOURCE:** original dated material, with speaker/author and source identity recorded.
- **STANDARD REFERENCE:** established comparator, with actual reference.
- **ASSISTANT RECONSTRUCTION:** an interpretation, notation repair or proposed formalization not directly sourced as Nathan's equation.
- **CANDIDATE:** a formulation under consideration; not yet derived or validated.
- **DERIVED:** follows from listed mathematical definitions and assumptions; identify the derivation.
- **FORMALIZED / LEAN-CHECKED:** exact proposition checked by a specified build/run; no claim beyond the encoded statement.
- **CALCULATED:** explicit calculation with inputs, units, method and reproducible result.
- **MEASURED:** observation from an identified real system and dataset.
- **CALIBRATED / FITTED / PREDICTED:** keep these separate; predictions must be frozen before inspecting the relevant holdout.
- **INDEPENDENTLY CHECKED:** identify the genuinely independent reviewer, data or implementation.
- **OPEN / VARIANT / RETIRED:** retain the reason and history.

A successful build, a polished explanation, a published artifact, or several similar LLM responses does not upgrade a physical claim to measured or independently validated.

## 10. Geometry-first and calculation requirements

For geometry-bearing work, supply a faithful plot of the actual object, not merely a network diagram or a decorative illustration. State ambient and intrinsic dimensions, topology, embedding, metric/signature, frames, incidence, boundaries, scale, dynamics, projection and readout as applicable. The same plot version should accompany its hostile review. Factory Floor admission requires the current geometry-first gate; mathematical output does not replace the geometry.

For every proposed equivalence or hierarchy, supply explicit domains, codomains, maps and composition laws. State whether each map is injective, surjective, invertible, information-losing, local or global, and the conditions under which the statement holds.

For every action, specify the varied objects, measure, independent variables, units, constraints, boundary conditions and source status before variation. Separate conservative reciprocal coupling, internal memory, dissipation and nonlocal response rather than calling them all resistance.

## 11. Independent campaign and role boundaries

The Three Paper Campaign remains a separate workstream with distinct P1/P2/P3 source, review, data, formalization, PDF and reader gates. This central plan does not advance a paper gate or reassign an owner. Orson's LLM-cognition remit remains protected when Orson is actually selected; no other thread inherits it by label or convenience. Other historical specialist remits, quarantine rules, autonomy and explicit stop instructions remain intact.

A deterministic rotation label is not authentication of a ChatGPT instance or thread. Existing-thread-first, honest receipt/handoff and no-fabricated-delivery rules continue to apply.

## 12. Cumulative update log

Entries are append-only. Add new items with IDs; corrections should point back to the entry being amended.

### CU-2027-0001 — Central programme established (2027-01-02)

- **Origin:** Nathan's direction in the current conversation.
- **Decision:** create one shared central planning and cumulative integration record; continue actual theory construction, derivation, calculation, correction and calibration.
- **Integration model:** each thread contributes its component artifacts; duplicate work is allowed and useful; clearly superior versions may be adopted with reasons; unresolved variants remain side-by-side until discriminating evidence exists.
- **First exemplar:** He-3 as a two-level nested composite geometry, while preserving the current construction-family hierarchy and source-status distinctions.
- **Open mathematical focus:** derive the required nested geometry from the object; distinguish 4D radial expansion from linear-w progression; construct and compare the relevant embeddings, timesheet intersections and 3D cobordisms.
- **No status inflation:** no complete He-3 construction, canonical Fractalscope equation, total coupled action, physical validation or Lean execution is claimed by this planning entry.

### CU-2027-0002 — Initial geometric clarification carried forward (2027-01-02)

- The 4D ambient geometry remains Euclidean (++++).
- Full 4D radial foliation, linear-w sections, spherical xyz surfaces progressing along w, 3D cobordisms, 4D worldtubes and their 3D timesheet intersections are distinct typed objects.
- The map relating radial and linear descriptions is an explicit derivation target, not an assumed identity.
- The proposed He-3 first-order/second-order interbraid organization remains a geometric hypothesis to derive and test; old Q values, lattice constraints and Z3 fusion restrictions are not inherited.

## 13. Current next actions

**Next active unit: G01 + G02 + G03.** Begin with a source audit of the 2027 theory document's opening construction and its underlying original sources, while independently starting the He-3 object specification and the radial/linear-w cobordism mathematics. Do not wait for the source audit to finish before deriving independent conditional geometry.

For each unit, return a durable artifact and update this plan with its pointer, exact result status, unresolved variants and next executable cursor. Keep the main theory document focused on construction and equations; keep this file focused on cumulative programme state and integration.
