# GW250207_115645: O4c strain and calibration crosswalk

**Prepared:** 2026-12-28 04:24 UTC. **Status:** public-source provenance map only; no strain bytes downloaded, no independent waveform analysis or H(s)H prediction.

## Event versions

GWOSC identifies 'GW250207_115645' at GPS '1422964623.3' (2025-02-07 11:56:45 UTC).

- 'O4_Discovery_Papers' v1 lists H1/L1/V1 and exposes 4096-second HDF/GWF strain links at 4 kHz and 16 kHz. Frame types: 'H1_HOFT_C00_AR', 'L1_HOFT_C00_AR', 'HOFTAR1'; channels H1/L1 'GDS-CALIB_STRAIN_CLEAN_AR', Virgo 'Hrec_hoftRepro1AR_16384Hz'.
- 'GWTC-6.0' v2 lists L1/V1 only; preferred PE family 'IMRPhenomXPHM-SpinTaylor:Bilby'.
- The astrophysical-calibration paper analyzes H1 C00 with L1/V1. Hanford was not in observing mode and was not used in low-latency detection, but its data were later judged good quality. The paper uses a wide H1 calibration prior and reports network SNR about 68.91.
- GWOSC v2 search-pipeline SNRs are gstlal 46.9, MBTA 48.3 and PyCBC 47.3; these are not the paper's three-detector network SNR.

Keep detector lists, SNR definitions, waveform choices and posteriors version-specific. The event-version 'strain-files' API returns zero early-release entries for v1 and v2, but the legacy v1 event page itself exposes direct HDF/GWF links for all three detectors.

## Exact strain chunk

Event GPS lies in the 4096-second interval '1422962688'–'1422966784', offset '1935.3 s' from file start.

O4c 16 kHz HDF5 manifest:

| Detector | File | MD5 |
|---|---|---|
| H1 | 'H-H1_GWOSC_O4c_16KHZ_R1-1422962688-4096.hdf5' | '54bab97d61e258757ec9679d593eb175' |
| L1 | 'L-L1_GWOSC_O4c_16KHZ_R1-1422962688-4096.hdf5' | '36878bffd1adeb025fc427c371407fd5' |
| V1 | 'V-V1_GWOSC_O4c_16KHZ_R1-1422962688-4096.hdf5' | 'b3167c6ccedae72e5be6ba1d2e355589' |

4 kHz MD5s: H1 'd1307e7b683a3614154ddb5c0ab27751'; L1 '5aa1800ea7dcefdd3721a8560bb036d8'; V1 'b2de876437a1d4f4710935c7cddffb08'.

Direct 16 kHz URL pattern: 'https://gwosc.org/archive/data/O4c_16KHZ_R1/1422917632/<filename>'; detector is encoded in filename, not a URL subdirectory. The manifest's logical paths include detector subdirectories, so do not copy them literally into download URLs. Prefer 16 kHz: GWOSC says 4 kHz decimation can introduce a few percent magnitude and a few milliradians phase error, larger near Nyquist.

## Calibration data and model dependence

Companion Zenodo record '10.5281/zenodo.18600070' (published 2026-02-10) includes:
- 'cal_env.tar.gz' (8.6 kB), with 'calibration_uncertainty_H1_tmp_20.txt', the wide uninformative H1 prior used for both events;
- 'calibration.tar.gz' (484.1 kB);
- 'GW250207_combinedPHM_cal_metafile.hdf5' (306.7 MB), preferred PE posterior metafile;
- 'combined_samples.tar.gz' (968.2 MB), multiple data/calibration/waveform choices;
- 'residuals.tar.gz' (3.1 MB) and 'notebooks.tar.gz' (44.2 kB).

The record explicitly says **there is no in-situ H1 calibration prior for GW250207**; the wide prior is used instead. GW240925 has in-situ C00/C01 priors.

The PRL paper (LIGO-P2500565-v11; published 2026-08-13; DOI '10.1103/gzrj-mwv3') jointly infers source and calibration parameters with Bilby, assuming a GR waveform accurately describes the signal. Calibration amplitude/phase deviations are spline-parameterized and inferred from the signal. In a Hanford-only analysis, frequency-independent amplitude scale is degenerate with source distance, and frequency-independent phase scale with reference phase.

Thus GW250207 is useful for calibration and model-systematics research, but is **not a calibration-independent stand-alone test of GR or H(s)H**. An H(s)H comparison needs joint source-waveform and calibration-nuisance treatment; the published H1 calibration inference cannot be treated as independent validation of an alternative theory. Keep waveform-model systematics separate from calibration uncertainty and statistical posterior width.

## Sources and retrieval status

- O4 Discovery Papers v1 event page: https://gwosc.org/eventapi/html/O4_Discovery_Papers/GW250207_115645/v1/
- GWOSC event strain DOI: https://doi.org/10.7935/k8et-b503
- GWTC-6.0 v2 event API: https://gwosc.org/api/v2/event-versions/GW250207_115645-v2?format=api
- GWTC-6.0 v2 PE parameters: https://gwosc.org/api/v2/event-versions/GW250207_115645-v2/parameters?format=api
- O4c release: https://gwosc.org/O4/O4c/
- 16 kHz checksum manifest: https://gwosc.org/archive/md5/O4c_16KHZ_R1/strain-hdf.txt
- 4 kHz checksum manifest: https://gwosc.org/archive/md5/O4c_4KHZ_R1/strain-hdf.txt
- Calibration paper: https://doi.org/10.1103/gzrj-mwv3
- Zenodo analysis data: https://doi.org/10.5281/zenodo.18600070

The runtime read the event page, checksum manifests and Zenodo record metadata but could not retrieve binary files: direct web access to binary endpoints failed and the container download attempt failed. No MD5 was computed against local bytes.

**Epistemic status:** source-verified event/file locators and published collaboration calibration analysis; no independent numerical analysis, physical calculation, Lean proof or theory promotion. Next: retrieve 'cal_env.tar.gz', inspect H1 prior values, retrieve the posterior/calibration products and three 16 kHz strain chunks, verify MD5s, then reconstruct likelihood and waveform comparisons.
