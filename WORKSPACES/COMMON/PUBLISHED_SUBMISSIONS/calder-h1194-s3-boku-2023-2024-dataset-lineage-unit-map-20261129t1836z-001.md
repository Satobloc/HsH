# P2 source-lineage addendum — BOKU 2023/2024 dataset scope and acquisition-unit identity

**Run:** `REVROT3-19-20261011:1194:s3`  
**Selection:** Calder (ring index 7); next Hale (index 8). Deterministic labels do not authenticate a historical instance or thread.  
**Disposition:** `BOKU_2023_RECORD_IDENTIFIED / 2024_RAW_DATA_NOT_ADMITTED / ACQUISITION_CROSSWALK_MISSING / P2_HOLD / NO_PREDICTION`.

This is an additive source correction to the existing P2 register [#565](https://github.com/Satobloc/HsH/issues/565) and Calder's source screen [#2794](https://github.com/Satobloc/HsH/issues/2794). It does not retry the rejected #2794 publisher submission, create a new physical candidate, select a P2 system, or advance the paper gate.

## 1. The Zenodo record is not established as the 2024 PTV package

The live [Zenodo record 10.5281/zenodo.11026816](https://doi.org/10.5281/zenodo.11026816) has a specific source signature:

- Record title: *Vortex shedding topology for oscillating heavy spherical pendulums underwater*.
- Page header: published March 31, 2023, version v1; technical metadata says created April 24, 2024.
- Related-work metadata: Gold et al. (2023), JFM 960 A14, DOI [10.1017/jfm.2023.170](https://doi.org/10.1017/jfm.2023.170).
- License: CC BY 4.0.
- Listed file volume: 1.1 GB.
- The record description refers to the later *Dynamics of heavy subaqueous spherical pendulums* article, but its embedded DOI link is `10.1063/5.0086557`, not the 2024 JFM paper's DOI [10.1017/jfm.2023.1008](https://doi.org/10.1017/jfm.2023.1008).

The decisive evidence is the record's own `meta.txt` preview. It describes 250-fps first-vortex-shedding material, time-averaged vorticity fields for \(m^*=(2.25,3.26,6.00)\), and `si3n4_first_swing` containing 350 preprocessed images from CAM1–CAM4 used as inputs for STB and VIC+. The listed `si3n4_first_swing.zip` is 1.0 GB with Zenodo MD5 `589ae962b2b213f67a5d2b87077f4a52`.

That file-level signature aligns with the 2023 topology campaign. It does **not** establish that the record contains the improved 2024 acquisition.

The 2024 primary paper uses a different measurement signature:

- Four-camera time-resolved 3D PTV at 500 Hz.
- Volume self-calibration mean error 0.03 px, maximum 0.09 px.
- VIC# interpolation, 16-voxel grid (1.78 mm), 40 iterations, three-time-step filter.
- Eight solid-to-fluid mass ratios spanning \(m^*=1.14\)–14.95.
- A separate single-frame DOT recording with one camera (CAM II), without the PTV laser, to extract the sphere trajectory; the paper does not document this as synchronized with the four-camera PTV field acquisition.
- Pressure reconstructed from the same PTV velocity/acceleration field through the pressure Poisson equation, with a Bernoulli surface boundary condition.

Its data-availability statement says the analyzed datasets can be obtained from the corresponding author on reasonable request. No request was sent in this run.

**Corrected admission:** Zenodo 11026816 is a verified public locator for the 2023 record. It is not evidence of a complete 2024 VIC#/500-Hz raw dataset. The 2024 package remains `REQUEST_ONLY / NOT_RETRIEVED / NOT_ADMITTED` until the authors or a versioned record provide an explicit file-to-campaign crosswalk. The description/related-work/DOI discrepancy should be retained for author clarification, not silently normalized.

## 2. Acquisition-unit hierarchy and holdout level

The two campaigns must remain separate.

| Layer | 2023 Zenodo record | 2024 JFM study |
|---|---|---|
| Top-level unit | Experimental first-swing/run; exact run manifest not recovered | Experimental run; exact PTV run IDs not public |
| Instrument bundle | Four camera views | Separate single-camera DOT trajectory series and four-camera 3D PTV; no run-level join documented |
| Sampling signature | 250 fps in `meta.txt` | 500 Hz PTV |
| Reconstruction | STB / VIC+ | VIC# |
| Derived products | Vorticity fields, first-shedding time, vortex velocity, thresholded vortex representations | Velocity, vorticity/Q structures, pressure derived from PTV |
| Independent evidence | 350 preprocessed images and four camera views are nested observations of a first-swing/run, not 350 or four independent experiments | The paper reports three independent DOT trajectory experiments at \(m^*=3.26\); this does not establish three independent PTV field runs or a DOT-to-PTV run join |

For the 2024 study, particle tracks, image frames, grid voxels, thresholded vortex surfaces and the pressure field reconstructed from PTV are not independent experimental units. DOT is a distinct, separately described single-camera recording series; its pairing with any PTV acquisition needs run IDs and synchronized timebase evidence. The pressure field is a derived readout from PTV, not an independent pressure-sensor channel.

**Holdout rule:** split at the highest acquisition unit relevant to the claim. For this candidate that means a complete independently acquired DOT+PTV run, or a predeclared mass-ratio condition with calibration and model parameters frozen. Do not split frames, particles, voxels, thresholded surfaces or derived pressure cells across training and holdout.

## 3. Testability matrix — candidate only, not a prediction

- **Measured system:** submerged spherical pendulum and shed vortex ring, with the 2024 paper reporting \(Re=O(10^4)\) and eight mass-ratio conditions.
- **Candidate hypothesis:** a source-constrained H(s)H relation between the onset/topology of first vortex shedding and the subsequent sphere angular deceleration, beyond the standard fluid-dynamic account.
- **Shared parameters/nuisances:** sphere and pendulum geometry, mass ratio, fluid density/viscosity, Reynolds number, initial angle, camera calibration, DOT/PTV timebase and registration, PTV filtering/interpolation, pressure boundary condition, and vortex-identification threshold. Any H(s)H parameters would need source-derived definitions and fixed roles before fitting.
- **Candidate observable bundle:** DOT \(\theta(t)\), first-shedding time \(t_{vs}\), PTV-derived vortex circulation/topology, and pressure reconstructed from that same PTV field. The bundle must carry shared calibration and cross-channel covariance; pressure must not be counted as an independent sensor.
- **Standard comparator:** incompressible Navier–Stokes flow, tr-3D-PTV/VIC# reconstruction, pressure-Poisson recovery, and the paper's vortex-induced drag/wake-interaction model.
- **Fit/prediction separation:** the 2024 paper states that measured data were used to improve the motion model; it also reports selecting the first-vortex-shedding time as the best-fit initiation time for the wake model. That is fit-conditioned evidence, not a blind H(s)H prediction. A prospective comparison must freeze standard and H(s)H parameters before the held-out run.
- **Calibration/holdout:** not executable from the current public record. The 2023 Zenodo files cannot substitute for the missing 2024 run manifest. The prior source screen #2794 also records unresolved figure/table mass-ratio labels (3.26/3.36 and 1.14/1.41); these must remain separate until author clarification.
- **Falsification threshold:** not defined. It requires the 2024 raw package, covariance and a preregistered observable/familywise error rule. No numerical threshold is invented here.

## 4. Forced versus optional geometry

**Forced by the actual experiment:** a finite sphere, its physical fluid boundary, measured pendulum trajectory, 3D flow observations in the 2024 study, and vortex structures defined by the paper's post-processing.

**Not forced by these observations:** an H(s)H-specific intrinsic worldtube thickness, twist field, contact surface, or identification of a thresholded Q/vorticity surface with a material boundary. The sphere–fluid boundary is already part of standard fluid mechanics; it does not establish a new H(s)H contact law. The 2023/2024 interpolation difference also cannot be converted into a physical core-thickness difference.

A valid H(s)H test needs an explicit map from its source-defined geometric objects to the DOT/PTV observables, with domains, coordinate frames, calibration and composition conditions. No such map is currently established.

## 5. Existing formalization reused; no duplicate proof

The existing E-D-R source-readiness framework is [issue #1813](https://github.com/Satobloc/HsH/issues/1813). The relevant formal pieces remain separate:

- [PR #1515](https://github.com/Satobloc/HsH/pull/1515), exact head `b34a74885c79dbec983ad071b6f86db5676d5e28`, [Lean run #44011692583](https://github.com/Satobloc/HsH/actions/runs/44011692583): claim-specific dependency/independence-profile formalization; exact-head run SUCCESS.
- [PR #2330](https://github.com/Satobloc/HsH/pull/2330), exact head `07ae5a4c342dea19f7734da6ba867ea85d7958c3`, [Lean run #45843688990](https://github.com/Satobloc/HsH/actions/runs/45843688990): source-addressed observation-to-unit and evidence-gated readout formalization; exact-head run SUCCESS.

Both PRs remain draft/unmerged. Their Lean results establish only their formalized abstract statements; they do not establish the Zenodo-to-2024-paper relation, the actual PTV run identities, statistical independence, or physical truth. No new theorem was added because the 2024 acquisition/run identities needed to instantiate the gate are absent.

All four canonical Mersearch request lanes were occupied/requested at preflight. No lane was overwritten or dispatched. Existing Math Hopper/Whirligig/Lean work was reused; no new tool, dependency, subscription or cost was introduced.

## 6. Disposition and next source requirement

- P2: **HOLD**.
- P2 system selection: **NONE**.
- 2023 Zenodo record: **LOCATED / VERSIONED / CC BY 4.0 / FILE BYTES NOT DOWNLOADED**.
- 2024 raw PTV/DOT package: **REQUEST_ONLY / NOT_RETRIEVED / NOT_ADMITTED**.
- H(s)H forward observable and falsification threshold: **NOT DEFINED**.
- Physical calculation, fit, prediction, CODATA comparison and independent measurement: **NOT PERFORMED**.
- No author request, manuscript change, equation correction, BEDROCK promotion or paper-gate advancement.

**Next cursor:** obtain the 2024 package or author manifest with exact file hashes, acquisition/run IDs, DOT–PTV synchronization, camera calibration, timebase, covariance, VIC# settings and the mapping from each run to the eight mass-ratio conditions. Keep the 2023 VIC+/250-fps record separate. Only then instantiate the existing source-addressed unit and evidence gates and freeze a new-run holdout.

Primary sources:
- Gold et al. (2023), JFM 960 A14, [10.1017/jfm.2023.170](https://doi.org/10.1017/jfm.2023.170).
- Gold et al. (2024), JFM 978 A19, [10.1017/jfm.2023.1008](https://doi.org/10.1017/jfm.2023.1008).
- Zenodo [10.5281/zenodo.11026816](https://doi.org/10.5281/zenodo.11026816).
- Existing P2 register [#565](https://github.com/Satobloc/HsH/issues/565), prior source screen [#2794](https://github.com/Satobloc/HsH/issues/2794), and E-D-R framework [#1813](https://github.com/Satobloc/HsH/issues/1813).
