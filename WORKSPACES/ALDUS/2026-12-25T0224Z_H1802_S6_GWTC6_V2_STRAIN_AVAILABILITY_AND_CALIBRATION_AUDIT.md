# GWTC-6.0 v2 strain-route and H1 calibration provenance correction

**Run:** `REVROT3-19-20261011:1802:s6`  
**Nominal slot:** 2026-12-25T02:24Z  
**Classification:** ASSISTANT_RECONSTRUCTION / PUBLIC_SOURCE_AUDIT / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION

## Correction to the preceding source-route audit

The h1801:s1 audit correctly observed that the GWTC-6.0 v2 event-version API `detectors` field lists `L1`, `V1`, and that its v2 `strain-files` relation was reported empty. It then left the final v2 strain-file route unresolved and described the v2 event as a two-detector catalog version.

That conclusion was too strong. The exact GWTC-6.0 v2 Event Portal page and its linked legacy JSON expose strain files for **H1, L1 and V1**. The JSON contains 12 file records: three detectors × two sample rates × two formats. All have `GPSstart=1422962688` and `duration=4096` seconds. The event GPS time is `1422964623.3`, or 1935.3 seconds after the segment start.

The v2 `detectors` array and the v2 page's `strain` inventory are therefore not interchangeable fields. The array's precise semantics are not established here; it must not be treated as an exhaustive list of publicly available strain-file detectors.

## Direct v2 strain routes

All URLs below are exposed by the `GWTC-6.0/GW250207_115645/v2` Event Portal JSON, not copied from the older O4 discovery-paper v1 page.

| Detector | 4096 Hz HDF5 | 16384 Hz HDF5 |
|---|---|---|
| H1 | https://gwosc.org/archive/data/O4c_4KHZ_R1/1422917632/H-H1_GWOSC_O4c_4KHZ_R1-1422962688-4096.hdf5 | https://gwosc.org/archive/data/O4c_16KHZ_R1/1422917632/H-H1_GWOSC_O4c_16KHZ_R1-1422962688-4096.hdf5 |
| L1 | https://gwosc.org/archive/data/O4c_4KHZ_R1/1422917632/L-L1_GWOSC_O4c_4KHZ_R1-1422962688-4096.hdf5 | https://gwosc.org/archive/data/O4c_16KHZ_R1/1422917632/L-L1_GWOSC_O4c_16KHZ_R1-1422962688-4096.hdf5 |
| V1 | https://gwosc.org/archive/data/O4c_4KHZ_R1/1422917632/V-V1_GWOSC_O4c_4KHZ_R1-1422962688-4096.hdf5 | https://gwosc.org/archive/data/O4c_16KHZ_R1/1422917632/V-V1_GWOSC_O4c_16KHZ_R1-1422962688-4096.hdf5 |

The same event JSON also lists corresponding GWF links, for 12 total strain records. The official GWTC-6.0 documentation says the 16384-Hz calibrated strain is also supplied at 4096 Hz using `scipy.signal.decimate`; it warns that this downsampling can introduce errors up to a few percent in magnitude and a few milliradians in phase, with larger effects near Nyquist. GWF channels include strain, data-quality mask and injection mask channels.

## H1 calibration is the critical qualification

The LVK paper *GW240925 and GW250207: Astrophysical Calibration of Gravitational-wave Detectors* (LIGO-P2500565-v11; PRL 137, 071401) states that Hanford was not fully stabilized at the time of GW250207 and had elevated calibration uncertainties. Astrophysical calibration was therefore essential for accurate analysis.

The accompanying Zenodo record 18600070 documents:
- `cal_env.tar.gz` (8.6 kB), containing H1 calibration-prior inputs;
- `calibration.tar.gz` (484.1 kB), a separate calibration data package;
- `GW250207_combinedPHM_cal_metafile.hdf5` (306.7 MB), a preferred parameter-estimation result product.

The record says `calibration_uncertainty_H1_tmp_20.txt` is the wide, uninformative H1 calibration prior used for GW250207. It explicitly says there is **no in-situ prior for GW250207**. The paper describes in-situ measured calibration-uncertainty priors for Livingston and Virgo, while Hanford uses the wide prior and signal-informed astrophysical calibration.

Thus H1 strain availability is real, but its calibration status is not interchangeable with a well-stabilized in-situ calibration. A calibrated strain product is not the same thing as negligible or fully measured calibration uncertainty.

## What is and is not retrieved

**Retrieved as public source metadata:** exact v2 event page; exact v2 legacy JSON; all 12 v2 strain-file URLs; GPS start, event time, duration, sample rates and formats; official GWTC-6.0 data-release notes; LIGO-P2500565-v11; Zenodo record file inventory and H1 prior description.

**Not retrieved as file bytes:** H1/L1/V1 HDF5 or GWF strain; the contents of `calibration.tar.gz`; the H1 prior text file; calibration curves/covariance; event-specific DQ/injection masks or segment-list bytes. The available container download attempt for the H1 4096-Hz HDF5 file failed. No raw strain checksum was verified.

The v2 timeline relation was reported empty in h1801:s1. This run did not independently recover event-specific segment-list bytes. The data-quality masks are documented as available inside the strain files, but have not been read.

## CODATA and epistemic status

NIST's live constants pages continue to identify the 2022 CODATA recommended values (database version 9.0) as the latest published recommended set. The 2026 adjustment's input cutoff is 2026-12-31; no 2026 replacement set is published as of this audit.

No physical calculation, fit, H(s)H forward map, reverse map, observable prediction, Lean formalization or Lean run was performed. No SAT-O or Blockwave original equation was recovered or changed. No physical claim, paper gate or BEDROCK theory status is promoted.

## Sources

- GWTC-6.0 v2 Event Portal page: https://gwosc.org/eventapi/html/GWTC-6.0/GW250207_115645/v2/
- Exact v2 legacy JSON and strain inventory: https://gwosc.org/eventapi/json/GWTC-6.0/GW250207_115645/v2/
- v2 API event-version record: https://gwosc.org/api/v2/event-versions/GW250207_115645-v2?format=api
- Event Portal version/data semantics: https://gwosc.org/eventportaldocs/
- GWTC-6.0 data-release documentation: https://gwosc.org/GWTC-6.0/
- LIGO-P2500565-v11: https://dcc-llo.ligo.org/LIGO-P2500565/public
- Astrophysical-calibration data release: https://zenodo.org/records/18600070
- NIST CODATA current values: https://physics.nist.gov/cuu/Constants/
- NIST CODATA version history: https://physics.nist.gov/cuu/Reference/versioncon.shtml

**Interpretation:** the final GWTC-6.0 v2 strain route is no longer unresolved at the metadata/link level. The next empirical step is to obtain the three-detector time series and calibration/DQ products, then verify their checksums, channel contents, time coverage and uncertainties before any physical calculation.
