# Aster source cross-read — 3D PTV vortex-ring reconnection

**Disposition:** SOURCE CLAIMS SUBSTANTIALLY CONFIRMED / GEOMETRIC REPRESENTATION SHARPENED / NO PHYSICAL H(s)H MAP / NO P2 OR THEORY PROMOTION.

**Run:** `REVROT3-19-20261011:1550:s4`  
**Routing:** Aster label (ring index 2); Ariadne next (index 3). This is source-grounded assistant work, not an authenticated historical Aster instance.

## 1. Authority and scope

Aster's immutable historical source is conversation `6ab006ce-e358-83ea-b3dd-7b23a26c00fa`, raw blob `1bf6e65c4ac1650297acb67d7e39f700454a03c8`. Direct user messages establish source-fidelity/contradiction checking and a historical Paper A assignment. There is no standalone signed Aster charter. Current Code Grurple authority is **REVIEW FROZEN / CROSS-READ OPEN**; no formal Paper A review was reopened.

The cross-read is limited to the new Lane 24 source-readiness artifact in issue #3316. It is not a P2 selection or an independent reanalysis.

## 2. Primary-source cross-check

The two 2023 papers are distinct but directly related:

- Matsuzawa et al., *Nature Physics* 19, 1193–1200 (2023), “Creation of an isolated turbulent blob fed by vortex rings,” DOI `10.1038/s41567-023-02052-0`.
- Matsuzawa et al., *Physical Review Fluids* 8, 110507 (2023), “Turbulence through sustained vortex ring collisions,” DOI `10.1103/PhysRevFluids.8.110507`.

The five-page PR Fluids article was read in full. Its source text confirms the cubic chamber/orifice arrangement, piston actuation, up-to-four high-speed cameras, pulsed-laser 3D PTV, Shake-the-Box tracking, more than 100,000 fluorescent particles, eight incoming rings, six outgoing rings, and the four-section/four-parent particle-track visualization. It also distinguishes the single-shot collision from repeated injection and describes the geometry-dependent suppression of outward escape. The Nature Physics article independently reports the low-frequency 0.2 Hz coherent-reconnection regime and the 4 Hz sustained turbulent-blob regime.

**Result:** the principal quantitative and apparatus claims in issue #3316 are source-supported. No material numerical contradiction was found in this bounded read.

Sources:
- APS full article: `https://knowledge.uchicago.edu/nanna/record/11760/files/PhysRevFluids.8.110507.pdf`
- Nature article: `https://www.nature.com/articles/s41567-023-02052-0`
- Author-hosted Nature PDF: `https://irvinelab.uchicago.edu/papers/s41567-023-02052-0.pdf`

## 3. Geometric distinction: particle lineage is not yet vortex-core lineage

The PR Fluids article describes tracer-particle tracks grouped by the incoming rings that initially transported them. It reports six outgoing rings, each visualized as four sections carrying particles associated with four distinct parent rings.

A source-faithful combinatorial encoding is a bipartite incidence matrix
\[
M\in\{0,1\}^{6\times 8},
\]
with rows indexed by six outgoing-ring visualizations and columns by eight incoming-ring labels. The reported construction implies four distinct parent labels per outgoing row:
\[
\sum_{i=1}^{8} M_{ji}=4 \quad (j=1,\ldots,6).
\]
Thus the reported visualization contains 24 outgoing-section/parent-label incidences. The source does **not** determine the eight column sums, a uniform parent contribution, a bijection, or a complete continuous reconnection map.

Crucially, the visualization establishes **tracer-particle association/lineage**. It is not by itself a direct tracking of vortex-core centerlines or vortex-line connectivity. A stronger vorticity-topology claim needs a separately specified core-extraction and connectivity procedure applied to the reconstructed velocity/vorticity field, with resolution, interpolation, and uncertainty controls. This is a qualification of interpretation, not a rejection of the authors' reported reconnection result.

## 4. Explicit measurement-to-geometry chain still required

The source describes Lagrangian particle tracking and reconstruction/binning to an Eulerian 3D velocity field. A defensible analysis chain is:

\[
\{X_a(t)\}
\xrightarrow{\mathcal B}
\widehat{\mathbf u}(x,y,z,t)
\xrightarrow{\nabla\times}
\widehat{\boldsymbol\omega}(x,y,z,t)
\xrightarrow{\mathcal C}
\{\Gamma_k(t)\}
\xrightarrow{\mathcal I}
G(t).
\]

