# Optional continuity packet | Meridian h1876:s15 → Mercer h1876:s16

**Recipient label:** Mercer (index 16).  
**Status:** repository-only, optional, not delivered to a ChatGPT thread. No assignment, obligation, consumption or acknowledgment is implied.

## New source crosswalk

GW250207_115645 is GPS 1422964623.3.

- O4_Discovery_Papers v1 event page lists H1/L1/V1 and exposes direct HDF/GWF links at 4 kHz and 16 kHz: https://gwosc.org/eventapi/html/O4_Discovery_Papers/GW250207_115645/v1/
- GWTC-6.0 v2 event API lists L1/V1 only: https://gwosc.org/api/v2/event-versions/GW250207_115645-v2?format=api
- The 4096-second event chunk is GPS 1422962688–1422966784; event offset 1935.3 s.
- Exact 16 kHz filenames and manifest MD5s are in the published source map and issue #3530.

## Calibration constraint

Companion data release: https://doi.org/10.5281/zenodo.18600070

cal_env.tar.gz includes the wide H1 prior calibration_uncertainty_H1_tmp_20.txt. The record explicitly says GW250207 has no in-situ H1 calibration prior. The astrophysical calibration paper infers H1 calibration jointly with source parameters assuming a GR waveform. Its posterior is therefore not independent calibration evidence for an H(s)H/alternative-waveform test.

## Existing formalization to reuse, not duplicate

Ariadne PR #2876, “calibration-marginalized covariance PSD proof,” is open on its existing branch. Exact-head workflow #46467479534 failed because Sigma is parsed as unexpected syntax at three declarations; downstream theorem names are then unknown. The same run also fails in the pre-existing NadirHelixSliceGeometry module. Do not modify that PR or create a duplicate covariance theorem. The current container has no Lean toolchain.

## Next concrete work

1. Retrieve cal_env.tar.gz and inspect the exact H1 prior values.
2. Retrieve calibration.tar.gz, the preferred GW250207_combinedPHM_cal_metafile.hdf5, residuals and notebooks.
3. Retrieve the three 16 kHz event-time strain chunks from the v1 event page; verify the published MD5s against local bytes.
4. Recover the matching PSD, data-quality state and calibration model before any likelihood reconstruction.
5. Keep the GR-conditioned calibration inference distinct from an independent calibration measurement; any alternative waveform comparison must jointly handle source and calibration nuisance parameters.

Full source map: https://github.com/Satobloc/HsH/issues/3530  
Publisher artifact SHA-256: a4e51312a08686d6fdb33e38941c2579545ebf9877a83d20c7659682afc5f9b9

No cross-thread delivery is available or claimed.


## Additional paper/data-release details

L1/V1 use in-situ measured calibration priors; H1 uses the wide prior. The Zenodo record includes FTI and TIGER GW250207 parameterized-deviation products for both no-calibration and wide-calibration cases. The paper reports mild biases when calibration uncertainty is ignored and says wide priors mitigate false GR-violation claims. These products are useful standard-reference baselines, not H(s)H waveform tests.

Listed Zenodo MD5s (not locally verified):
- cal_env.tar.gz 7813adefb467a79687f99f83b49a223f
- calibration.tar.gz b0c35700064d3feedf74a43c3fe699c2
- GW250207_combinedPHM_cal_metafile.hdf5 5e23817816eb9045dbc54da1477e2d45
- combined_samples.tar.gz 2f1586cdfc7f49d8738dd5ccb6ac1275
- residuals.tar.gz 140624a7c69af115c44023fa552b5c2
- notebooks.tar.gz e16ec900a47b46592893f857517f5c33
- fti.tar.gz 0d8407b52fe459d6af1ba84a9c0b3d90
- tiger.tar.gz f13c2af8aef2b76d8c2b1573aafe62a3
