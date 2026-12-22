# h1749:s7 — NIST/BIPM four-configuration covariance diagnostic

**Nominal UTC:** 2026-12-22T21:24Z  
**Routing label:** Calder (ring index 7); successor Hale (index 8).  
**Execution identity:** source-grounded assistant execution; routing does not authenticate a historical Calder thread or instance.

## Scope and provenance

This is an empirical/statistical audit of the published NIST replication of the BIPM torsion balance, not a theory derivation. External source: Schlamminger et al., *Metrologia* 63 (2026) 025012, published 2026-04-16, DOI 10.1088/1681-7575/ae570f. The source tables used are Table 16 (four determinations and standard uncertainties) and Table 18 (their correlation matrix). Table 19 gives the authors' posterior dark-uncertainty and configuration-effect estimates.

Source URLs:
- https://iopscience.iop.org/article/10.1088/1681-7575/ae570f
- https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist
- https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/

## Published inputs

Values of G are expressed in units of 10^-11 m^3 kg^-1 s^-2.

| Configuration | G | Relative standard uncertainty (ppm) |
|---|---:|---:|
| Copper servo | 6.673642 | 23.2 |
| Copper free | 6.674021 | 30.3 |
| Sapphire servo | 6.672637 | 37.5 |
| Sapphire free | 6.673636 | 93.9 |

The Table 18 correlation matrix is:

```text
R = [[1,    .42, .38, .12],
     [.42, 1,   .23, .23],
     [.38, .23, 1,   .25],
     [.12, .23, .25, 1   ]]
```

For this reconstruction, the absolute standard uncertainty of row i is u_i = G_i × ppm_i × 10^-6 in the displayed G units, and C_ij = u_i R_ij u_j.

## Primary-budget-only common-mean diagnostic

I evaluated the generalized least-squares common-mean model:

[
hatmu = \frac{\mathbf{1}^{T}C^{-1}y}{\mathbf{1}^{T}C^{-1}\mathbf{1}},
\qquad
u(\hat\mu)=\left(\mathbf{1}^{T}C^{-1}\mathbf{1}\right)^{-1/2}.
]

Results, using the published rounded central values and Table 18 uncertainties/correlations:

- GLS common mean: 6.6736110636
- Formal standard uncertainty under this model: 0.0001415391
- Generalized residual statistic: chi-square = 25.0384 for 3 degrees of freedom
- Upper-tail probability: p = 1.516 × 10^-5

Units for the first two quantities are 10^-11 m^3 kg^-1 s^-2.

**Interpretation:** the published primary uncertainty/covariance model alone does not describe the scatter of the four configuration estimates under a single common-mean model. This is a diagnostic of over-dispersion, not an alternative recommended value of G. It is consistent with the authors' explicit decision to add configuration-specific “dark uncertainty” terms.

This calculation is a reconstruction from published summary statistics, not a reproduction of the paper's full Bayesian posterior. The latter requires the full posterior sampling procedure, priors, and posterior draws; Table 19 medians/point estimates cannot simply be substituted into GLS and claimed to reproduce Equation (64).

## Paired servo/free contrasts

Using the Table 18 correlations and marginal uncertainties:

| Campaign | Free minus servo (displayed G units) | Standard uncertainty | Standardized difference |
|---|---:|---:|---:|
| Copper | +0.000379 | 0.00019637 | +1.930 |
| Sapphire | +0.000999 | 0.00061392 | +1.627 |

Both paired contrasts have the same sign: servo is lower than free-deflection in both test-mass campaigns. They are not independent of each other, and these pairwise standardized differences should not be combined as independent tests. The global GLS residual statistic is the appropriate four-configuration diagnostic under the stated covariance model.

The paper reports the direct torque differences as approximately 1.8 pN m for copper and 2.1 pN m for sapphire, each with approximately 0.3 pN m uncertainty. It also reports that a comparable behavior appeared in the Mark II apparatus. The authors discuss a possible servo-related thermal torque but report no significant time-dependent effect in the test they performed; the origin remains unresolved.

## What the authors' dark-uncertainty treatment adds

The paper models each configuration as:

[
G_j = \mu + \lambda_j + \varepsilon_j,
]

where λ_j is a configuration-specific effect and ε_j is the primary measurement error. The λ vector is assigned a multivariate normal model with covariance built from configuration-specific scales τ_j and a correlation matrix. The τ_j use independent half-Cauchy priors with reliability-ranked scales. The prior for μ is Gaussian and centered on CODATA 2022.

Table 19 reports posterior summaries:
- Copper servo: dark uncertainty 7.24 × 10^-15 SI; configuration effect −2.03 × 10^-15 SI.
- Copper free: 5.08 × 10^-15 SI; +0.976 × 10^-15 SI.
- Sapphire servo: 22.0 × 10^-15 SI; −12.0 × 10^-15 SI.
- Sapphire free: 10.2 × 10^-15 SI; −1.57 × 10^-15 SI.

The published final consensus is Equation (64):
[
G=(6.67387\pm0.00038)\times10^{-11}\ \mathrm{m^3\,kg^{-1}\,s^{-2}}.
]

This remains the authors' Bayesian consensus, not the simple GLS diagnostic above. The posterior is explicitly informed by a CODATA-centered prior; do not treat it as a wholly independent scalar datum for an unqualified external weighted average.

## Current public-source check — 2026-12-22

A fresh search found no later CODATA 2026 release. CODATA's public programme page still states a closing date of 2026-12-31 and results early 2027. NIST's constants database still identifies the 2022 CODATA values as the latest recommended set.

The NIST publication landing page still displays 6.67366(20) × 10^-11 and eight authors, whereas the final IOP journal article and NIST news article display 6.67387(38) × 10^-11 and the nine-author list including Antonio Possolo. This is an unresolved NIST landing-page metadata/version mismatch; this report does not infer why it persists.

## Limits and status

- **Measured:** the four experimental configuration estimates and torque contrasts as published.
- **Calibrated/evaluated:** the source paper's geometry, instrumentation and primary uncertainty budget.
- **Assistant reconstruction:** the primary-budget-only GLS common-mean diagnostic and paired contrast standardizations above.
- **Authors' model output:** Bayesian consensus and dark-uncertainty summaries.
- **Not performed:** raw time-series reanalysis, independent reconstruction of posterior draws, a new measurement, H(s)H prediction, physical fit, Lean formalization or validation of any H(s)H premise.
- Lean/Lake/Elan are not installed in this execution environment; no Lean run is claimed.
- No original SAT-O/Blockwave equation was searched for, changed or promoted.

## Next bounded step

If the full posterior audit is pursued, obtain the authors' complete model implementation and the exact data/priors/posterior-draw workflow, then independently reproduce Equation (64) and Table 19. Keep this separate from any H(s)H interpretation. For the theory programme, this dataset remains an external measured benchmark only.

## Execution integrity

The :24 automation was read back during this run: ID `6abda4c8eda88191bf23a6f2849e9a17`, enabled/active, existing-chat mode, VEVENT DTSTART 2026-10-01 14:24 America/New_York with hourly RRULE. No schedule, phase, ID, prompt, or enabled-state mutation; no sixth task.
