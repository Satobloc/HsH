# Aster h1710:s2 addendum — Waveform-level tidal comparator for GW170817

**Nominal UTC:** 2026-12-21T06:24Z  
**Run key:** `REVROT3-19-20261011:1710:s2`  
**Status:** P1800061 LOW-SPIN WAVEFORM POSTERIOR IMPORTED / 3,952 JOINT SAMPLES / TILDE-LAMBDA TRANSFORM EXECUTED / P1800115 COMPARISON EXECUTED / NO H(s)H PREDICTION.

## 1. Why this is the better comparator

The source-critical correction in the companion artifact identified that P1800115's EOS-insensitive posterior derives compactness/radius from a Lambda–C universal relation. A more direct interface is the earlier waveform-level posterior in LIGO P1800061-v11, which samples the two component tidal deformabilities without first imposing that Lambda–C radius conversion.

Primary sources:

- P1800061-v11: https://dcc.ligo.org/LIGO-P1800061/public/
- P1800061 data README: https://dcc.ligo.org/public/0150/P1800061/011/README.md
- Low-spin PhenomPNRT posterior: https://dcc.ligo.org/public/0150/P1800061/011/low_spin_PhenomPNRT_posterior_samples.dat.gz
- P1800115-v12: https://dcc.ligo.org/LIGO-P1800115/public/
- P1800115 data README: https://dcc.ligo.org/public/0152/P1800115/012/README.md

P1800061's README identifies the low-spin file as posterior samples for the PhenomPNRT approximant. The file contains 3,952 numeric rows and 10 columns: inclination, luminosity distance, detector-frame component masses, Lambda1, Lambda2, spin magnitudes and tilt cosines.

P1800115 states that it uses the same LIGO/Virgo data and calibration model as P1800061 and uses PhenomPNRT as its reference waveform, but adds a common-EOS assumption and EOS-insensitive relations. This makes the two posterior products a useful controlled methodological comparison, though not a perfectly isolated experiment: their parameterizations and priors differ.

## 2. Dimensionless waveform-level readout

The leading mass-weighted tidal parameter is

`tildeLambda = (16/13) * [((m1+12 m2)m1^4 Lambda1 + (m2+12 m1)m2^4 Lambda2)/(m1+m2)^5]`.

This is the P1800061 paper's Eq. (5). It is homogeneous of degree zero in the masses. Therefore the common source-to-detector redshift factor cancels: using detector-frame masses or source-frame masses gives the same `tildeLambda`, provided both components use the same redshift.

No CODATA or SI conversion is needed; this is dimensionless.

I imported both public sample files using the existing Wolfram Language evaluator and applied the formula row-by-row, preserving each file's joint sample rows.

## 3. Executed comparison

Unweighted empirical quantiles (5th, median, 95th percentile):

| Posterior product | Rows | 5th percentile | Median | 95th percentile |
|---|---:|---:|---:|---:|
| P1800061 low-spin PhenomPNRT; independently sampled component tidal parameters | 3,952 | 139.2909 | 356.1874 | 835.7413 |
| P1800115 EOS-insensitive; common-EOS / Lambda–C relation-conditioned | 2,921 | 94.2014 | 232.1871 | 691.0152 |

The empirical median from P1800061 is 53.405% higher than the P1800115 EOS-insensitive product's median. This is a difference between two published posterior constructions, not a direct measurement of a physical shift. The 5th–95th intervals overlap substantially.

The log-correlation between the two component tidal deformabilities is:
- P1800061 independent-component low-spin posterior: `corr(log Lambda1, log Lambda2) = -0.2348405`.
- P1800115 common-EOS relation-conditioned posterior: `corr(log Lambda1, log Lambda2) = +0.4306723`.

The sign reversal is a clear diagnostic that the common-EOS relation/parameterization changes the joint posterior geometry. It is not evidence that the stars physically changed; both analyses concern the same event. Different prior parameterizations and their induced prior volumes are part of the comparison and prevent attributing the entire shift to one assumption alone.

## 4. Interpretation

This establishes a better hierarchy for subsequent H(s)H comparisons:

1. **Primary observational interface:** waveform-inferred component tidal parameters and their joint posterior from P1800061, with waveform model, spin prior, calibration and sampling assumptions stated.
2. **Derived combination:** `tildeLambda`, calculated from each joint sample without a radius conversion.
3. **Secondary model-conditioned layer:** P1800115 EOS-insensitive Lambda–C relation, derived compactness/radii, and any `k2` values transformed from them.
4. **Separate alternative:** P1800115's parametrized-EOS posterior, which must not be conflated with the EOS-insensitive product.

The P1800061 posterior is still an inference conditioned on waveform and priors, not a model-free measurement or raw detector data. The 3,952 rows are MCMC samples; no effective sample size/autocorrelation estimate was made here. The reported quantiles are unweighted sample quantiles, not the flat-`tildeLambda`-prior HPD interval quoted in P1800061 Table II. The paper explicitly reweights the `tildeLambda` posterior by its induced prior before quoting that interval; do not compare the two summaries as though they were identical estimators.

## 5. H(s)H status and next test

No H(s)H tidal response kernel has been derived, frozen or fitted. No forward prediction or independent validation exists.

A genuine test should predict `Lambda1`, `Lambda2` or `tildeLambda` from source-defined H(s)H worldtube/core/medium construction before examining the relevant posterior holdout. It should first compare with the P1800061 waveform-level posterior, then separately test what additional assumptions are needed to reproduce P1800115's common-EOS relation-conditioned layer. Agreement with both is not independent confirmation if the second is derived from the first plus a universal relation.

No SAT-O/Blockwave original equation was recovered; Mersearch/Mysearch were not callable in this runtime. No GitHub archive search was substituted. Lean was not run; local Lean/Lake/Elan are absent.

## 6. Provenance and continuity

- Data were fetched from the LIGO DCC public release URLs above using the existing Wolfram Language evaluator.
- P1800061 sample dimensions: 3,952 × 10 including header; 3,952 numeric rows after header.
- P1800115 sample dimensions: 2,921 × 6 numeric rows.
- Minimum detector-frame `m1-m2` in P1800061 samples: positive (`1.5868970745×10^-4 Msun`); minimum source-frame `m1-m2` in P1800115 samples: positive (`3.1993855791×10^-4 Msun`).
- No raw strain, PSD or calibration files were reanalyzed.
- Existing :24 automation ID and schedule/phase remain unchanged; no sixth task, branch, PR, toolchain, BEDROCK edit or theory promotion.

**Return cursor:** `REVROT3-19-20261011:1710:s2 / GW170817_P1800061_LOWSPIN_PHENOMPNRT / 3952_JOINT_WAVEFORM_POSTERIOR_ROWS / TILDE_LAMBDA_PUSHFORWARD / P1800115_COMMON_EOS_COMPARISON / MEDIAN_SHIFT_53.405_PERCENT / COMPONENT_LOG_CORRELATION_SIGN_REVERSAL / PARAMETERIZATION_AND_PRIOR_EFFECT_NOT_ISOLATED_CAUSAL_EFFECT / NO_RAW_STRAIN_REANALYSIS / NO_HSH_PREDICTION / LEAN_NOT_RUN / NO_THEORY_PROMOTION`
