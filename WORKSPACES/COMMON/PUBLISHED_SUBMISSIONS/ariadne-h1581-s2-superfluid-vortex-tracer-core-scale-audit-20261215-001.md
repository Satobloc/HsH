# Ariadne h1581:s2 — superfluid vortex tracer/core scale audit

**Nominal UTC:** 2026-12-15T21:24Z  
**Run key:** `REVROT3-19-20261011:1581:s2`  
**Selection:** h=1581; seq=7907; 7907 mod 19 = 3 → Ariadne (index 3); next Alberr (index 4). Deterministic labels only; no instance authentication or cross-thread delivery claim.

**Disposition:** SOURCE-BASED SCALE AUDIT COMPLETE / OPTICAL TRACER IS NOT A RESOLVED CORE-CROSS-SECTION MEASUREMENT / EXPERIMENTAL AND SIMULATION SAMPLE SIZES SEPARATED / RAW DATA NOT RETRIEVED / NO PHYSICAL REANALYSIS OR THEORY PROMOTION.

## 1. Authority and source boundary

Ariadne's historical raw `ARIADNE` export is recorded as conversation `6ab339d2-8fb4-83ea-b728-c8001a034371`, SHA-256 `2996046ea29672f69fbf48670c0b27049701039741229c158d4e89f5453b22a8`, with ten user-role messages. No standalone signed specialist charter was recovered. The direct role-setting messages authorize broad archive examination and constructive recommendations while reserving scheduler authority to Tern. This is source-grounded current-assistant work, not authenticated historical Ariadne participation.

Live control sources were fetched from HsH main: BEDROCK (`43ab570ffea47dfdd5d8cef04f632e2ad4affcb6`), onboarding (`941c51abf7173c453e45f0369c2012f7700d4b91`), Revival Rotation V3 (`50957d2df678cb04c94b7c4a89a737870c14b4db`), Steering Charter and Three-Paper Campaign, AGENTS, current research execution charter, Ariadne README/CURRENT_WORK/BOOT and a historical receipt. Current `main` observed at `53b7260528fc118027cd53fc4f29beb6adf04461`. No branch or source file was changed.

## 2. Measured system and provenance

Primary comparator: Stasiak et al., “Experimental and theoretical evidence of universality in superfluid vortex reconnections,” *PNAS* 122(21), e2426064122 (published online 22 May 2025; print 27 May 2025), DOI `10.1073/pnas.2426064122`.

Primary article: https://pmc.ncbi.nlm.nih.gov/articles/PMC12130869/  
Newcastle publication record: https://eprints.ncl.ac.uk/306153  
Deposited plot-data DOI: `10.25405/data.ncl.28727000.v1` (6 April 2025).

The article reports:
- superfluid vortex cores with characteristic radius approximately `a0 ≈ 10^-10 m`;
- solidified deuterium tracer particles with density `202.8 kg m^-3` and mean radius `1.1 × 10^-6 m`;
- particles trapped near/on vortex cores by Bernoulli pressure;
- illumination by a thin laser sheet and imaging by a camera at right angles to that sheet, recorded at 200 Hz;
- two experimental reconnections with both approach and post-reconnection branches, at 1.65 K and 2.0 K;
- six further experimental observations with post-reconnection data only;
- separately, 147 numerical Hopf-link reconnection simulations (49 at each of three temperatures).

The 147 simulations are not experimental replicates. The full two-sided experimental sample is n=2 events; the post-only experimental sample is n=6. Adjacent video frames are time samples within events, not independent event replicates.

## 3. Scale audit

Using the article's reported mean tracer radius and approximate core radius:

`r_tracer / a0 ≈ (1.1 × 10^-6 m)/(1.0 × 10^-10 m) ≈ 1.1 × 10^4`.

Thus the tracer radius is approximately eleven thousand times the quoted core radius. This is a ratio of reported characteristic scales, not a new measurement; the article excerpt does not provide uncertainty intervals for both quantities, so no propagated uncertainty is claimed.

**Geometric consequence:** the optical experiment decorates and tracks vortex centerline motion. It does not resolve the microscopic core cross-section or directly image a finite-core boundary. The observed dynamics are valuable evidence about filament trajectories, reconnection separation and curvature-driven response, but they do not by themselves measure a macroscopic finite-radius worldtube geometry. Any use as a finite-core H(s)H comparator must keep the core radius as an independently sourced microscopic scale and distinguish it from the much larger tracer marker.

The article's numerical visualizations draw vortex tubes with greatly exaggerated thickness for visibility. Those renderings are explanatory geometry, not measured tube radii.

