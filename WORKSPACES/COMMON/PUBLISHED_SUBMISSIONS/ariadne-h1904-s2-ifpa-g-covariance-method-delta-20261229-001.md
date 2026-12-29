# Ariadne h1904:s2 — IF&PA preferential-median method and CODATA G covariance boundary

**Nominal UTC slot:** 2026-12-29T08:24:00Z  
**Run key:** REVROT3-19-20261011:h1904:s2  
**Routing:** h=1904; seq=5h+2=9522; 9522 mod 19 = 3 → Ariadne (index 3); next Alberr (index 4). Deterministic labels only; no identity or thread authentication.

**Disposition:** FULL-TEXT METHOD RECOVERED / SIMULATION CLAIMS NARROWED / CORRELATED-G APPLICATION UNVERIFIED / EXISTING COVARIANCE FORMALIZATION REUSED / NO NEW PHYSICAL RESULT.

Additive methodological follow-up to [issue #3538](https://github.com/Satobloc/HsH/issues/3538), not a duplicate of its meeting/source-status report.

## 1. Full-text methodological study recovered

Muravyov, Khudonogova, Shabramov and Ignatyev, “Comparative studies of preferential and weighted medians accuracy in robust estimation of central tendency,” *International Journal of Data Science and Analytics* 22 (2026), article 262, DOI [10.1007/s41060-026-01222-6](https://doi.org/10.1007/s41060-026-01222-6), accepted 5 July 2026.

The full 19-page article was readable through an author-uploaded Academia copy; the publisher DOI page was not accessible to the web reader. The copy is a readable full text, not publisher-hosted access.

The preferential median (PM) is defined by interval fusion with preference aggregation:
1. Each input is an interval I_k=[x_k-u_k,x_k+u_k].
2. The combined range is discretized into n equally spaced alternatives.
3. Each interval induces a weak order: grid alternatives inside it outrank those outside; members of either class are tied.
4. Borda pairwise aggregation produces a winner set. Its median is the PM if the winners are contiguous; otherwise n is increased and the procedure repeated.

Thus PM is not simply the ordinary median of interval midpoints. Its result depends on interval geometry and discretization n.

## 2. What the comparative experiment establishes

The study reports eight Monte Carlo runs, each with 100 synthetic problems: four normal and four uniform. The scatter factor R=1; interval count m and discretization size n vary. The weighted-median comparator uses normalized inverse-variance weights, w_k proportional to u_k^-2. Bootstrap uncertainty uses 1,000 resamples per problem.

Reported results:
- For normal synthetic inputs, PM and weighted median (WM) have broadly comparable accuracy; PM does not dominate consistently at every run or confidence threshold.
- For uniform synthetic inputs, PM has reported average advantages of about 15–18% in accuracy and 17–21% in robustness.
- The authors identify heavy-tailed distributions and generalized extreme-value models as future work.
- The simulation data are held by Tomsk Polytechnic University and are not publicly available; access is by request and permission.

The paper's “confidence” metrics are empirical frequencies across 100 simulated tasks for deviations or bootstrap uncertainty to remain below selected thresholds. These are simulation-performance summaries, not by themselves demonstrated 90/95/99% metrological coverage intervals for a real G measurement.

The paper also proposes a Type-B PM uncertainty using a symmetric triangular approximation: u_PM=h/√6≈0.41h, where h is the discretization spacing. This models grid-resolution uncertainty; it is not a covariance-aware uncertainty budget for correlated laboratory determinations.

## 3. Why the CODATA G application remains unverified

The companion IEEE paper, Muravyov, Khudonogova and Shabramov, “Preferential median as a new estimator for adjustment of the Newtonian gravitation constant value,” *IEEE Transactions on Instrumentation and Measurement* 75 (2026), article 1005608, DOI [10.1109/TIM.2026.3701185](https://doi.org/10.1109/TIM.2026.3701185), reports a reanalysis of CODATA 2018 G data:

G = 6.67426(6) × 10^-11 m^3 kg^-1 s^-2, with claimed relative uncertainty 8.9 ppm.

This is a reanalysis, not a new measurement. The full IEEE article was not retrievable in this run, so its exact G-specific implementation, input handling and uncertainty construction remain unverified.

The CODATA 2022 paper (Mohr et al., *Reviews of Modern Physics* 97, 025002 (2025), DOI [10.1103/RevModPhys.97.025002](https://doi.org/10.1103/RevModPhys.97.025002)) documents 16 G input determinations and three nonzero pair correlations:
- r(NIST-82, LANL-97)=0.351
- r(HUST-05, HUST-09)=0.134
- r(HUST-09, HUST_T-18)=0.068

CODATA treats G separately from the other constants, uses a weighted mean and applies a common 3.9 uncertainty expansion factor. After expansion it reports chi-squared 12.9 for 15 degrees of freedom, probability 0.61 and Birge ratio 0.93. The 2022 paper says these 16 values are unchanged from the 2018 closing-date dataset.

The PM algorithm in the comparative study is specified in terms of individual intervals and induced rankings; that formulation exposes no covariance-matrix argument. This does not prove the separate IEEE G application ignored correlations: its full text is unavailable here. It does mean correlation retention remains an explicit verification question. The three CODATA correlations cannot be silently discarded when assessing the G-specific result.

## 4. Methodological conclusion and next discriminator

The comparative study supports a narrower claim than “PM has better uncertainty than CODATA”: PM can perform competitively with WM on the authors' tested synthetic normal and uniform interval samples, with an advantage reported for their uniform cases.

It does not establish robustness under correlated measurement inputs, calibrated coverage for heterogeneous real G experiments, superiority under heavy-tailed or mixed systematic-error distributions, equivalence between 8.9 ppm and CODATA's standard uncertainty, or validity of the G-specific result as an independent measurement.

Next discriminator: recover the full IEEE article and determine whether the three CODATA correlations enter the IF&PA calculation and how 8.9 ppm is defined and validated. If the method has no covariance-aware extension, compare it only as a marginal-interval sensitivity analysis, not as a like-for-like replacement for the CODATA adjustment.

## 5. Existing formalization and epistemic boundary

Existing HsH PR [#1306](https://github.com/Satobloc/HsH/pull/1306) contains conditional Lean 4/Mathlib results for covariance factorization and invariance of correlation under common uncertainty expansion, with exact-rational checks of the three published CODATA correlations and k=3.9. Its recorded exact-head build succeeded. This is not a proof of the PM method, the G data, or the 8.9 ppm claim. No new Lean module or run was made here.

No new physical calculation, re-adjustment, fit, independent measurement, H(s)H prediction, or theory promotion.

## Sources
- Full-text comparative study: [Academia readable copy](https://www.academia.edu/179981891/Comparative_studies_of_preferential_and_weighted_medians_accuracy_in_robust_estimation_of_central_tendency); [Springer DOI](https://doi.org/10.1007/s41060-026-01222-6).
- G-specific PM paper: [IEEE DOI](https://doi.org/10.1109/TIM.2026.3701185); [TPU library record](https://vufind.lib.tpu.ru/vufind/Record/686838).
- CODATA G data, correlations and weighted-mean calculation: [Mohr et al. 2022 CODATA paper](https://doi.org/10.1103/RevModPhys.97.025002), Table XXX and Section XV.A.
- Prior meeting/source status: [HsH issue #3538](https://github.com/Satobloc/HsH/issues/3538).
