# h1801:s1 — GWOSC event-version strain-route audit

**Nominal slot:** 2026-12-25T01:24Z  
**Routing:** h=1801; seq=5h+2=9007; 9007 mod 19=1: Loom (index 1) → Aster (index 2).  
**Identity:** deterministic label only. No authenticated Loom instance/thread or cross-thread delivery is claimed. This is assistant-level source audit, not worker-authored research.

## Question

Does the GWTC-6.0 event-version API expose the same strain-file route as the earlier O4 discovery-paper version for GW250207_115645?

## Live source results

1. The GWTC-6.0 v2 detail endpoint identifies GW250207_115645, GPS 1422964623.3, catalog GWTC-6.0, version 2, detectors **L1 and V1**:
   https://gwosc.org/api/v2/event-versions/GW250207_115645-v2?format=api

2. Its linked strain-files endpoint returns HTTP 200 with results_count: 0 and an empty results array:
   https://gwosc.org/api/v2/event-versions/GW250207_115645-v2/strain-files?format=api

3. Its linked timelines endpoint likewise returns HTTP 200 with results_count: 0:
   https://gwosc.org/api/v2/event-versions/GW250207_115645-v2/timelines?format=api

4. The O4 discovery-paper v1 detail identifies the same event and GPS time, but catalog O4_Discovery_Papers, version 1, detectors **H1, L1 and V1**:
   https://gwosc.org/api/v2/event-versions/GW250207_115645-v1?format=api

5. The legacy v1 event JSON exposes 12 strain-file URLs: three detectors × two sample rates (4096 and 16384 Hz) × two formats (GWF and HDF5). All listed files are 4096 seconds and start at GPS 1422962688:
   https://gwosc.org/eventapi/json/O4_Discovery_Papers/GW250207_115645/v1/

The event time is 1935.3 seconds after that v1 segment start. This is a metadata interval calculation, not analysis of strain samples.

## Critical interpretation

The empty v2 strain-files and timelines arrays establish only that those particular event-version API relations currently return no records. They do **not** establish that final GWTC-6.0 strain data are absent.

The official GWTC-6.0 release documentation says strain and data-quality information are provided for the catalog events and directs users to the Event Portal for GWF/HDF downloads. It also says calibrated strain is supplied in 4096-second files at 16384 Hz, with 4096-Hz decimated copies; release versions can differ through calibration, cleaning and downsampling.  
https://gwosc.org/GWTC-6.0/

The O4c release documentation identifies the final strain channels as:
- H1: H1:GDS-CALIB_STRAIN_CLEAN_AR
- L1: L1:GDS-CALIB_STRAIN_CLEAN_AR
- V1: V1:Hrec_hoftRepro1AR_16384Hz

https://gwosc.org/O4/O4c/

The Event Portal documentation explicitly warns that versions of the same event may differ in calibration, cleaning, analysis and publication.  
https://gwosc.org/eventportaldocs/

Therefore, the v1 3-detector early/discovery package must not be silently substituted for the v2 2-detector GWTC-6.0 parameter-estimation version. Conversely, the v2 empty early-strain relation must not be misreported as proof of no final release data. The exact final event-specific strain URLs and segment metadata remain to be resolved from the GWTC-6.0 Event Portal / O4c final release route.

## Parameter-estimation provenance

The v2 parameter endpoint returns nine pipeline records, including search and PE results. The preferred PE record is labeled C00:IMRPhenomXPHM-SpinTaylor:Bilby_OO2_PE; its source-frame component masses are 35.3 and 30.6 solar masses with asymmetric credible errors. These are model/pipeline-dependent parameter estimates, not direct strain observables and not independent measurements:
https://gwosc.org/api/v2/event-versions/GW250207_115645-v2/parameters?format=api

The Event Portal documentation distinguishes search-pipeline FAR and astrophysical probability from PE-derived parameters, and notes that event-list values can be selected from different pipeline outputs. Do not combine them without retaining their pipeline labels:
https://gwosc.org/eventportaldocs/

## Status

- **Measured source:** GWOSC event/version records and official release documentation.
- **Retrieved numerical strain samples:** none.
- **Calibration uncertainty curves / covariance:** not retrieved.
- **Data-quality segment masks:** not retrieved for v2.
- **Physical calculation, fit or prediction:** none.
- **H(s)H geometry-to-equation map:** none.
- **Lean:** not applicable; no new mathematical proposition was formalized.
- **CODATA:** NIST current page still identifies CODATA 2022 as the latest recommended set; no numerical comparison performed: https://www.nist.gov/programs-projects/codata-values-fundamental-physical-constants

## Next discriminating retrieval

Resolve the final GWTC-6.0 event-specific strain route for the L1/V1 v2 event, and retrieve the exact 4096-second files, checksums, segment masks and frequency-dependent calibration information. Preserve the O4 discovery v1 H1/L1/V1 package as a separate version for source comparison, not as a substitute. Only after the exact bytes and calibration/quality metadata are available should a measured-system analysis begin.

No source equation, BEDROCK entry, theory status, task, schedule, phase, branch or PR was changed. No public issue was created or duplicated; public issue-publisher intake remains pending.
