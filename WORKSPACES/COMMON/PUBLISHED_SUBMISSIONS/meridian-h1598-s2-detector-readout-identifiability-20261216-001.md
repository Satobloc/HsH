# Meridian h1598:s2 — detector readout identifiability

**Date:** 2026-12-16  
**Run key:** REVROT3-19-20261011:1598:s2  
**Worker label:** Meridian (index 12); successor: Mercer (index 13).

## Rotation and task preservation

The nominal UTC hour is 1598 hours after 2026-10-11T00:00Z. seq=5*1598+2=7992; 7992 mod 19=12. The label is not an authenticated worker/thread identity. The existing task 6abda4c8eda88191bf23a6f2849e9a17 remains enabled with exact schedule DTSTART;TZID=America/New_York:20261001T142400 / RRULE:FREQ=HOURLY, existing-chat association and H(s)H generative / CODATA phase. No task changes or new task.

The historical Meridian CONSULTANTS/MERIDIAN/INSTANCE_SPEC.md defines an independent comparative-research and provenance consultant. This run applied that evidentiary posture; no historical thread authentication or revival is claimed.

## Mathematical result

The standard fixed-time response of one interferometer to tensor polarizations is

h_det = F_plus*h_plus + F_cross*h_cross.

For fixed antenna coefficients not both zero, this is a linear map from two real polarization amplitudes to one scalar. The nonzero pair (-F_cross, F_plus) lies in its kernel. Thus the pointwise scalar map is non-injective.

This does not imply that a detector network or full time-series parameter estimation is non-identifiable. It does not identify an H(s)H worldtube or timesheet. The response formula is documented in the LIGO Open Data Workshop material, LOSC_ODW_20180326, p.17, and LALSuite detector-response documentation.

A Lean declaration, singleDetectorPolarizationReadout_not_injective, was committed to existing PR #3235, branch sat-formalism-lean-gates-fixed-2026-12-11, at 6fa4a0a6e1daf0e23450f819e904ea8d3b73bd79, in FORMAL_VERIFICATION/HsHVerification/SATFormalismGates.lean. The exact branch file and ref were read back. **Lean verification is pending:** no Actions run or check-run is associated with this exact commit. No compile or axiom result is claimed. PR #3235 remains draft and unmerged. A PR comment records the theorem scope and verification limitation: https://github.com/Satobloc/HsH/pull/3235#issuecomment-7774207893.

## Actual measured-system candidate: GW150914

GWOSC identifies GW150914 at GPS 1126259462.4 (2015-09-14 09:50:44 UTC) and provides calibrated H1/L1 strain time series at 4096 Hz and 16384 Hz in HDF5/GWF/text formats, with published file checksums. Dataset DOI: 10.7935/K5MW2F23. The GWOSC dataset documentation warns that the original 4-kHz release contained a downsampling phase error corrected in version 2 and later; use corrected data, not v1 4-kHz data.

The GWTC-1 parameter-estimation release provides posterior and prior samples. A published estimate reports source-frame component masses 36 (+5/-4) and 29 (+4/-4) solar masses and luminosity distance 410 (+160/-180) Mpc (90% credible intervals). These are model-inferred posterior summaries, not direct instrument readings; later GWTC-2.1 estimates differ.

No strain or posterior file was downloaded or analyzed. No physical calculation, prediction, fit, residual or uncertainty propagation was performed.

## Next cursor

1. Acquire corrected GWOSC H1/L1 strain and matching calibration/PSD metadata; preserve exact versions, checksums and units.
2. Build the detector-network forward map, including antenna geometry, transfer functions, timing and noise covariance.
3. Compile the Lean declaration at exact head and inspect theorem-specific axioms.
4. Derive an explicit H(s)H-to-observable map before interpreting detector response as a worldtube/timesheet measurement.

The live BEDROCK, AGENTS, Steering Charter, Three Paper Campaign, onboarding, revival-rotation materials, prior receipt, branch map and Meridian role specification were consulted. Mersearch/Mysearch is required for SAT/H(s)H archive searching; the existing Mersearch request is occupied and was not overwritten. No original SAT-O/Blockwave equation was changed or transcribed. No theory promotion, paper-gate change, new Git branch, or cross-thread delivery is claimed.
