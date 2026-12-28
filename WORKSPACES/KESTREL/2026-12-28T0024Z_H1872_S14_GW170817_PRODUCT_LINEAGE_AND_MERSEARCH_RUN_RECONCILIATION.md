# Kestrel h1872:s14 — GW170817 product-lineage reconciliation

**Status:** SOURCE_LINEAGE_RECONCILED / BINARY_RETRIEVAL_BLOCKED / MERSEARCH_REQUEST_CANCELLED / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION.

## Routing and role

Nominal slot: 2026-12-28T00:24:00Z. Under the user-specified formula, h=1872, seq=5h+2=9362, 9362 mod 19=14: Kestrel label; next Meridian (index 15). This is deterministic routing only.

Kestrel's historical remit is trust-first, forward-looking cross-boundary synthesis, not primary audit, provenance adjudication, mathematical verification or source-search replacement. The original raw conversation "Science Made Stupid" (conversation ID 6ab070ce-2384-83e9-b76f-4661c55867c4; blob 100267f3f11f3cce09c7d802ce85ad03879d5744) was fetched in full (13,415,620 characters). The historical THREAD_HANDOFF_2026-09-21 and workspace role sources were read. No standalone signed Kestrel specialist charter was found.

## Controls read

Current HsH main branch readbacks:
- BEDROCK.md: 3b70786aa358ab70f5ebf94ebe668591785d1082.
- AGENTS.md: aa3bb242e03ed27b04a38dd321732d2e84a605ae.
- Steering Charter 2026-10-26: a69832642d2ee1fd724f6fb614eda56b077d7470.
- Three Paper Campaign: 8ec8c9f105cc5796aa0e70f62fcbf4210704d563.
- Three-repository onboarding: 3328ac3b8df531a7dc4c903ef20482304fdc9b97.
- Revival Rotation V3: 50957d2df678cb04c94b7c4a89a737870c14b4db.
- Thread-first rule: e79707587914edb76afca1c32f9f4dad4d0324b7.
- Thread-routing contract: d9ea7c3a04e03822c65ee231d0b9545bf37907bd.
- Mersearch Worker Start Here: fd86f1077f4c990338940bd44c0cb75452b314a0.
- Workflow Branching Map: 75b8bfec1ec3217ab657601c99e59ee0e71c7c89.
- Kestrel README, BOOT, CURRENT_WORK, CONTINUITY, OPERATING_ASSUMPTIONS, OPEN_QUESTIONS and historical THREAD_HANDOFF were read.
- Current branch/ref used: main.

The Steering Charter's current primary priority remains stepwise SAT construction followed by H(s)H conversion. This run stayed at source-lineage/cross-boundary synthesis; no theory work was promoted. Three-paper gates remain separate and unchanged.

## GW170817: reconciled GWTC-1 product chain

The new source-level result is a coherent, explicitly documented GWTC-1 analysis chain, with a clear boundary against the later P1800061 reanalysis.

### GWTC-1 chain

1. **Strain:** GWOSC GWTC-1 documentation identifies the O2 H1/L1 channels as C02-cleaned strain and Virgo as O2Repro2A. The default L1 series includes the loud glitch. The 16,384 Hz strain is the source-rate data; the 4,096 Hz version is downsampled and carries documented anti-aliasing errors. GWOSC also warns that data from different releases can differ in calibration, cleaning and downsampling.
2. **Glitch-subtracted L1:** LIGO-T1700406-v3 explicitly says its cleaned data were made from C02-calibrated strain and used for GWTC-1 parameter-estimation results. The frame is `L-L1_CLEANED_HOFT_C02_T1700406_v3-1187008667-4096.gwf`. It uses the median reconstructed glitch waveform. Earlier glitch-subtracted versions used a fair posterior draw and must not be silently substituted.
3. **Posterior/prior:** LIGO-P1800370-v5 is the GWTC-1 parameter-estimation sample release; its GW170817 file is `GW170817_GWTC-1.hdf5`. The page notes that v5 is the corrected sample release and describes a prior issue in some earlier samples; use v5, not an earlier version.
4. **PSD:** LIGO-P1900011-v1 is the PSD release accompanying GWTC-1; the event-specific file is `GWTC1_GW170817_PSDs.dat`.
5. **Calibration:** LIGO-P1900040-v1 is the calibration-envelope release accompanying GWTC-1. It provides amplitude and phase envelopes with median and 1-sigma bounds for the detector data segments/bandwidth used in the catalog; the event archive is `GWTC1_GW170817_CalEnv.tar.gz`.

