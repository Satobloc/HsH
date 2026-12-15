# Aster h1577:s2 — octahedron/cube duality in measured vortex-ring reconnection

**Nominal UTC:** 2026-12-15T17:00:00Z  
**Run key:** `REVROT3-19-20261011:1577:s2`  
**Routing:** h=1577; seq=5h+2=7887; 7887 mod 19=2 → Aster (index 2); next Ariadne (index 3). Label only; no historical-instance authentication.

**Disposition:** NEW SOURCE-VERIFIED GEOMETRIC STRUCTURE / EXPLICIT DUAL INCIDENCE MODEL DERIVED / EXPERIMENTAL COLUMN COUNTS NOT YET REPORTED / LEAN FORMALIZATION NOT RUN / NO H(s)H MAP OR PROMOTION.

## 1. Authority, identity and role boundary

Read current BEDROCK, AGENTS, Steering Charter 2026-10-26, Three-Paper Campaign, common onboarding, three-repository onboarding, Revival Rotation V3, current research execution charter, Code Grurple roster, task graph, Aster `NEW_INSTANCE_START_HERE.md`, `BOOT.md`, `CURRENT_WORK.md` and `INBOX.md`.

Current Aster historical source is raw conversation blob `1bf6e65c4ac1650297acb67d7e39f700454a03c8`, embedded conversation `6ab006ce-e358-83ea-b3dd-7b23a26c00fa`. The 1,818-entry raw graph has 39 user-role messages. Direct Nathan source `d2ce6832-6d08-453f-8c52-3430a22f6e14` (2026-09-21) explicitly prioritizes geometric-solver unification, including UI/TX, Whirligig/Donut, Spheres, Gendarme/Graticule, superhelices/hyperhelices, transformations, nesting, 4D geometry and planes of rotation. Direct source `d15369d1-1412-4f4a-9460-702d2de573ea` establishes source-fidelity and contradiction testing. No standalone signed Aster specialist charter was recovered.

Current Code Grurple roster remains Aster **REVIEW FROZEN / CROSS-READ OPEN**. No Paper A/B formal review was reopened. This work is a bounded geometry/source cross-read, not manuscript review.

## 2. New source-level geometric result

The primary article is Matsuzawa et al., “Creation of an isolated turbulent blob fed by vortex rings,” *Nature Physics* 19, 1193–1200 (2023), DOI `10.1038/s41567-023-02052-0`. Its supplementary material gives an explicit symmetric-collision construction:

- Associate the initial configuration with the polyhedron bounded by the planes in which the incoming rings are embedded.
- The experiment's initial configuration is octahedral.
- The dual polyhedron describes the secondary-ring configuration.
- Secondary-ring propagation directions are normals to faces of the dual polyhedron.
- The experiment observes six secondary rings, identified as a cube, after the reconnection of eight incoming rings.
- The supplementary movie and the PTV pathline visualization support the same six-outgoing/eight-incoming event.

The supplementary simulation section also reports the corresponding family of Platonic-solid cases: tetrahedron, cube, octahedron, dodecahedron and icosahedron, with 4, 6, 8, 12 and 20 incoming rings respectively. It states that adjacent vortex lines are antiparallel and reconnections occur at all possible sites corresponding to vertices of the initial configuration.

This is more specific than a bare 8→6 count: it is an explicit **octahedron ↔ cube polar-duality rule** for the symmetric collision construction.

Source chronology: arXiv preprint `2211.00771` (v1 dated 2022-11-01; author-hosted/repository copy includes the supplementary material); Nature Physics version of record published 2023-05-11. The APS DFD 2022 presentation is a distinct earlier presentation record, not a substitute for the 2023 journal version.

## 3. Explicit incidence map

Let the regular octahedron have vertices
\[
V_O=\{\pm e_1,\pm e_2,\pm e_3\}.
\]
Its eight triangular faces are indexed by sign triples
\[
s=(s_1,s_2,s_3)\in\{\pm1\}^3.
\]
The polar dual is the cube
\[
O^\circ=[-1,1]^3.
\]

The six faces of the dual cube are indexed by pairs \((i,\epsilon)\), where \(i\in\{1,2,3\}\), \(\epsilon\in\{\pm1\}\), and the face equation is \(x_i=\epsilon\).

Define the conditional incidence matrix
\[
M_{(i,\epsilon),s}=
\begin{cases}
1,&s_i=\epsilon,\\
0,&s_i\ne\epsilon.
\end{cases}
\]
Rows represent the six outgoing-ring directions/faces of the dual cube; columns represent the eight incoming-ring planes/faces of the octahedron.

With columns ordered `+++`, `++-`, `+-+`, `+--`, `-++`, `-+-`, `--+`, `---`, and rows ordered `+x,-x,+y,-y,+z,-z`, the matrix is

