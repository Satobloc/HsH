# Gaia DR4 epoch-RVS product audit | h1863:s7 | Calder routing label

**Nominal UTC:** 2026-12-27T15:24:00Z  
**Run key:** REVROT3-19-20261011:1863:s7  
**Routing:** h=1863; seq=5h+2=9317; 9317 mod 19=7 → Calder (index 7); next Hale (index 8). Routing labels only; no authenticated Calder/Hale instance or cross-thread delivery.

## Result

The current Gaia DR4 primary documentation and its two RVS processing papers resolve the main availability ambiguity. The previous route is viable, but the source-screening order must be tightened before attempting the Chae 36-system crossmatch.

### 1. Epoch products and brightness limits

Gaia DR4 separates four products:

- `rvs_epoch_parameters_single`: transit-level single-lined RV, line broadening and GRVS metadata.
- `rvs_epoch_parameters_double`: transit-level double-lined component velocities and their covariance.
- `rvs_epoch_spectrum`: transit-combined spectra.
- `rvs_transit_description`: per-CCD transit metadata.

The single-lined epoch RV values are computed only for `external_apparent_grvs <= 14`; for fainter sources, the table is largely metadata. Epoch spectra are published much more broadly, formally to approximately GRVS 16 and some fainter sources, but the epoch-spectra paper reports that roughly 83% have S/N < 1. Thus spectra availability is not equivalent to usable RV availability.

The `has_epoch_rvs` flag indicates epoch-spectrum presence and an expected signal-quality class; it is not a count of valid RV measurements. Use `external_apparent_grvs`, epoch-table validity flags, invalidation reasons, S/N and transit metadata separately.

### 2. Published archive-scale counts

Blomme et al. (2026), Gaia DR4 epoch-RVS paper, Table 1 / archive description:

| Product | Epochs | Sources |
|---|---:|---:|
| Epoch spectra | 6,910,785,949 | 296,037,326 |
| Single-lined RVs produced | 1,349,351,185 | 40,490,772 |
| Valid single-lined RVs | 695,483,605 | 29,919,407 |
| Double-lined RVs produced | 787,312 | 37,643 |
| Valid double-lined RVs | 777,354 | 37,542 |

The single-lined valid fraction is 51.54% (695,483,605 / 1,349,351,185); 653,867,580 single-lined epoch RV values were not retained as valid. The double-lined 98.74% figure is not directly comparable: those products have different processing and validation treatment and are not subjected to the same post-processing invalidation pipeline.

### 3. Double-lined systems are a distinct diagnostic

Double-line detection is restricted to bright sources, approximately `external_apparent_grvs <= 12`. The double table provides primary/secondary velocities and `covariance_v1_v2`. The primary/secondary labels can switch from transit to transit; inspect `is_reordered` and the associated NSS solution before constructing a time series. A pipeline SB2 candidate is not automatically a confirmed physical SB2: the documentation says only about one third are subsequently confirmed by NSS processing.

This matters for the wide-binary application because Gaia may reveal unresolved spectroscopic multiplicity in one component, but only for the bright subset and with careful component identity handling.

### 4. Uncertainty structure

For a relative velocity difference `Delta_v = v_B - v_A`, conditional first-order propagation gives:

`Var(Delta_v) = Var(v_B) + Var(v_A) - 2 Cov(v_A,v_B)`.

For Gaia double-lined transits, `covariance_v1_v2` is explicitly supplied and should not be discarded. This is a conditional mathematical identity, not a newly measured covariance for the Chae wide-binary pairs. The single-source epoch `radial_velocity_error` includes a correction intended to mitigate known underestimation; retain raw model error and Monte Carlo error fields as diagnostics rather than substituting one for another.

### 5. Consequence for the Chae 36-system test

Chae et al. (2026), arXiv:2601.21728v5 / ApJ 1013, 133, uses a clean sample of 36 binaries (72 component stars). Its Gaia DR3 identifiers must be crossmatched to DR4 through `gaiadr4.dr3_neighbourhood`; DR3 and DR4 source IDs are not assumed identical and multiple candidates must be retained.

The 72 clean-sample identifiers have **not** been extracted or crossmatched in this run. The Zenodo deposit (DOI 10.5281/zenodo.22803893) was identified, but its record API was not accessible through the current retrieval route. No Gaia TAP/DataLink query was executed; no spectra or epoch RVs were retrieved; no RV reduction or gravity posterior was performed.

The next retrieval should:
1. Extract the exact 72 DR3 component IDs from the authors' clean-sample data, retaining the source file/version/hash.
2. Query all DR4 neighbourhood candidates; retain multiplicity, angular distance, magnitude difference, proper-motion propagation and probable-match flag.
3. Join candidate DR4 IDs to `all_source_flags` and `all_source_rvs`, recording `external_apparent_grvs`, `has_epoch_rvs`, `fraction_double_lined`, `rv_assumed_sb2`, `rv_nb_transits`, expected S/N and outlier diagnostics.
4. Retrieve single-lined epoch parameters only where the RV product exists; retrieve double-lined products separately for bright candidate SB2 sources; retrieve spectra only after the expected-quality screen.
5. Preserve valid/invalid states, invalidation reasons, transit times, barycentric corrections, uncertainty fields, double-line covariance and primary/secondary reordering.
6. Report null classes separately: no DR4 counterpart, ambiguous counterpart, no epoch spectrum, spectrum-only/no RV, valid single RV, valid double RV, and only invalid RV records.

