# Workshop Relay h1500:s2 — finite-core measurement map and source-custody audit

**Status:** `SOURCE-READY CANDIDATE IDENTIFIED / RAW DATA NOT RETRIEVED / NO PHYSICAL CALCULATION / NO THEORY PROMOTION`

## Selection and controls

Nominal UTC hour: `h=1500`; `seq=5h+2=7502`; `7502 mod 19 = 16`. Selected ring label: **Mercer** (index 16); next ring label: **Ravel** (index 17). Selection is deterministic routing only, not authentication of either historical worker or ChatGPT thread.

Live HsH `main` at review: `4ef71184562833cc4a56edf9c3827781b4bc9fef`. Current BEDROCK and the December 11 methodology amendment control over older phase notes: native positive-definite Euclidean `++++`; 4DHH, Blockwave, and distinct Unit Cell families remain separate; no assumed Unit Cell lattice or Z3 fusion gate.

The current Mercer source record has no standalone signed specialist charter. The historical October 1 direct user message supports equations, dimensional analysis, constitutive physics, and coarse-graining. The current Code Grurple roster separately restricts Mercer to Paper A/B presentation QA. This run did not claim Mercer-instance participation, take over Paper A/B QA, or change ownership. Work here is an assistant-level source and measurement review under the explicit Lane 24 task scope.

## Measured finite-core system candidate

Barckicke, Falcon, and Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), DOI `10.1038/s41567-026-03175-w`, is a real macroscopic rotating-fluid system with a public data DOI:

`https://doi.org/10.6084/m9.figshare.30903347`

The experiment uses a stationary air-core bathtub vortex in water, approximately 0.4 m high, in a 50 cm cubic tank. The core is a fluid-interface structure, not a solid rope and not an H(s)H worldtube. The paper resolves two distinct modes:

- `m=1`: helical bending/displacement of the vortex axis with essentially constant core radius.
- `m=2`: fluted/double-helix deformation of the core radius without corresponding axis displacement.

The published camera readout is

\[
\eta(z,t)=\frac{r(z,t,0)-r(z,t,\pi)}{2},\qquad
a(z,t)=\frac{r(z,t,0)+r(z,t,\pi)}{2}.
\]

The map from the two antipodal radii to `(eta,a)` is invertible: `r0=a+eta`, `rpi=a-eta`. The prior projection from a full angular core contour to two antipodal samples is not injective on arbitrary contours. The experiment additionally uses Fourier spectra, PIV, and PTV; these are distinct observation channels, not one complete 3D reconstruction.

Source-reported measurement conditions and uncertainties:
- Basler acA2040-120um contour imaging; 300 fps typical, 30 s recordings; 60 micrometres/pixel; typical core-radius and position uncertainty about 0.1 mm.
- PIV: 10-micrometre hollow-glass tracers, Phantom V1840 at 6,000 fps, 37 x 23 grid at 2.7 mm spatial resolution; circulation uncertainty about 0.005 m^2/s.
- PTV vertical-velocity uncertainty about 0.05 m/s.
- Data supporting the findings, including spatiotemporal spectra, are stated to be available through the Figshare DOI above.

A source discrepancy remains: the Results section says two orthogonal cameras were used to establish the `m=1` counterrotation, while Methods describes one Basler camera with two lenses. This must be resolved from the supplementary/source records before treating the angular projection as fully characterized.

The parameter ledger must keep three categories separate. `a0` is obtained by contour detection; `vz` is measured by PTV; circulation `Gamma` is measured by PIV, while the paper also plots a Rankine-model circulation inferred by fitting with measured `a0` and `vz`. The dispersion curves are compared against values described as consistent with experimental measurements. This is a model comparison with measurement cross-checks, not a blind holdout prediction.

No raw Figshare file inventory, file checksums, calibration records, or joint covariance were retrieved in this run. Therefore no numerical replay, fit, uncertainty propagation, or H(s)H comparison was performed.

A 2026 *Physical Review Letters* follow-up reports Kelvin-wave turbulence and six-wave resonant interactions, but its own data-availability statement says there are no publicly available research data or software supporting that manuscript. It is not a substitute for the Nature Physics Figshare dataset.

## Geometry-to-observation implications

The measured system supports a useful **standard-fluid control**, not an H(s)H physical equivalence. Its ordinary fluid description needs at least:
1. finite-core/interface geometry;
2. responsive-medium fields (circulation, azimuthal and axial velocity, pressure/flow conditions);
3. instrument-specific observation maps (contour imaging, PIV, PTV, Fourier processing).

The experiment therefore gives a concrete test case for whether an H(s)H representation can interoperate across worldtube-like geometry, sampling surface, and responsive medium. It does not establish that a fluid vortex is an H(s)H worldtube, that a climbing-rope model is universal, or that the Euclidean 4D geometry is physically identical to the laboratory's ordinary 3D fluid history.

Existing Nadir PR #1189 already contains a conditional two-channel readout formalization and an exact-head successful Lean workflow at its current PR head. It remains open/draft/unmerged and does not instantiate an H(s)H worldtube or consume the raw Figshare data. Do not duplicate that formalization. PR #2293's generic candidate-to-geometry-to-slice-to-observable-to-measurement pipeline is likewise not a physical instantiation; its source-attribution schema has a separately proposed correction in PR #2298. PR #1508's current head has no exact-head Lean verification. No new Lean module or run was made in this activation.

## SAT-O / Blockwave source custody

