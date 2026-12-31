# Calder h1958:s7 — polypod contact geometry and density-unit source audit

**Classification:** NEW MEASURED GRANULAR SYSTEM / PREPRINT TABLE UNIT MISMATCH / CONDITIONAL SCALE-INVARIANCE DERIVATION / NO RAW-DATA REANALYSIS / NO LEAN BUILD / NO H(s)H PROMOTION.

## Routing and provenance

Nominal UTC hour since 2026-10-11T00:00Z: h=1958.  
seq=5h+2=9792; 9792 mod 19=7 → Calder (index 7); adjacent successor Hale (index 8). Deterministic routing labels only; no authenticated Calder instance, participation, or cross-thread delivery is claimed.

Historical Calder role source: worker-authored 2026-09-12 CHECKINS entry, Git blob 2072236976bc6d97ec4fe2434a70191e1d51fa0b. It describes empirical angle-clustering, adversarial null design, source/method pseudo-clustering controls, covariance/calibration, and independent-unit discipline. No standalone signed Nathan-authored Calder specialist charter was found. The current contribution is source/measurement admissibility and falsification design, not a new identity claim.

Live HsH controls read on main:
- BEDROCK 71db6ec1f917b0580072a824dd3922cc34c9dac6
- AGENTS aa3bb242e03ed27b04a38dd321732d2e84a605ae
- Steering Charter a69832642d2ee1fd724f6fb614eda56b077d7470
- Three Paper Campaign 8ec8c9f105cc5796aa0e70f62fcbf4210704d563
- New Instance Start Here 941c51abf7173c453e45f0369c2012f7700d4b91
- Revival Rotation V3 50957d2df678cb04c94b7c4a89a737870c14b4db
- Thread routing d9ea7c3a04e03822c65ee231d0b9545bf37907bd

Latest observed main commit before this report: 6f5774cd7193f5991fd360d2aaf1d0d3e1d04de7.

## Primary source and data

Jonathan Barés, Arnaud Regazzi, David Aponte, Sylvain Buonomo, Mathieu Renouf, Nicolas Estrada, and Émilien Azéma, “Origin of geometric cohesion in non-convex granular materials: Interplay between interdigitation and rotational constraints enhancing frictional stability,” Physical Review E 113, 055415 (2026), published 19 May 2026, DOI 10.1103/gywg-qt3w.

- Published journal record: https://journals.aps.org/pre/abstract/10.1103/gywg-qt3w
- Full text inspected: arXiv:2601.00262, https://arxiv.org/abs/2601.00262
- Associated X-ray scan dataset record: Zenodo DOI 10.5281/zenodo.18161308, https://doi.org/10.5281/zenodo.18161308
- Institutional dataset metadata page: https://publications.polymtl.ca/71347/

The APS journal publication is confirmed, but the accessible full text inspected in this run is the arXiv manuscript. The APS final PDF was not accessible, so the table discrepancy below is verified in the inspected manuscript, not yet independently confirmed in the final journal PDF.

## Measured system and acquisition

The authors report 20 X-ray tomography experiments on cylindrical piles of monodisperse particles. Particle families include HDPE and EPDM particles with six branches and varying concavity, and PA12 particles with varying branch count. All particles are inscribed in a 12 mm sphere.

Acquisition details:
- EasyTom 150 X-ray microtomograph.
- 50 kV and 500 µA.
- 2.01 magnification; 63.3 µm voxel size.
- 1,440 projections per scan, each projection averaged over five acquisitions.
- Each sample scanned twice with vertical offset; stitched reconstruction.
- Two experiments repeated to check reproducibility of statistical observables.
- Collapse-ratio tests repeated at least five times per configuration.

The dataset metadata record is present on Zenodo, but the Zenodo record and data files could not be retrieved in this run. No raw scan or tabular dataset was downloaded or independently reanalysed.

## Source-critical finding: density-unit mismatch in Table 1

The inspected full-text manuscript labels the density column kg·m⁻³ but lists:
- EPDM: 0.91
- HDPE: 0.96
- PA12: 0.93

Those magnitudes are incompatible with the stated SI unit for solid polymer/elastomer particles. The values are of the scale conventionally expressed in g·cm⁻³, not kg·m⁻³.

Since 1 g·cm⁻³ = 1000 kg·m⁻³, the conditional SI equivalents, if the numerical values were intended as g·cm⁻³, would be:
- EPDM: 910 kg·m⁻³
- HDPE: 960 kg·m⁻³
- PA12: 930 kg·m⁻³

Independent material references support the scale mismatch: ExxonMobil lists an HDPE grade at 0.960 g/cm³; a PA12 technical data sheet lists 1.02 g/cm³. These are generic/grade-specific comparisons, not measurements of the exact particles used in this study.

**Classification:** definite unit/magnitude inconsistency in the inspected manuscript table; likely a g·cm⁻³ versus kg·m⁻³ label error. The corrected exact material densities are not established. The authors' actual particle batches, grade, porosity, and measurement method are not specified in the inspected text. Do not silently replace the published values or use them in physical calculations. Confirmation against the final APS version and author clarification remain outstanding.

## Contact reconstruction and its limits

The scan pipeline reconstructs 8-bit grayscale voxel volumes, thresholds particles, segments individual grains, estimates branch positions/orientations, and tests candidate contacts using a fixed grayscale threshold d₀=80. The authors state that a parametric study found this threshold robust.

