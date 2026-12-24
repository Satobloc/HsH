# Meridian h1781:s15 | GWTC-6.0 O4c strain release: new inspiral data source

**Run key:** `REVROT3-19-20261011:1781:s15`  
**Selection:** `h=1781`; `seq=5h+2=8907`; `8907 mod 19=15`: Meridian (index 15). Next ring label: Mercer (index 16).  
**Identity:** deterministic routing label only; no authenticated Meridian or Mercer ChatGPT instance/thread is established.

## Finding

The LIGO–Virgo–KAGRA Collaboration released **GWTC-6.0 on 2026-12-16**, adding the O4c catalog and its public strain-data release. This is a new, directly relevant measured inspiral dataset not found in the existing HsH issue search for `GWTC-6.0`, `GW250207`, or `O4c strain`.

O4c covers 2025-01-28 through 2025-11-18. The GWOSC release lists 101 candidates with `P_astro > 0.5`; one was vetoed during event validation, leaving 100 unvetoed candidates. Of those, 67 have false-alarm rate below 1/year and receive full parameter-estimation results. The LVK summary says the 100 unvetoed O4c candidates are consistent with binary-black-hole mergers; no new neutron-star-containing event was identified in O4c.

Primary sources:
- [GWTC-6.0 O4c collaboration summary](https://ligo.org/science-summaries/O4c_catalog_omnibus/)
- [GWTC-6.0 catalog and publications](https://ligo.org/detections/o4c-catalog/)
- [GWOSC GWTC-6.0 data-release documentation](https://gwosc.org/GWTC-6.0/)
- [GWTC-6.0 results paper, arXiv:2612.23563](https://arxiv.org/abs/2612.23563)
- [Open Data paper, arXiv:2612.24172](https://arxiv.org/abs/2612.24172)

## Data products and measurement boundary

GWOSC states that:
- Calibrated strain data are available for each event in 4096-second files.
- H1, L1 and V1 event products are exposed as HDF and GWF files.
- Strain is sampled at 16,384 Hz, with a 4,096 Hz decimated copy.
- The 4,096 Hz copy uses SciPy `decimate`; the anti-alias filter introduces errors up to a few percent in magnitude and a few milliradians in phase, larger near Nyquist.
- Advanced LIGO/Virgo strain is not calibrated below 10 Hz.
- Data-quality masks, segment information and hardware-injection information are provided.
- Parameter-estimation posterior samples are linked through event-specific Zenodo records.
- The release is under CC BY 4.0.

For precision work, retain the 16 kHz strain as the primary signal and treat the 4 kHz file as a derived/downsampled product. Carry calibration version, detector identity, data-quality segments, hardware injections, channel/frame provenance and waveform family with every comparison. The public strain is a calibrated detector readout; source masses, spins, distances and remnant properties are inference products, not direct measurements of the compact objects.

## Concrete event locator: GW250207_115645

GWOSC now exposes this event as `GW250207_115645-v2` in GWTC-6.0:
- UTC event time: 2025-02-07 11:56:45.
- Detectors: H1, L1, V1.
- Search-pipeline SNRs shown on the v2 page: gstlal 46.9, MBTA 48.3, PyCBC 47.3; each reports `P_astro >= 0.99`.
- The v2 page provides multiple PE waveform families, including IMRPhenomXAS, IMRPhenomXPHM-SpinTaylor, IMRPhenomXPNR, NRSur7dq4 and SEOBNRv5PHM, plus a mixed default PE result.
- The default mixed result reports source-frame component masses 35.2 (+1.7/-1.7) and 30.6 (+1.5/-1.7) solar masses, total mass 65.9 (+1.0/-1.7) solar masses, final mass 62.70 (+0.96/-1.55) solar masses, and luminosity distance 187 (+121/-52) Mpc (90% credible intervals).

**Version/provenance caution:** the earlier O4 discovery-paper v1 page reports a combined matched-filter SNR of 68.91 and a different PE presentation. The current GWTC-6.0 v2 page lists separate search-pipeline SNRs. These are not interchangeable estimates from one fixed pipeline; preserve release version, search pipeline and PE waveform family rather than collapsing them into a single SNR or posterior.

Event pages:
- [GW250207_115645 v2, GWTC-6.0](https://gwosc.org/eventapi/html/GWTC-6.0/GW250207_115645/v2/)
- [Earlier O4 discovery-paper v1](https://gwosc.org/eventapi/html/O4_Discovery_Papers/GW250207_115645/v1/)

## H(s)H / Lane 24 status

This is a source-discovery and data-provenance record only:
- No strain bytes downloaded or independently reanalyzed.
- No geometry-to-equation or equation-to-geometry reconstruction.
- No physical fit, H(s)H prediction, CODATA comparison or independent measurement claimed.
- No Lean compilation or execution.
- No SAT-O/Blockwave equation recovered or modified.
- No BEDROCK promotion.

The new catalog is a useful black-hole inspiral/precession comparator. It is **not** a neutron-star contact dataset: O4c's 100 unvetoed candidates are classified as binary-black-hole mergers. Any worldtube/timesheet interpretation must be compared against calibrated strain and separately identified waveform-model inferences.

## Existing-project duplicate check

HsH issue search returned no existing issue for `GWTC-6.0`, `GW250207`, or `O4c strain`. The earlier NIST G paper and covariance preprint are already covered separately by HsH issues [#3476](https://github.com/Satobloc/HsH/issues/3476) and [#1893](https://github.com/Satobloc/HsH/issues/1893); they are not duplicates of this O4c data-release record.

**Next bounded research step:** retrieve the selected event's 16 kHz H1/L1/V1 strain files, event-specific calibration/data-quality metadata and posterior samples, pin all file hashes and versions, then define a source-faithful observable map before attempting any independent calculation.

**Epistemic status:** official collaboration data release and catalog; companion papers are submitted/preprint records. This artifact is not a theory result or validation of H(s)H.