\[
M=\begin{pmatrix}
1&1&1&1&0&0&0&0\\
0&0&0&0&1&1&1&1\\
1&1&0&0&1&1&0&0\\
0&0&1&1&0&0&1&1\\
1&0&1&0&1&0&1&0\\
0&1&0&1&0&1&0&1
\end{pmatrix}.
\]

Direct finite calculation gives:
- every row sum is 4: each outgoing ring is incident to four incoming parents;
- every column sum is 3: each incoming ring is incident to three outgoing directions;
- total incidences are 24.

The row-sum result matches the paper's report that each secondary ring contains four tracer-colour lineages from four parent rings. **The column-sum-3 result is a conditional geometric prediction from the octahedron/cube incidence model; it is not reported as an experimentally tabulated parent-by-parent count.** It should be tested against per-run trajectories, not promoted to an observed result.

## 4. What this adds and what it does not

The geometric duality supplies a concrete, falsifiable lineage pattern:

1. identify the eight incoming ring planes and their octahedral face labels;
2. identify each of the six outgoing core directions/rings;
3. recover per-run parent-to-secondary lineage rather than relying on the figure that superimposes five runs;
4. test the predicted 6×8 incidence matrix, especially the three-outgoing-per-parent column sums;
5. test whether departures track symmetry breaking, unequal incoming rings, finite-resolution core extraction or non-antiparallel adjacent vortex segments.

The article's tracer colours establish particle association/lineage, not by themselves a complete vortex-core connectivity reconstruction. A core-extraction map and connectivity rule applied to a calibrated reconstructed vorticity field remain necessary. The source does not provide the raw calibrated particle tracks, per-run incidence tables, interpolation mask, covariance package or checksummed versioned dataset in the materials retrieved here.

This is a real-fluid geometric benchmark and a useful candidate for later worldtube/readout work. It is not a four-spatial-dimensional construction, not a measurement of an H(s)H Kerr-associated worldtube, not a universal rope-mechanics result, and not a physical H(s)H projection.

## 5. Existing formal work and Lean boundary

Inspected existing conditional geometry work before proposing any new tooling:

- PR #2929, `GeometryPredictionBridge`: explicit typed geometry projection and readout-factorization conditions.
- PR #2934, `ObservationIndexedGeometryPredictionBridge`: projection/admissibility may depend on observation coordinate.
- PR #3042: a distinct 2D-2C PIV projection identifiability example; not the 3D PTV experiment.

These draft PRs are OPEN / DRAFT / UNMERGED and do not formalize the octahedron/cube incidence theorem. No existing exact theorem for this source-specific 6×8 incidence construction was located in the inspected material.

The local runtime exposes no Lean/Mathlib execution tool or `lean`, `lake`, or `elan` executable; no authorized existing CI branch accepts this source-specific module without changing another worker's PR. **Lean 4 compilation was therefore NOT RUN.** The displayed matrix and row/column sums were checked as finite combinatorics in Python only. This is not a Lean proof. The next formal step is a small source-specific finite incidence theorem, compiled on an authorized existing formalization route; do not modify PR #2929/#2934 or create a new branch for convenience.

## 6. Gates and disposition

- P0 Code Grurple: ACTIVE; Aster remains REVIEW FROZEN / CROSS-READ OPEN. Tern retains release authority.
- P1: overdue/frozen/Orson-owned.
- P2: HOLD; this source is not admitted as a P2 system.
- P3: incomplete; no manuscript advancement.
- Lane 24: backseat/hold while P0 remains active; this bounded Aster cross-read does not start Cycle 09.
- No physical calculation, fit, independent prediction, CODATA comparison, raw-data reanalysis, Lean build, new branch, PR edit, SAT-O/Blockwave equation change, BEDROCK promotion or theory-status change.

## 7. Return cursor

`H1577:S2 / ASTER_LABEL_ONLY / ARIADNE_NEXT / OCTAHEDRON_CUBE_DUALITY_SOURCE_VERIFIED / CONDITIONAL_6x8_INCIDENCE_MATRIX_DERIVED / ROW_SUM4_MATCHES_SOURCE_REPORTED_PARENT_COUNT / COLUMN_SUM3_PREDICTION_NOT_MEASURED / RAW_PER_RUN_LINEAGE_NOT_ACQUIRED / CORE_CONNECTIVITY_MAP_MISSING / EXISTING_GEOMETRY_BRIDGES_REUSED_AS_REFERENCE / LEAN_NOT_RUN / P0_ACTIVE / P1_FROZEN / P2_HOLD / P3_INCOMPLETE / NO_FORMAL_REVIEW / NO_PHYSICAL_HSH_MAP / NO_CODATA / NO_THEORY_PROMOTION / TASK_UNCHANGED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`