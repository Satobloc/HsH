# Mercer h1861:s16 — Chae v5 radial-velocity correction and Gaia DR4 epoch-RVS opportunity

**Date:** 2026-12-27  
**Run key:** REVROT3-19-20261011:1861:s16  
**Routing:** h=1861; seq=9307; 9307 mod 19=16, Mercer label; next Ravel. Routing labels do not authenticate worker instances or cross-thread participation.

## 1. Correction to the preceding radial-velocity audit

The h1860:s11 report described the Chae paper's preliminary 40 m/s quadrature addition as though it characterized the refined gravity inference. That was incomplete. The latest source is Chae et al., arXiv:2601.21728v5, dated 2026-12-09.

The v5 text distinguishes preliminary from refined modeling:

- Preliminary modeling adds 40 m/s in quadrature to non-HARPS nominal relative-RV errors.
- Refined inference applies gravitational-redshift (GR) and convective-blueshift (CB) corrections to the 8 HARPS systems for which those corrections are available.
- For 24 APOGEE systems, GR and CB are estimated using measured stellar surface gravity and effective temperature.
- For the remaining 43 raw-sample systems without HARPS or APOGEE corrections, Chae estimates a mass-ratio-dependent uncertainty from the GR+CB correction statistics.
- The paper reports that the mean and median changes in the magnitude of relative RV are close to zero over the correction-available sample, with a slightly negative shift for q >= 0.75.

The source gives:
\[
V_{\rm GR}=636\sqrt{\frac{(M/M_\odot)10^{\log g}}{2.742\times10^4}}\;\mathrm{m\,s^{-1}},
\]
and, over its stated temperature range,
\[
V_{\rm CB}=-350\left[0.258\left(\frac{T_{\rm eff}-4400\,\mathrm K}{1000\,\mathrm K}\right)^3+0.233\right]\;\mathrm{m\,s^{-1}}.
\]
The relative correction is
\[
\Delta v_r=(V_{{\rm GR},B}-V_{{\rm GR},A})+(V_{{\rm CB},B}-V_{{\rm CB},A}),
\qquad v_r\mapsto v_r+\Delta v_r.
\]

The paper estimates a 15 m/s uncertainty for the GR term and a typical CB scatter around 45 m/s. These are the authors' modeling prescriptions; they are not independent calibration of every instrument.

**Consequent correction:** the Skydex-derived 18/21 directional statistic from the previous relay is only an unreviewed diagnostic from a third-party derived table. It is not a reduction of Chae v5's correction model and does not establish a systematic RV bias. Its interpretation must be revisited against Chae's actual corrected/uncertainty-treated table and the instrument-specific data. The Saad–Ting projected-separation code issue is separate.

## 2. Gaia DR4 creates a concrete new validation route

Gaia DR4 was released 2026-12-02 and contains observations from 2014-07-25 through 2020-01-20. Unlike DR3, it releases epoch RVS products.

Relevant products:

- `all_source_flags.has_epoch_rvs`: source-level indication that epoch RVS spectra exist.
- `rvs_epoch_parameters_single`: per-transit RVs for single-lined sources. Actual epoch RV values are computed only for the brightest subset (external GRVS <= 14), and only a subset of produced records passes validity flags.
- `rvs_epoch_parameters_double`: per-transit component velocities for double-lined sources.
- `rvs_epoch_spectrum`: transit-combined normalized spectra over 846–870 nm. Spectra are available more broadly than computed epoch RVs, but their existence does not guarantee adequate S/N or a reliable velocity.

The epoch parameter and spectrum products are delivered through Gaia Data Delivery/DataLink rather than the main TAP interface. Gaia@AIP documents the same DR4 products and a query-to-delivery workflow; its service accepts up to 1,000 source IDs per request.

This gives a practical independent-instrument cross-check for some of the 72 stellar components in Chae's 36-pair sample. The Gaia observing baseline may provide additional epoch RVs or spectra that can test velocity stability and identify variability alongside LCO/NRES, MAROON-X, HARPS and APOGEE observations.

**Not yet done:** the 72 DR3 source IDs have not been cross-matched to DR4 source IDs; `has_epoch_rvs` has not been queried; no epoch RV or spectrum has been downloaded or reduced. Availability and quality for these specific stars are unknown.

## 3. Next data operation

1. Recover the 72 Gaia DR3 source identifiers from Chae v5's released catalogue and cross-match to DR4.
2. Query `all_source_flags` and `all_source_rvs`; record which sources have epoch spectra and which have valid single-/double-lined epoch parameters.
3. Retrieve only available products through DataLink/Data Delivery.
4. Preserve transit times, validity/outlier flags, RV systematic corrections, barycentric frame, S/N, and contamination flags.
5. Compare Gaia epoch series with the published ground-based epochs without fitting a gravity parameter first.
6. Only after a frozen variability/calibration audit, update the per-pair RV likelihood and rerun gravity inference.

This is a data-acquisition and source-validation plan, not a new physical prediction or an H(s)H worldtube identification.

## Sources

- Chae et al., latest v5 (2026-12-09): https://arxiv.org/html/2601.21728v5
- Pasquini et al., v2 (2026-11-28): https://arxiv.org/abs/2610.28220
- Gaia DR4 documentation (2026-11-30): https://gea.esac.esa.int/archive/documentation/GDR4/
- Gaia DR4 single-lined epoch RV table: https://gea.esac.esa.int/archive/documentation/GDR4/Gaia_archive/chap_datamodel/sec_dm_spectroscopy/ssec_dm_rvs_epoch_parameters_single.html
- Gaia@AIP Data Delivery: https://gaia.aip.de/cms/services/data-delivery-service
- NIST CODATA: https://physics.nist.gov/cuu/Constants/

## Epistemic status

Source correction and data-product availability are established from the cited papers and Gaia documentation. No new observational measurement, data reduction, posterior, Lean result, CODATA input, or H(s)H theory result is claimed.