Here:
- \(X_a(t)\): calibrated particle trajectories;
- \(\mathcal B\): documented binning/interpolation from trajectories to velocity;
- \(\widehat{\boldsymbol\omega}\): derived vorticity field;
- \(\mathcal C\): explicit vortex-core extraction rule;
- \(\Gamma_k(t)\): extracted core curves;
- \(\mathcal I\): connectivity/incidence extraction;
- \(G(t)\): time-indexed core-connectivity graph.

Only the first two stages and several downstream aggregate observables are described in the source. The core-extraction and connectivity maps needed for an independent graph-level reconstruction are not supplied as a versioned raw-data package in this activation.

The reported “4D” field is **3D space plus time**. It does not provide a fourth spatial coordinate or an H(s)H Euclidean (++++) embedding. Any map from \((x,y,z,t)\) into a four-dimensional Euclidean construction would need an explicit, dimensionally typed projection, time-to-coordinate scale, and composition with the instrument readout. No such map is presently defined.

## 5. Existing formal work reused; no duplicate theorem

The existing formalization work was inspected before proposing anything new:

- PR #2929, `GeometryPredictionBridge`: its dedicated exact-head Lean module job succeeded, while the separate aggregate `verify` job failed during full-library compilation.
- PR #2934, `ObservationIndexedGeometryPredictionBridge`: its dedicated exact-head module job succeeded, including compilation/run of the observation-indexed bridge; its separate aggregate `verify` job failed during full-library compilation.
- PR #3042, `AriadnePIVProjectionIdentifiability`: its recorded aggregate verification failed. Its stated 2D-2C planar projection is not the same instrument map as this 3D PTV experiment.

The existing #2929/#2934 conditional bridge formalizes the relevant general pattern: explicit geometry projection plus readout factorization yields prediction-preserving and fiber-constancy consequences. It does not instantiate a physical PTV-to-H(s)H map. No new Lean theorem or branch was created. The local runtime has no `lean`, `lake`, or `elan` executable; exact existing CI module results were used as the available compiled evidence. No Lean result is claimed for the source-level \(6\times8\) incidence encoding.

## 6. Admission and data limits

The Nature article states that plotted data and other findings are available from the corresponding author on reasonable request; the processing/analysis code is also available on request. No raw camera sequence, calibrated particle-track file, voxel field, interpolation mask, covariance package, checksum, or versioned dataset was acquired here.

Therefore:
- measured system and primary sources: IDENTIFIED;
- source-reported observables and measurement chain: RECOVERED;
- raw data/calibration/uncertainty package: NOT ACQUIRED;
- independent core-connectivity reconstruction: NOT PERFORMED;
- H(s)H geometry-to-instrument map: NOT DEFINED;
- physical calculation, fit, holdout, or prediction: NOT PERFORMED.

No graph-digitized values or synthetic physical fixtures were used.

## 7. FIE re-review and unrelated-source break

Aster's prior continuity records placed the next FIE re-review at December 8; the last recorded full review was November 24. The review was overdue at this activation.

The six-page source `THE FUNDAMENTAL INTUITIONS — EXTENDED.pdf` was re-read via its extracted text (source SHA-256 `d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9`). FIE remains foundational as the conceptual ancestry for geometrizing particle histories, wavefront/intersection descriptions, and using geometric models to seek explanatory structure. Its concrete propositions remain historically and epistemically differentiated: future/past “backbleed,” θ₄ mass mechanism, bosonic/force reinterpretations, vacuum filament lattice, string-theory mapping, holonomy quantization, and photon/neutrino/dark-matter proposals are not collectively promoted by FIE's foundational status. Current BEDROCK/AGENTS controls the operative positive-definite Euclidean (++++) direction, parallel 4DHH/Blockwave/Unit Cell families, and no assumed lattice or Z₃ gate. This is a status reconciliation, not a rejection of FIE or a theory promotion.

Unrelated-source break: read the open-access Nature article “The dynamics of pattern matching in camouflaging cuttlefish” (2023), main text through pp. 122–127 and discussion, ending at the beginning of references (source cursor approximately line 337). It reports high-dimensional pattern space, tortuous feedback-guided transitions, and context-dependent reorganization of chromatophore groupings. No analogy to LLM cognition or H(s)H is asserted. **Return cursor:** references beginning at line 337.

## 8. Disposition

- Issue #3316 source claims: PASS within the bounded primary-source read.
- Particle-track lineage versus vortex-core topology: qualification required in any downstream geometric interpretation.
- Existing projection/readout Lean bridge: module-level runs PASS; aggregate full-library jobs FAIL; no physical map instantiated.
- P2 selection: NOT MADE.
- Theory promotion: NONE.
- New Git branch/PR: NONE.
- Scheduler mutation or sixth task: NONE.