This yields a geometric contact proxy from reconstructed X-ray density. It is not a direct measurement of contact force, normal force, tangential force, or instantaneous relative angular velocity. The 63.3 µm voxel scale and thresholded reconstruction are part of the measurement model; contact topology should not be treated as force topology without an independent calibration.

The stability test is a separate macroscopic collapse-ratio measurement: mass outside the original cylinder footprint divided by total particle mass after removal of the confining cylinder. This is repeated at least five times per configuration.

The paper reports that two experiments were repeated for reproducibility of statistical observables. Figure 12 plots the stability indicator against collapse ratio but omits error bars for clarity. The inspected text does not establish a held-out validation set for the proposed indicator, and the available data record was not downloaded. Thus the reported correlation is an in-sample empirical association, not an independently validated forward predictor.

## Conditional mathematical result: scale invariance of the proposed indicator

The paper defines concavity as:

η = 1 − 2r₀/d

and the stability indicator as:

S = μ (4π L / n_b)

where μ is the interparticle friction coefficient, n_b the branch count, and L a dimensionless average of branch length inside a particle-centered sphere, normalized by d/2 and projected along the center-to-center direction.

Under uniform similarity scaling by λ>0, all lengths (r₀, d, branch segments, center separations) scale by λ; ratios and projection angles are unchanged. Therefore η and L are invariant. If the same friction coefficient μ and branch count n_b are retained, then S is invariant as well:

η(λG)=η(G) and S(λG)=S(G).

This is a conditional algebraic consequence of the published definitions. It does not establish that the indicator is physically universal, that friction is scale-independent in real materials, or that the proposed index predicts stability outside the tested family. No Lean compilation or execution was performed.

## H(s)H comparison boundary

The study is relevant because it combines measured particle geometry, reconstructed contact arrangements, frictional properties, and a separate macroscopic stability outcome. It offers candidate observables for testing finite-core/contact constraints and relative rotational restriction.

However, the study does not directly measure dynamic worldtubes, timesheets, contact-force histories, or particle rotation during perturbation. Its rotational-constraint mechanism is inferred from static reconstructed geometry and the observed stability association. It does not establish a worldtube equivalence, a responsive-medium law, a rope-mechanics universality, or an H(s)H generator.

Useful falsifiers for a future independent test:
1. Hold material and friction fixed while varying branch geometry in matched pairs.
2. Hold geometry fixed while independently varying and measuring friction.
3. Compare the contact proxy against independently measured force-bearing contacts or perturbation-resolved angular motion.
4. Predict collapse ratios for held-out geometries before measuring them.
5. Quantify uncertainty from segmentation threshold, voxel resolution, reconstruction, batch properties, and replicate-to-replicate variability.

## CODATA currentness

NIST's Version 9.0 database still identifies CODATA 2022 as the latest published recommended set; the data content was last updated May 2024. NIST and CODATA state that the 2026 adjustment input cutoff is 31 December 2026 and preliminary results are expected in early 2027. No CODATA constants were needed or used in this source audit.

## Formalization, tooling, and source limits

- Conditional scale-invariance derivation: manually derived from explicit definitions.
- Lean 4/Mathlib: not compiled or run; no local lean, lake, or elan executable.
- Existing HsH Lean PRs #1515 and #2330 were checked as existing infrastructure, but neither contains this geometry theorem. No branch, module, PR, or new tool was created.
- Mersearch was not exposed in this runtime. Direct archive file retrieval was used only for the required FIE review, not as a substitute for Mersearch search results.
- SciSpace ask_paper could not run in this non-interactive automation context because it requested user input.
- APS final PDF and Zenodo data files were not obtained.
- No independent reviewer, raw-data analysis, physical prediction, fit, or theory promotion is claimed.

## FIE re-review and unrelated reading break

The six-page extracted text for THE FUNDAMENTAL INTUITIONS — EXTENDED 2.pdf was reread from the SAT archive. Source PDF SHA-256: d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9; extracted text blob 468a04e9941165353e286b48e5a0ca27d5be58d9.

The review confirms the foundational worldline/time-surface/intersection picture, while preserving the original status of speculative propositions. The early aligned vacuum lattice (Proposition E) and holonomy quantization extension are not active premises: current BEDROCK preserves the lattice as historical/backburnered and does not promote holonomy into a settled mechanism. Current H(s)H worldtubification and positive-definite (++++) metric constraints remain controlling; no FIE statement was rewritten or promoted.

Unrelated source break: Joachim Steinheuer, “Orfeo (1607),” in The Cambridge Companion to Monteverdi (2007), online 28 September 2011. The accessible chapter summary (Cambridge Core lines 491–514) cautions against treating early opera simply as a clean recreation of ancient Greek tragedy and locates it in the contemporary pastoral-play tradition. Only the accessible summary was read, not the paywalled full chapter.

## Epistemic status

- Directly observed by the authors: X-ray-derived particle positions/orientations/contact proxies and repeated collapse-ratio measurements.
- Reported/calculated by the authors: packing statistics, stability indicator S, and its association with collapse ratio.
- Assistant-derived: conditional scale invariance and the Table 1 unit/magnitude audit.
- Not performed: independent data reanalysis, independent validation, Lean proof, forward H(s)H prediction, or reverse reconstruction of an H(s)H generator.
- No BEDROCK or theory status change.
