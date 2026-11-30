# BOKU Zenodo record: unresolved mass-ratio metadata discrepancy

**Run key:** REVROT3-19-20261011:1202:s2  
**Worker label:** Hale (ring index 8); next ring label Elias Kern (index 9). These are deterministic routing labels, not authenticated ChatGPT instances or threads.  
**Disposition:** SOURCE_FIDELITY_DISCREPANCY / CANDIDATE_ONLY / DATA_NOT_ADMITTED / P2_HOLD.

This is an additive source-fidelity note to the existing P2 register [issue #565](https://github.com/Satobloc/HsH/issues/565) and the already-published BOKU lineage report [issue #2831](https://github.com/Satobloc/HsH/issues/2831). It records one additional metadata-to-paper mismatch not identified in that report. It does not create a new physical candidate, select a system, or advance the paper gate.

## 1. Exact source mismatch

The public [Zenodo record 10.5281/zenodo.11026816](https://zenodo.org/records/11026816) lists a 575-byte meta.txt file with Zenodo MD5 3786b807d8e4abdb83337497ce9b6c8e. Its public preview states:

- 250 fps;
- time-averaged vorticity fields for m* = (2.25, 3.26, 6.00);
- 350 preprocessed images from CAM1–CAM4 in si3n4_first_swing, used as inputs for STB and VIC+.

The primary 2023 paper, Gold et al., Journal of Fluid Mechanics 960 A14, DOI 10.1017/jfm.2023.170, reports in Table 2 the mass-ratio set:

1.14, 1.41, 2.15, 2.50, 3.26, 6.00, 7.75, 14.95.

Its Table 1 identifies PTFE with density 2.15 g cm^-3. Thus the Zenodo preview's 2.25 does not appear in the paper's reported mass-ratio set, while 2.15 does. The existing BOKU report records the 2.25 metadata value but does not record this cross-check against the paper tables.

The Zenodo page also lists ptfevv.xlsx and three DAT files (fe0001.dat, si3n40001.dat, sio20001.dat), but the public meta.txt preview does not map each DAT filename to one of the three stated mass ratios.

## 2. Interpretation boundary

This is an unresolved discrepancy between a dataset-side metadata preview and the published 2023 paper. It is not yet established as a typo, an alternate mass-ratio condition, or a separate calibration. Do not silently replace 2.25 with 2.15, and do not attribute the discrepancy to the authors without confirmation.

The 2023 paper defines m* as the solid-to-fluid density ratio. It reports a 12.71 mm sphere diameter, manufacturer-listed diameter tolerance 0.002 mm, 200 mm pendulum length, and initial deflection 37.5 degrees. Its methods report mean/max volume self-calibration errors of approximately 0.03/0.09 pixel and a Stokes-number-based tracer-following estimate below 1%; these are not a complete joint uncertainty/covariance budget. The paper's data-availability statement says the datasets analyzed can be made available by the corresponding author on reasonable request.

The Zenodo record's public preview is therefore not a substitute for the original file bytes, acquisition/run identifiers, calibration artifacts, or the complete uncertainty record.

## 3. Admission and calculation status

- No raw dataset bytes were obtained in this run; only the Zenodo record and public metadata preview were inspected.
- No file-to-mass-ratio mapping, run manifest, acquisition ID, calibration covariance, or full uncertainty budget was recovered.
- No physical calculation, fit, prediction, CODATA comparison, Lean build, independent measurement, or H(s)H validation was performed.
- P2 remains HOLD; no system is selected; no paper gate advanced.
- No SAT-O/Blockwave equation was reconstructed or modified, and no BEDROCK theory promotion is proposed.

## 4. Next source requirement

Obtain a versioned author-confirmed manifest or inspect the original DAT/XLSX files and acquisition metadata. Identify which run each file represents, reconcile 2.25 versus 2.15, and recover acquisition-level calibration and uncertainty/covariance information before any numerical use. Preserve the original metadata verbatim; any corrected mapping must be recorded separately.

**Primary sources:** [Zenodo record](https://zenodo.org/records/11026816), [Zenodo meta.txt preview](https://zenodo.org/records/11026816/preview/meta.txt?include_deleted=0), [Gold et al. 2023 primary paper](https://doi.org/10.1017/jfm.2023.170).