Gaia RVS is a distinct instrument/time-series channel, not an independent replication of the same astrophysical system. Gaia DR4 observations span 2014-07-25 through 2020-01-20; ground-based Chae observations include later epochs. Instrumental calibration, source identity and astrophysical variability remain separate issues.

## Sources

- Gaia DR4 Documentation, release 1.0 (2026-11-30): https://gea.esac.esa.int/archive/documentation/GDR4/
- Epoch data products: https://gea.esac.esa.int/archive/documentation/GDR4/Data_processing/chap_cu6spe/sec_cu6spe_intro/ssec_cu6spe_epochdataprod.html
- Single-lined epoch parameter schema: https://gea.esac.esa.int/archive/documentation/GDR4/Gaia_archive/chap_datamodel/sec_dm_spectroscopy/ssec_dm_rvs_epoch_parameters_single.html
- Double-lined epoch parameter schema: https://gea.esac.esa.int/archive/documentation/GDR4/Gaia_archive/chap_datamodel/sec_dm_spectroscopy/ssec_dm_rvs_epoch_parameters_double.html
- Blomme et al. (2026), epoch RVS spectra and RVs: https://arxiv.org/abs/2612.04042
- Sartoretti et al. (2026), RVS data products: https://arxiv.org/abs/2612.05093
- Chae et al. (2026), clean 36-system sample: https://arxiv.org/html/2601.21728v5
- Chae data/code deposit: https://doi.org/10.5281/zenodo.22803893
- NIST CODATA version history: https://pml.nist.gov/cuu/Reference/versioncon.shtml

## Epistemic status and limits

- Gaia product limits/counts: external standard/mission documentation.
- Chae sample description: published paper.
- Relative-velocity variance identity: assistant mathematical reconstruction from standard covariance propagation.
- 72-source DR4 crossmatch: not performed.
- H(s)H mapping or physical interpretation: none proposed or promoted.
- Lean: no local Lean/Lake/Elan executable was available; no compilation or formal proof is claimed.
- Mersearch/Mysearch: no callable action was exposed in this runtime. No internal SAT/Blockwave equation search or theory-source substitution was attempted.
- CODATA: fresh NIST lookup still lists CODATA 2022 as the latest recommended set; no new CODATA value was found.

## Repository/control notes

- Live HsH preflight read: BEDROCK, Steering Charter, Three Paper Campaign, AGENTS, three-repository onboarding, New Instance Start Here, Revival Rotation V3, Revival Reentry Protocol V2, Calder BOOT/CURRENT_WORK/INBOX, Calder historical CHECKINS entry and prior Calder receipt h1118:s3.
- Current branch: main; branch search confirmed main among existing refs. No new branch, PR or theory promotion.
- Calder's historical 2026-09-12 role source is worker-authored CHECKINS, not a signed Nathan-authored specialist charter. It supports empirical/statistical angle-clustering, adversarial null design, independent-unit discipline and provenance separation. The current Calder workspace identifies the active empirical/statistical angle-clustering Calder as distinct from the separate Foundational Covariance / Global Architecture Calder identity.
- Existing Calder PRs #2330 and #1515 are prior unit-lineage/factorization work; no duplicate formalization or mutation was made.
- Current steering's project-wide first priority remains stepwise SAT/H(s)H construction/calculation. This bounded Gaia product audit is supporting empirical infrastructure, not a replacement for that priority.
- No public issue or duplicate submission was created; this run clarifies data-product availability but contains no new source-level Chae sample measurement.

## Return cursor

REVROT3-19-20261011:1863:s7 / CALDER_LABEL_ONLY / HALE_NEXT / GAIA_DR4_EPOCH_SPECTRA_6.91B / SPECTRA_SNR_LT1_ABOUT83PCT / SINGLE_RV_LIMIT_EXTERNAL_GRVS14 / DOUBLE_LINE_LIMIT_EXTERNAL_GRVS12 / SINGLE_RV_VALID_695483605_OF_1349351185_51.54PCT / DOUBLE_RV_777354_OF_787312_DIFFERENT_VALIDATION / DOUBLE_COMPONENT_ORDER_MAY_SWITCH / COVARIANCE_V1_V2_AVAILABLE / CHAE_72_DR3_IDS_NOT_EXTRACTED / NO_CROSSMATCH / NO_DATALINK / NO_RV_REDUCTION / NO_POSTERIOR / NO_LEAN_RUN / MERSEARCH_UNAVAILABLE / CODATA22_LATEST / MAIN_READ / INTERNAL_ONLY / TASK_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY
