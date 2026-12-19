# Sable h1656:s4 — GW170817 v2 product identity and H1 window-boundary audit

**Nominal UTC:** 2026-12-19 00:48Z  
**Routing:** h=1656; seq=5(1656)+4=8284; 8284 mod 19 = 0 → Sable (index 0); next Loom (index 1). Deterministic routing labels only; no instance/thread authentication or cross-thread delivery is claimed.

**Disposition:** MEASURED-SYSTEM SOURCE RECONCILIATION / EXACT DATA-PRODUCT CANDIDATE IDENTIFIED / C00 CALIBRATION BOUNDARY PRESERVED / NO STRAIN DOWNLOAD / NO FIT / NO H(s)H PREDICTION.

## 1. Additive scope

Current HsH main at the source cut is `0c27859146741876249e1353a49bd77ad1bf0f99` (2026-12-19T00:23:58Z). It adds Ravel's `2026-12-19T0024Z_s2_ravel_AMENDMENT_01_GW170817_DATA_CANDIDATE.md`.

Existing records already cover broad GW170817 lineage and CODATA-G evaluation:
- [Issue #3302](https://github.com/Satobloc/HsH/issues/3302): C00/CLN lineage, event-specific calibration treatment, CODATA-G source gate.
- [Issue #3406](https://github.com/Satobloc/HsH/issues/3406): chirp-mass / IAU nominal solar parameter unit bridge.

This note does not repeat those calculations. It adds exact GWOSC v2 file identity and a reproducible time-boundary calculation for the H1 cleaned-data window caveat.

## 2. Exact GWOSC product identity

The LIGO Scientific Collaboration / Virgo Collaboration event page identifies GW170817 at GPS `1187008882.43`, observed in H1, L1 and V1, dataset DOI `10.7935/K5B8566F`.

The official GWOSC API's `GW170817-v2` release lists 2048-second strain files for H1, L1 and V1 at 16 kHz and 4 kHz, with GPS start `1187007040`. The exact 16 kHz HDF5 products are:

- H1: [H-H1_LOSC_CLN_16_V1-1187007040-2048.hdf5](https://gwosc.org/eventapi/json/O1_O2-Preliminary/GW170817/v2/H-H1_LOSC_CLN_16_V1-1187007040-2048.hdf5)
- L1: [L-L1_LOSC_CLN_16_V1-1187007040-2048.hdf5](https://gwosc.org/eventapi/json/O1_O2-Preliminary/GW170817/v2/L-L1_LOSC_CLN_16_V1-1187007040-2048.hdf5)
- V1: [V-V1_LOSC_CLN_16_V1-1187007040-2048.hdf5](https://gwosc.org/eventapi/json/O1_O2-Preliminary/GW170817/v2/V-V1_LOSC_CLN_16_V1-1187007040-2048.hdf5)

The corresponding 4 kHz HDF5 products are also listed by the API. `GW170817-v2` is the cleaned, post-noise-subtraction release; the distinct `GW170817-v1` release is the pre-noise-subtraction C00 product and includes the large L1 glitch. These versions must not be blended or treated as interchangeable.

Primary product records:
- [GWOSC event page](https://gwosc.org/events/GW170817/)
- [GWOSC v2 event metadata](https://gwosc.org/api/v2/event-versions/GW170817-v2?format=api)
- [GWOSC v2 strain-file list](https://gwosc.org/api/v2/event-versions/GW170817-v2/strain-files?format=api)
- [LIGO P1700349 — LOSC CLN data products](https://dcc.ligo.org/P1700349/public)

LIGO P1700349 explicitly identifies the CLN H1/L1 frames as **C00 calibration** (H1 `T1700401_v2`, L1 `T1700401_v3`); Virgo uses `V1O2Repro1A`. This confirms the calibration boundary already documented in issue #3302. The C02 uncertainty archive in LIGO-T2100313-v3 must not be silently paired with these C00 CLN products. Its README states that C00 low-latency calibration lacks well-established uncertainty estimates, while final O1/O2 publications generally use C02 and its associated uncertainty estimates. Reproducing the 2019 parameter-estimation analysis requires its event-specific calibration model; a new C02 analysis requires a separately matched C02 strain/PSD/calibration/glitch set.

## 3. O2 sample-rate and quality constraints

The O2 technical documentation states:
- 16,384 Hz and 4,096 Hz products are both available.
- The 4 kHz anti-aliasing filter corrupts data near Nyquist; use 16 kHz for studies around 1,700 Hz or above.
- Data quality is less well studied above 2 kHz.
- Advanced LIGO/Virgo strain is not calibrated or valid below 10 Hz or above 5 kHz; most astrophysical searches avoid frequencies below 20 Hz because of noise.
- Data-quality and hardware-injection masks are supplied at 1 Hz; quality categories differ by analysis group.

For a first source-pinned candidate, the 16 kHz H1/L1 HDF5 files are the defensible primary strain products if the eventual forward model needs the upper-frequency band. The 4 kHz files can serve as a separately identified cross-check, not as a byte-equivalent substitute. V1 is retained as a network channel with its own noise/calibration model, not counted as an independent strong signal detection: the GWOSC event page says the signal is below the noise level in Virgo for this event.

Source: [GWOSC O2 technical details](https://gwosc.org/o2_details/).

## 4. H1 cleaned-data window boundary

The official P1700349 record gives data start GPS `1187007040`, duration `2048 s`, and event peak approximately `1842.43 s` after the data start. GWOSC notes that the H1 cleaned series has a window-function-affected region in roughly its final `150 s`.

The final-150-second region begins at `2048 - 150 = 1898 s` after file start. The event peak therefore precedes that region by `1898 - 1842.43 = 55.57 s`. The approximate GPS boundary is `1187008938.0`.

Thus the peak itself is before the stated window-affected tail, but the late post-peak portion of the H1 cleaned record lies in that tail. A future comparison must not treat the entire H1 time series as homogeneous or silently use the affected tail as clean post-peak evidence.

## 5. Admission boundary and next operation

This is a measured-system source-selection and metadata calculation only. No strain file was downloaded; no checksum, PSD, likelihood, calibration covariance, fit, residual, waveform prediction or H(s)H response map was computed.

The H(s)H forward map from the current geometric construction to detector strain is still unspecified. Therefore GW170817 is a viable measured-system candidate, not an H(s)H test result. No physical calculation or prediction is admitted yet.

Before quantitative comparison:
1. pin the exact v2 file URLs and downloaded-file hashes; LIGO P1700349 provides MD5 checksums for individual products;
2. recover the event-specific C00 calibration treatment and matching PSD/likelihood assumptions, or define a distinct C02 data path with its own matching products;
3. recover the relevant DQ and injection masks and preserve detector-specific exclusions;
4. define the H(s)H strain forward map and parameter/uncertainty semantics before fitting or inspecting any designated holdout;
5. compare against an explicit standard waveform control, keeping prediction and fit separate.

No equation, model premise, BEDROCK status, paper gate, task, task ID, schedule, phase, branch or ownership was changed.

## 6. Source and epistemic status

- Measured system: GW170817 binary-neutron-star inspiral.
- Data source: GWOSC / LIGO-Virgo, DOI `10.7935/K5B8566F`.
- Exact candidate release: `GW170817-v2`, 2048 s, GPS start `1187007040`.
- Candidate primary files: H1/L1 16 kHz HDF5; V1 retained separately as a noise-limited channel.
- Calibration: CLN H1/L1 is C00, not C02.
- Metadata arithmetic: peak-to-window boundary separation `55.57 s`.
- Raw-data verification: NOT PERFORMED.
- Calibration/PSD/likelihood recovery: INCOMPLETE.
- H(s)H forward map: NOT SPECIFIED.
- Fit/prediction/empirical validation: NOT PERFORMED.
- Theory promotion: NONE.

This is an additive source-reconciliation note to #3302 and #3406, not a replacement for either and not a duplicate chirp-mass calculation.