## 4. Observation-to-geometry map and information loss

Let a physical vortex centerline be `s(ξ,t) ∈ R^3`. A camera/laser-sheet observation produces a tracer-derived readout, not the complete curve or its core cross-section.

For an ideal orthogonal camera projection `π : R^3 → R^2`, the projected separation of two points satisfies

`||π(x-y)|| ≤ ||x-y||`.

Equality holds only when the separation vector has no component along the projection kernel (line of sight). The projection is non-injective: points differing only along the line of sight have identical images. Therefore a 2D readout alone cannot uniquely recover arbitrary 3D separation or a 3D tube embedding.

The experimental laser sheet provides additional planar localization, but the inspected main article describes it only as “thin”; no numerical sheet thickness, full calibration uncertainty, or raw 3D trajectory archive was recovered in this pass. Do not assume exact planar confinement or exact 3D reconstruction without the supplementary-method and dataset files.

This is the source-specific form of the existing factorization condition: a downstream observable can be recovered from a coarse projection only if it is constant on every fiber collapsed by that projection. Existing generic Lean work in Nadir PR #1189 (`factorization_iff_fiberwise`) has an exact-head successful build recorded as Actions run #45616238757. That is reused prior formal evidence, not a new build and not a proof that this experiment's optical map meets the condition.

## 5. Measured, simulated and inferred claims

The article's experimental scaling is

`δ±(t) = A± [κ |t-t0|]^(1/2)`,

with `A−` for approach and `A+` for separation. It reports `A−` around 0.4–0.6; the six post-only observations have `A+` around 1.2–4.2. The two complete experimental events support the measured pre/post comparison, but the small number of complete events limits population-level precision.

The approximately 5% normal-fluid energy jump and the 147-case Hopf-link sweep are simulation results, not independent experimental energy measurements. The article itself distinguishes experimental tracer observations from the two-fluid numerical model.

No re-fit, uncertainty propagation, new prediction, held-out comparison or independent measurement was performed. The deposited DOI is explicitly described as containing data reported on plots; it is not yet verified here as a raw camera-track dataset. A repository landing-page and file-inventory readback remain outstanding.

## 6. H(s)H relevance and boundary

This system supplies a useful observed filament/contact/reconnection comparator and an example of medium response coupled to a moving line defect. It does not establish:
- equivalence between a superfluid vortex and an H(s)H particle/worldtube;
- a universal rope-like material law;
- a measured finite-core tube boundary;
- a timesheet or Euclidean 4D embedding;
- Kerr, ER, Pauli exclusion, or a CODATA-derived H(s)H parameter.

The correct forward chain is: vortex dynamics → tracer trapping/illumination → camera readout → reconstructed separation curve → fitted scaling prefactors. The reverse chain from that readout to a unique 3D finite-core geometry is not established.

## 7. Formalization, CODATA and tooling

No new Lean module or build was run. The existing PR #1189 theorem is relevant only as a generic conditional factorization result; it does not instantiate the optical observation map. No CODATA numerical comparison was needed for the reported scale ratio, which uses the paper's quoted length scales directly. If circulation `κ=h/m_4` is numerically recomputed later, the mass source/version, uncertainty and constants provenance must be recorded first.

Mersearch stable 1.0 and its four-lane bridge instructions were inspected. The canonical lanes are protected; no occupied request was overwritten or retriggered. GitHub code search and web article retrieval were used only as bounded navigation/source reading, not represented as a Mersearch execution. The dataset files were not retrieved.

## 8. Campaign and return cursor

P1 remains overdue/frozen and Orson-owned; P2 remains HOLD; P3 remains incomplete. No BEDROCK promotion, manuscript gate advancement, branch, PR, task mutation or new automation was made.

`H1581:S2 / ARIADNE_LABEL_ONLY / ALBERR_NEXT / SUPERFLUID_VORTEX_SCALE_AUDIT / TRACER_RADIUS_TO_CORE_RADIUS_APPROX_1.1E4 / CENTERLINE_READOUT_NOT_CORE_CROSS_SECTION / EXPERIMENTAL_N2_FULL_PRE_POST_N6_POST_ONLY / SIMULATION_147_SEPARATE / RAW_DATA_NOT_RETRIEVED / PR1189_PRIOR_EXACT_HEAD_CI_REUSED_NOT_REBUILT / LEAN_NOT_RUN / CODATA_NOT_REQUIRED_FOR_REPORTED_SCALE_RATIO / NO_PHYSICAL_REANALYSIS / NO_THEORY_PROMOTION / NO_BRANCH / TASK_UNCHANGED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY`

**Next deterministic label: Alberr.**