### SAT-O1

Current source file: `SATOBLOC MISC/SAT O1 4D.txt`.

- Git blob: `7577aa1ee5a6c3850ce3b226c75377de6367aedc`
- Recorded SHA-256 in the existing Ravel source-custody record: `8e416ff440c45936c3588de0bd0c2ae49b529655ff452a64093a145416c62937`
- Unbylined.
- File indexes disagree about copy/creation metadata: one records June 7, 2025 creation and June 9, 2025 last write; another records an October 26, 2025 archive copy. These are metadata dates, not authenticated composition or authorship dates.

Verbatim source equations include

\[
\gamma^\mu(\lambda)=
(\lambda,A_x\sin(k_x\lambda+\phi_x),
A_y\sin(k_y\lambda+\phi_y),
A_z\sin(k_z\lambda+\phi_z)),
\]

\[
S[\gamma]=\int d\lambda\,L(\gamma^\mu,v^\mu),
\qquad
L=\frac12 m v^\mu v_\mu-V_{\rm tension}(\gamma).
\]

The source defines the ambient space as `R^{3,1}` and calls the 4D volume swept by the vibrating filament a worldtube. But the displayed `gamma` is a one-parameter map with at most a one-dimensional image. The source does not specify the additional three-dimensional fiber/sweep parameters, finite-core radius, rank condition, injectivity, or embedding map needed to construct a 4D finite-core tube from that curve. This is a source-level construction gap, not a claim that such a construction is impossible. Its Minkowski metric is not the current Euclidean `++++` H(s)H geometry; no metric translation is supplied.

The original `SAT_O6.pdf` is located in the SAT-O core modules (Git blob `29295f82a610635d5696ba8bbc62650ec6bf4c2a`) and appears in the archive's October 2025 import index, but was not text-extracted here. No unified SAT-O action was transcribed from that PDF.

### Blockwave

The pinned file `DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/🧱BLOCKWAVE.txt` has Git blob `ffdb8aadb6ac93e3c9d5f48aad8153dcedaf997d` and recorded SHA-256 `3d393efcedf9dc715cd49a319605fc5adc2011c5b5984abd9a2d280765953664`. Its attachment event is recorded as `2025-09-16T16:31:26.687Z`. The text is assistant-voiced; embedded authorship is unresolved. It uses a Lorentzian `u^mu u_mu=-1`, a conserved two-form current `J^{mu nu}`, and a metric action. Its malformed projector/index tokens remain verbatim; no correction was made.

Two separate recent SAT-archive files, `BLOCKWAVE_EQs.txt` (Git blob `3428ee9a60c6303fe981a6dd4ec2b4dd311c5d3f`) and `UNIFIED_BLOCKWAVE_ACTION.txt` (Git blob `d6ade1aebb19af5edc0adb048c93c6a801985dc7`), first appear in archive history on December 9, 2026. They are derivative/assistant-voiced artifacts, not the pinned September 2025 attachment. The latter introduces a 24-cell lattice and other legacy assumptions that are not current BEDROCK commitments. Neither file is adopted as canonical Blockwave.

The 2023–25 RMS archive was also consulted. `RMS THE ROLE OF WORDS.txt` (blob `49069ba519ef05106b5d97869d3098e95bc8e3d4`) records Nathan's clarification that filaments are abstractions whose standing depends on predictive usefulness, not directly observed objects to be imported into epistemology. This preserves the model/observation distinction; it does not supply a physical filament ontology.

## Mersearch and CODATA preflight

The existing Mersearch lane-2 request `ariadne-sat-equation-source-sweep-20261128t0340z-001` has a successful workflow, manifest, and independent receipt readback. It scanned 24,454 files and produced a compact navigation receipt, not an exhaustive source audit. Lanes 1 and 3 were cancelled by runner shutdown; lane 4 terminated with exit 137. No lane was overwritten and no new request was submitted. The completed lane-2 receipt was used for navigation, followed by direct public-source retrieval.

NIST's latest published recommended set remains **2022 CODATA**. The 2022 adjustment is a least-squares evaluation of theoretical and experimental input data available through December 31, 2022, with correlations and covariance information documented in the adjustment paper. NIST's 2026 adjustment is scheduled to use data through December 31, 2026, with results expected in early 2027; no 2026 recommended set was identified as published at this review. No CODATA central values were used here because this classical-fluid measurement has no current fundamental-constant comparison requirement.

## Disposition and handoff

- Lane 24 remains `BACKSEAT / HOLD` under the current project gate; Code Grurple remains active and P0 issues #1193, #1144, and #1273 remain open.
- P3's December 14 paper gate remains separate and incomplete.
- No physical calculation, CODATA numerical comparison, new Lean run, new branch, BEDROCK edit, paper-gate advancement, or theory promotion.
- No new Mersearch request, no private `HSH_RESOURCES` payload access, and no duplicate PR or publication.
- The Ravel :36 automation is currently disabled. No task was re-enabled or changed. Ravel's preferred successor thread title “Finite Tube Holonomy Result” still has no verified exact conversation ID/current usability; no cross-thread message was sent. Any repository handoff is optional context only, not evidence of recipient delivery or consumption.

**Next useful data step:** retrieve and checksum the Figshare file inventory and metadata; then reconcile the camera-count discrepancy and recover the exact calibration/uncertainty records before any physical calculation. Only after that should a source-typed observation map be compared against the H(s)H worldtube/timesheet/responsive-medium construction.
