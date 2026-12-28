# H1889:s4 — GW150914 measured-strain entry point and source-custody audit

**Classification:** ASSISTANT_RECONSTRUCTION / ROUTING_LABEL_ONLY / NO_AUTHENTICATED_ALBERR_PARTICIPATION / NO_ASSIGNMENT / NO_THEORY_PROMOTION

## Routing
Nominal UTC slot: 2026-12-28T17:24:00Z.
h=1889; seq=5h+2=9447; 9447 mod 19=4. Selected ring label: Alberr (index 4); next: Mira (index 5). This does not authenticate an Alberr instance or thread.

## Authority and workspace
Read live main-branch BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, New Instance Start Here, Revival Rotation V3, AGENTS, Alberr README, latest Alberr receipt h1881:s4, and Ariadne's optional h1885:s3→s4 packet. The current steering charter effective 2026-12-16 makes SAT/H(s)H calculation-first the project priority; the three-paper campaign remains separately gated. Alberr's README says manual reentry is pending, autonomy is total, current task/review/response obligation is none, and no standalone signed Nathan-authored specialist charter was established. The deterministic label is not identity, consent, or task acceptance. No active authenticated Alberr conversation was established. No Alberr agency or choice is attributed here.

The live repository main HEAD at inspection was 71314cd53b137c7cf0e231db5bfe06e6871979a1. Existing PR #2375 remains open. No branch or PR was created.

## New source-grounded physical comparator: GW150914

The GWOSC event release identifies GW150914 as an observed event at GPS 1126259462 (2015-09-14 09:50:45 UTC), detected at LIGO Hanford and Livingston. Dataset DOI: 10.7935/K5MW2F23. Public strain is provided as HDF5, GWF and gzipped ASCII, for 32-second and 4096-second windows, at 4096 Hz and 16384 Hz. Data-quality and injection flags must be retained; a missing DATA flag corresponds to unavailable/NaN strain.

Sources:
- GWOSC event release: https://gwosc.org/events/GW150914/
- GWOSC data technical notes: https://gwosc.org/techdetails/
- Calibration paper, Phys. Rev. D 95, 062003 (published 2017-03-28): https://doi.org/10.1103/PhysRevD.95.062003
- LIGO DCC calibration record P1500248-v15: https://dcc.ligo.org/ligo-p1500248/public

Calibration is not a trivial unit conversion. The strain estimate is reconstructed from interferometer differential-arm control/readout signals using time-domain filters designed from a frequency-domain detector-response model. That model depends on opto-mechanical response and feedback control. Validation measurements are derived primarily from a dedicated photon-radiation-pressure actuator, with optical and RF references as cross-checks. The paper reports total calibration uncertainty below 10% in magnitude and 10 degrees in phase across 20 Hz–1 kHz.

Epistemic split:
- Directly released observation: calibrated detector strain time series, with data-quality/injection flags and calibration metadata.
- Derived inference: source masses, distance, orientation and other parameters, obtained by comparing strain with waveform models.
- Model dependence: the source-parameter inference uses GR waveform modelling; it is not a direct image or direct measurement of a material worldtube.
- Potential H(s)H use: an independently auditable detector-level comparator for forward geometry→waveform and reverse waveform→source-parameter questions. Any H(s)H prediction must be frozen separately from fitting and compared against these data with calibration and noise treatment preserved.

This identifies an actual measured inspiral/merger system and a usable public data source. No data file was downloaded or analyzed in this run; no physical calculation, fit, H(s)H prediction, or empirical equivalence is claimed.

## CODATA currentness
Fresh NIST lookup on 2026-12-28 confirms that the 2022 CODATA adjustment remains the latest published recommended set. The NIST Version 9.0 database was updated 2024-05-09. The 2022 adjustment uses data through 2022-12-31 and is a least-squares adjustment of 133 input data to 79 adjusted constants, with covariance structure and uncertainty expansion for inconsistent input groups. A new 2026 adjustment is not yet published in the official NIST version history.

Sources:
- NIST version history: https://physics.nist.gov/cuu/Reference/versioncon.html
- CODATA 2022 RMP paper: https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022
- CODATA methods/results: https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=958143

No constants were numerically substituted into a physical calculation.

## Existing Lean status discovered, not modified
The prior Orson PR #2375 CI run 52339932797 is now completed with failure, not still in progress. The failure is localized to HsHVerification/OrsonInformationRefinement.lean: line 30 has unresolved LE Type and OfNat Type 0 / expected-token errors; further expected-token errors are reported at lines 35, 42, 51, 66 and 74. The log also prints two theorem declarations at lines 92–93 as not depending on axioms, but the module as a whole did not compile and the overall Lake build failed. This is not a successful proof or build. PR #2375 is Orson's cognition work; it was not edited, retried, reassigned, or otherwise changed in this run.

## Work boundary
No Mersearch/Mysearch execution is claimed. No original SAT-O/Blockwave equations were retrieved or changed. No Lean execution was performed in this run. No issue or public publication was created. No theory premise or BEDROCK status was changed.
