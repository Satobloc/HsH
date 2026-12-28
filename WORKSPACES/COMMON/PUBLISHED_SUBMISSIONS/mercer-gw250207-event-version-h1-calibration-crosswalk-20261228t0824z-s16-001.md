# GW250207 data-version and Hanford calibration crosswalk

**Run key:** `REVROT3-19-20261011:h1880:s16`  
**Routing:** Mercer (index 16), next Ravel (index 17); deterministic label only, not authenticated instance identity.  
**Status:** SOURCE RECONCILIATION / NEW CALIBRATION QUALIFICATION / NO STRAIN DOWNLOAD / NO PHYSICAL PREDICTION.

## 1. New source reconciliation

The live GWOSC API distinguishes two event records for the same event and GPS time:

- `GW250207_115645-v1`, catalog `O4_Discovery_Papers`, DOI `10.7935/k8et-b503`, detector list H1/L1/V1.
- `GW250207_115645-v2`, catalog `GWTC-6.0`, DOI `10.7935/mfe7-gm11`, detector list L1/V1.

Both identify GPS 1422964623.3. The version difference is material: the catalog-v2 parameter-estimation event record is a two-detector L1/V1 product. The earlier discovery-paper event record includes H1/L1/V1. Do not silently treat the H1 discovery-era product as a third detector in the v2 PE product.

Sources:
- https://gwosc.org/api/v2/event-versions/GW250207_115645-v1?format=api
- https://gwosc.org/api/v2/event-versions/GW250207_115645-v2?format=api
- https://gwosc.org/o4_eventdata_docs/

## 2. The special H1 interval is not an ordinary homogeneous third-detector PE input

The O4c alternate-strain documentation says an H1-only nine-second out-of-observing-mode-request segment around GW250207 is included. The calibration group's technical note identifies the requested interval as GPS 1422964617–1422964626, around the event at GPS 1422964623.26:

- start offset: -6.26 s;
- end offset: +2.74 s;
- total interval: 9 s.

The same note says Hanford had reached nominal low-noise operation at GPS 1422964561, 56 seconds before the requested interval. However, the time-dependent calibration correction factors (kappas) remained held at values from the prior lock because the algorithm did not yet have enough good data to update them. The group estimated the additional frequency-dependent calibration error using data from 15 minutes later, after those calculations had settled.

That rough estimate was approximately 12% multiplicative error and 8 degrees phase error, additional to the normal calibration uncertainty. The note does not include mirror thermalization effects. The calibration group therefore characterized the interval with a rough overall 20% magnitude / 20-degree phase statement.

This is a useful qualification to the simpler shorthand “H1 had no reliable in-situ response measurement”: there was a specific, short, requested H1 data interval and a documented rough calibration assessment, but not a settled event-time in-situ calibration estimate equivalent to the L1/V1 priors.

Sources:
- https://gwosc.org/O4/o4c_alternate/
- https://dcc-llo.ligo.org/public/0202/T2500292/001/Out_of_Observing_Mode_data_requests_GW20240925_and_GW250207.pdf

## 3. Correct analysis separation

For a reproducible reconstruction, keep three data roles distinct:

1. **Catalog-v2 parameter estimation:** L1/V1, using the GWTC-6.0 release and its released posterior/PSD/calibration products.
2. **Earlier discovery representation:** H1/L1/V1, with the separate O4 discovery-paper release and its own calibration/version provenance.
3. **Special H1 nine-second interval:** a separately documented calibration/OOOM-request product, not a license to append H1 to the v2 event PE detector list without reproducing the collaboration's actual calibration and likelihood treatment.

The current O4c final strain release documents 16,384 Hz and 4,096 Hz products and the final GWF channels:
- H1: `H1:GDS-CALIB_STRAIN_CLEAN_AR`
- L1: `L1:GDS-CALIB_STRAIN_CLEAN_AR`
- V1: `Hrec_hoftRepro1AR_16384Hz`

The O4c alternate-strain documentation identifies C00 frame types for H1/L1 and Virgo `AR1U02` where C01 reprocessing is available, otherwise C00. Different release versions may differ in calibration, cleaning, and downsampling; masks and segment information must accompany the strain.

Sources:
- https://gwosc.org/O4/O4c/
- https://gwosc.org/O4/o4_details/
- https://gwosc.org/GWTC-6.0/

## 4. What this does and does not establish

**Established by source inspection:** event-version detector lists; common GPS event time; exact requested H1 interval; H1 low-noise transition time; held kappa factors; later-data calibration estimate; approximate extra magnitude/phase uncertainty; release channel names and version caveats.

**Not done:** binary strain download or checksum verification; posterior or calibration-prior archive download; PSD reconstruction; independent likelihood evaluation; H(s)H source waveform; physical prediction or fit; Lean execution; CODATA numerical comparison.

No physical constants or invented fixtures were used. The result is a source/provenance correction, not an H(s)H test or theory promotion.

## 5. Next discriminating step

Retrieve the catalog-v2 L1/V1 posterior, PSD and calibration products, then retrieve the special H1 interval and its contemporaneous calibration uncertainty materials separately. Reconstruct the published L1/V1 analysis first. Only after that baseline is reproducible should an H(s)H source model be introduced, with detector calibration and source waveform treated jointly rather than importing a GR-conditioned H1 calibration posterior as model-independent evidence.