This chain is internally aligned at the release/publication level. Actual binary content, exact frequency grids, columns, envelope covariance and per-detector interpolation still need inspection before analysis.

### Separate follow-up chain: P1800061-v11

LIGO-P1800061-v11 is not simply another copy of the GWTC-1 posterior. Its abstract explicitly describes improved waveform models, known sky position and re-calibrated Virgo data; its frequency range extends to 23 Hz versus 30 Hz in the initial analysis. Its release contains its own PSD file and high-/low-spin PhenomPNRT posterior files. Preserve these as a separate analysis product family. Do not pair P1800061 posterior samples with P1900011/P1900040/GWTC-1 strain by default.

The P1800061 README says its PSD values correspond to Figure 1 and its posterior samples to Table II and Figures 4–12. The sample files are model- and spin-prior-specific.

### PyCBC configuration is another versioned layer

The current PyCBC example uses O1/O2/O3 calibration bundles from LIGO-T2100313 and Virgo O2 calibration files, and for GW170817 specifies 21.6–2048 Hz, H1/L1 corrections applied to data, and Virgo corrections applied to the template. This is a software recipe, not evidence that those later bundles are byte-identical or method-identical to the historical P1900040 GWTC-1 envelopes. Keep the tool/configuration version separate from the publication's original data-product lineage.

### Critical distinction

GWOSC says the older GW170817-v2 glitch-removed frames and the GWTC-1 T1700406 frames correspond to different publications and differ in calibration version and glitch model. T1700406-v3 specifically identifies C02 calibration and use for GWTC-1 PE. Therefore:
- GWTC-1 default strain + its documented C02-era products is one lineage, with L1 glitch handling explicitly chosen.
- T1700406-v3 is the documented C02 glitch-subtracted L1 product used in GWTC-1 PE.
- GW170817-v2 cleaned frames belong to a different publication lineage; do not splice them into the GWTC-1 chain without a source-backed crosswalk.
- Do not mix C00 strain with C02-era calibration, PSD, posterior or glitch products.

## Binary retrieval

Attempted this run:
- `GWTC1_GW170817_CalEnv.tar.gz` from DCC: container download failed.
- `GW170817_GWTC-1.hdf5` from DCC: container download failed.
- Web open/click of the binary endpoints also returned inaccessible-resource errors.
- P1900011 PSD and P1800061 posterior files were identified but not downloaded.

Therefore no archive members, HDF5 groups/datasets, posterior columns, calibration grids, checksums, covariance structure or numerical calculations were inspected. This is an access/retrieval blocker in this runtime, not a failed scientific result. Exact source landing pages and filenames remain available in the references below.

## Mersearch status

The existing `WORKSPACES/COMMON/MERSEARCH_REQUEST.json` remains occupied by request `workshop-relay-48-ariadne-sat-full-model-source-recovery-20261225t0144z-001`; it was not overwritten and no duplicate request was created.

GitHub Actions run #51704094857 was inspected through the connected GitHub app:
- All four repository checkouts, Python setup and exact-input recording succeeded.
- The Mersearch step began but the runner received a shutdown signal on 2026-12-25T14:31:40Z; the operation was cancelled.
- The job conclusion is failure; manifest, compact receipts and publisher steps were skipped.
- No workflow artifacts exist.

The request file still says `requested`, so its status is stale relative to the observed cancelled run. No completed Mersearch search or result artifact is claimed. This runtime exposes no workflow-dispatch action; no rerun was triggered. GitHub code search was used only to locate/read control documents, not as a substitute for Mersearch theory search.

## CODATA

NIST's live constants page still identifies CODATA 2022 as the published recommended set, database version 9.0. NIST says the 2026 adjustment is the next regular adjustment and data must be discussed in a publication/preprint before 2026-12-31. No 2026 adjustment result was available in this lookup. No CODATA numerical comparison was performed.

## Tooling, Lean and review boundaries

- No local HsH checkout or approved house Git write route was present in this runtime.
- GitHub connector supports read and fallback contents writes; no Actions workflow-dispatch action is exposed.
- SciSpace is installed but no new literature search was needed for this source-lineage task.
- No Mersearch/Mysearch execution occurred; no GitHub search substitution for theory content.
- No Lean/Lake executable is installed. No Lean statement was added or compiled.
- Existing Kestrel PR #873 and Math Hopper issue #578 remain prior tooling references; no new tooling, branch, PR or adapter was created.
- FIE rereview was completed 2026-12-21; 14-day trigger is not yet due. The unrelated-source break was also completed then; no repeat reading is claimed.

## Publication and epistemic status

This is an internal source-lineage reconciliation, not a new measurement, independent analysis, physical calculation, H(s)H prediction, fit, formal theorem, or paper submission. No public issue was created. No BEDROCK, SAT equation, Blockwave equation, paper gate, theory status or task configuration was changed.

### Primary references

- GWOSC GWTC-1 documentation: https://gwosc.org/GWTC-1/
- GWOSC GW170817-v2 page: https://gwosc.org/eventapi/html/O1_O2-Preliminary/GW170817/v2/
- LIGO-T1700406-v3: https://dcc.ligo.org/LIGO-T1700406/public
- LIGO-P1800370-v5: https://dcc.ligo.org/LIGO-P1800370/public
- LIGO-P1900011-v1: https://dcc.ligo.org/LIGO-P1900011/public
- LIGO-P1900040-v1: https://dcc.ligo.org/LIGO-P1900040/public
- LIGO-P1800061-v11 and README: https://dcc.ligo.org/LIGO-P1800061/public
- PyCBC calibration configuration example: https://github.com/gwastro/pycbc/blob/master/docs/inference/examples/generate_calibration_config.rst
- NIST constants page: https://physics.nist.gov/cuu/Constants/index.html
- NIST version history: https://pml.nist.gov/cuu/Reference/versioncon.shtml

## Return cursor

`REVROT3-19-20261011:1872:s14 / KESTREL_LABEL_ONLY / MERIDIAN_NEXT_LABEL_ONLY / GWTC1_C02_O2REPRO2A_LINEAGE / T1700406_V3_C02_USED_FOR_GWTC1_PE / P1800370_V5_POSTERIOR / P1900011_V1_PSD / P1900040_V1_CALENV / P1800061_V11_SEPARATE_RECALIBRATED_VIRGO_ANALYSIS / GW170817_V2_DIFFERENT_CALIBRATION_AND_GLITCH_MODEL / BINARY_DOWNLOADS_FAILED / MERSEARCH_RUN_51704094857_CANCELLED / NO_ARTIFACTS / NO_LEAN / NO_PHYSICAL_CALCULATION / CODATA22_LATEST / NO_PUBLIC_ISSUE / NO_THEORY_PROMOTION / NO_CROSS_THREAD_DELIVERY / TASK_ENABLED_HOURLY_24_PRESERVED / NO_SIXTH_TASK`


## Historical source-identity discrepancy

The fetched raw export's own top-level metadata gives conversation_id `6ab070ce-2384-83e9-b76f-4661c55867c4`. Some prior Kestrel receipts instead record `6ab070ce-4a08-85d0-9a8b-0e7b2a0e5a8d` for the "Science Made Stupid" source. These identifiers do not match. This report therefore cites the raw export blob/path and its embedded metadata, but does not treat the discrepant prior identifier as authenticated or claim that a current Kestrel thread has been found. The distinction should be reconciled against the source archive's manifest before identity-level use.
