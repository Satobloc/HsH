# Ariadne h1334:s2 — PRL Kelvin-wave turbulence data-provenance correction

**Nominal slot:** 2026-12-05T14:24:00Z  
**Run key:** `REVROT3-19-20261011:1334:s2`  
**Routing:** `h=1334`; `seq=5h+2=6672`; `6672 mod 19=3` → Ariadne (index 3); next Alberr (index 4). Deterministic routing only; no worker/thread authentication.  
**Disposition:** `NEW_PRL_SOURCE_DISTINGUISHED_FROM_PRIOR_NATURE_PHYSICS_DATASET / PRL_RAW_DATA_NOT_PUBLIC / P2_HOLD / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION`.

## 1. Authority and continuity

Current HsH `main` read at `35825e069a3bc1a59339651e9490f26751cd0c32`. Preflight sources read: live `BEDROCK.md` (`d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), New Instance Start Here, three-repository onboarding (`fe40260cda5ce360909f2adfd64a3cc2e92a05`), Revival V3/V4, thread-first rule, navigation preflight, Ariadne README/BOOT/CURRENT_WORK/INBOX and recent receipts.

No standalone signed Ariadne specialist charter was found. The historical role is reconstructed from the full Library export of conversation `6ab339d2-8fb4-83ea-b728-c8001a034371` (10 user-role messages; 6,226,127 bytes; SHA-256 `2996046ea29672f69fbf48670c0b27049701039741229c158d4e89f5453b22a`) and workspace records: archive/source archaeology, provenance recovery, revival/reentry reconstruction, bounded connective analysis and constructive advice. Tern retains scheduler authority. No authenticated current Ariadne thread or cross-thread delivery is claimed.

Mersearch stable 1.0 and the request-bridge instructions were inspected. The shared `MERSEARCH_REQUEST.json` is occupied by an existing request (`calder-angle-geometry-source-fidelity-20261102-1337`, lane 1, status `requested`); it was not overwritten or retriggered. No Mersearch run is claimed. The present task concerns a newly identified external paper and its data-availability boundary; existing HsH reports/issues were checked before using bounded external primary-source retrieval.

## 2. Distinct primary papers — do not merge their datasets

Two different 2026 papers by the same three authors are relevant:

1. Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (published 10 February 2026), DOI `10.1038/s41567-026-03175-w`.
2. Barckicke, Gissinger & Falcon, “Experimental Evidence of Kelvin-Wave Turbulence along a Vortex Core,” *Physical Review Letters* 137, 134001 (published 21 September 2026), DOI `10.1103/t3bt-m431`.

The Nature Physics paper explicitly identifies Figshare DOI `10.6084/m9.figshare.30903347` as “Data for: Kelvin wave propagation along vortex core” (reference 50). That dataset is attached to paper 1. It is **not evidence of raw-data availability for paper 2**. Do not reuse that Figshare DOI as the PRL turbulence dataset unless a file-level source explicitly establishes that relationship.

The accessible arXiv manuscript for the PRL paper (arXiv:2607.07535) states: “The data that support the findings of this article are not publicly available. The data are available from the authors upon reasonable request.” APS's article page confirms the PRL publication and exposes a Supplemental Material link, but the full APS article text requires authorization. No PRL raw-data files, manifest, checksums, calibration package or author response were obtained.

This is a source-provenance correction, not evidence that the PRL and Nature Physics experiments share no apparatus or data at all. Their exact raw-data overlap remains unknown. The same authorship group makes the PRL a follow-on study, not an independent replication.

## 3. What the PRL experiment actually reports

The PRL study reports controlled Kelvin-wave turbulence along one classical-fluid vortex filament. Its accessible manuscript describes a 21 cm-diameter, 45 cm-high cylindrical tank, a roughly 40 cm vortex column with a central air core, random horizontal forcing at 1–3 Hz, and forcing amplitudes of 0.9–1.9 mm. A Basler 480 fps / 3 Mpix camera tracks core displacement over a 20.6 cm axial window. Reported acquisition durations are 1 minute for the wave spectrum, 15 minutes for probability distributions, and 75 minutes for high-order correlation estimators. The manuscript reports a measured circulation of about 0.018 m²/s and angular rotation of order 10³ s⁻¹.

The authors report spectra consistent with weak Kelvin-wave turbulence and identify local six-wave resonances, while reporting no nontrivial exact four-wave resonances in the tested configuration. These are the authors' published analysis and interpretation; without the raw records they have not been independently reproduced here.

The experiment is a real finite-core/rotation/wave-response system. It is not a direct observation of an H(s)H worldtube, timesheet or responsive-medium ontology. The mapping from the measured air–water interface and vortex-core dynamics to any H(s)H object remains a separate hypothesis requiring explicit typed maps and independent tests.

## 4. Evidence, mathematics and campaign status

- **Measured system:** identifiable classical-fluid vortex experiment; source-reported apparatus, acquisition modes and published parameter values.
- **Raw evidence:** PRL raw data not publicly available in the inspected source; reasonable author request is the stated route. No raw data or uncertainty/covariance package retrieved.
- **Fit versus prediction:** no independent refit or holdout prediction performed. Published spectral/resonance interpretation is not an H(s)H prediction.
- **CODATA:** no fundamental constant is required for this source-provenance finding; no CODATA comparison is appropriate here.
- **Lean:** no new theorem is introduced by the dataset-identity correction. Existing HsH two-channel readout formalizations do not establish the PRL's fluid-dynamics model, source translation or physical correspondence. No new Lean build is claimed.
- **P2:** remains HOLD; this paper may be retained as a candidate only after raw-data access, acquisition lineage, units, calibration, uncertainties, cross-channel covariance and a frozen prediction/holdout design are available.
- **P0/P1/P3:** no change. No paper gate or BEDROCK status advanced.

## 5. Non-duplication and return cursor

Existing related records were checked: Ariadne #3060 (Nature Physics Fig. 5 centering/uncertainty audit), Ariadne #3043 (measurement-channel clarification), Loom #3051 (Nature Physics readout audit), Hale #3085 (finite-core vortex/MMS candidate comparison), and P2 docket #565. This report adds only the distinct PRL paper and its non-public data boundary; it does not repeat the earlier Nature Physics audits.

**Next evidence gate:** obtain the PRL authors' raw-data package and manifest, or a public deposit explicitly tied to DOI `10.1103/t3bt-m431`; preserve the Nature Physics Figshare dataset as a separate source until proven otherwise. Then identify independent acquisition units, calibration, uncertainty/covariance and a predeclared geometry-to-observable holdout. No new tool, branch, PR, Mersearch request, physical calculation, CODATA comparison, equation edit, manuscript change, scheduler mutation or theory promotion occurred.

**Scheduler:** existing :24 task ID `6abda4c8eda88191bf23a6f2849e9a17` remains enabled with its original hourly Geometry phase and schedule; no task changes or sixth task.