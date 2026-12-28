# GW250207_115645: GWTC-6.0 search/PE SNR reconciliation and waveform-systematics addendum

**Prepared:** 2026-12-28 05:24 UTC. **Scope:** public-source crosswalk supplement to the existing GW250207 O4c calibration source map (publisher issue #3530). No binary data were retrieved or analyzed; no H(s)H prediction or independent physical calculation is claimed.

## 1. The apparent SNR discrepancy is a statistic distinction

The GWTC-6.0 results paper distinguishes offline search-pipeline statistics (Table 2) from parameter-estimation waveform results (Table 5).

For GW250207_115645, Table 2 lists the LV detector pair and offline search network matched-filter SNRs:
- GstLAL: 46.9
- MBTA: 48.3
- PyCBC: 47.3

Table 5 lists parameter-estimation SNR = 68.9 for each of four waveform models, also labeled LV:
- IMRPhenomXPHM-SpinTaylor
- NRSur7dq4
- SEOBNRv5PHM
- IMRPhenomXPNR

The paper's introductory statement that the event had SNR 68.9 is therefore consistent with its Table 5 PE result; it is not the Table 2 search-pipeline SNR. Do not interpret 48.3 versus 68.9 as a detector-set difference or a calibration shift. They are reported in different analysis contexts.

## 2. Waveform-model systematics are explicitly non-negligible for one parameter

The GWTC-6.0 paper identifies six O4c events exceeding at least one adopted waveform-systematics threshold. For GW250207_115645:
- Effective inspiral spin: D_JS = 0.06 nat.
- Credible-interval non-overlap metric: xi-bar = 0.21.
- Adopted thresholds: D_JS >= 0.05 nat, Delta >= 0.3, or xi-bar >= 0.2.

The paper states that crossing a threshold does not invalidate the result; it means waveform-dependent effects should be considered when interpreting the affected parameter. For GW250207, IMRPhenomXPNR favors a lower chi_eff than the other three models, although chi_eff remains tightly constrained.

Table 5 reports:
| Waveform | chi_eff (median, 90% symmetric CI) | chi_p (median, 90% symmetric CI) |
|---|---:|---:|
| IMRPhenomXPHM-SpinTaylor | 0.01 (+0.04/-0.04) | 0.07 (+0.21/-0.05) |
| NRSur7dq4 | 0.01 (+0.03/-0.03) | 0.05 (+0.14/-0.04) |
| SEOBNRv5PHM | 0.01 (+0.04/-0.03) | 0.06 (+0.05/-0.04) |
| IMRPhenomXPNR | -0.00 (+0.03/-0.05) | 0.07 (+0.17/-0.05) |

This is a published waveform-model systematic, not an H(s)H result and not evidence of a GR violation. It is a useful known-physics benchmark for any alternative waveform: statistical posterior width, calibration uncertainty and waveform-family variation must remain separately reported.

## 3. Event-version and data-quality boundaries

- O4_Discovery_Papers v1 lists H1/L1/V1.
- GWTC-6.0 v2 lists L1/V1.
- GWOSC says the O4 discovery-paper data can contain preliminary data-quality segments and calibration; updated versions are included in catalog-paper releases when available.
- The O4c alternate strain page notes a 9-second H1 out-of-observing-mode segment around this event. This is a data-quality fact to retain, not by itself a demonstrated explanation of every event-version difference.
- The v1 and v2 event-version strain-files API endpoints each return zero early-release entries. The legacy v1 event page nevertheless exposes early HDF/GWF links. For a final catalog comparison, use the final O4c bulk release and catalog-matched PE products rather than treating early v1 files as a transparent substitute.

## 4. Current posterior locator

The GWTC-6.0 v2 parameter API points to the combined PE HDF5:
`IGWN-GWTC6p0-31a88669f_20-GW250207_115645-combined_PEDataRelease.hdf5`

Zenodo file endpoint:
https://zenodo.org/api/records/24406113/files/IGWN-GWTC6p0-31a88669f_20-GW250207_115645-combined_PEDataRelease.hdf5/content

Companion record DOI: 10.5281/zenodo.24406112.

The binary endpoint was attempted in this run but could not be retrieved. The parameter API and published PDF remain readable. No local checksum or posterior-file parsing is claimed.

## Sources

1. GWTC-6.0 results paper, LIGO-P2600202-v6 (compiled 2026-12-15), especially Table 2, Table 5 and the waveform-systematics discussion:
   https://dcc.ligo.org/public/0207/P2600202/006/gwtc-6_results_arxiv.pdf
2. GWTC-6.0 v2 event record:
   https://gwosc.org/api/v2/event-versions/GW250207_115645-v2?format=api
3. GWTC-6.0 v2 parameter results (nine search/PE entries):
   https://gwosc.org/api/v2/event-versions/GW250207_115645-v2/parameters?format=api
4. O4 Discovery Paper data-release documentation, including the preliminary-data caveat:
   https://gwosc.org/o4_eventdata_docs/
5. O4c alternate strain release, including final frame channels and the H1 9-second out-of-observing-mode segment:
   https://gwosc.org/O4/o4c_alternate/
6. GWTC-6.0 data release, published 2026-12-16:
   https://gwosc.org/GWTC-6.0/

**Epistemic status:** source-verified collaboration search/PE distinction and published waveform-systematics result; no raw strain retrieval, independent PE, calibration reconstruction, Lean run, H(s)H geometry-to-equation map, or physical prediction. Next: retrieve catalog-matched posterior and final O4c strain/PSD/calibration products, then perform a version-matched joint likelihood comparison.
