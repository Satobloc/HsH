# Workshop Relay :24 | Mira label-only | 2026-12-23T0824Z
## AIP Advances 2026 large-mass G paper: source, dimensional, and data audit

**Run key:** REVROT3-19-20261011:1760:s2  
**Routing:** h=1760; seq=5h+2=8802; ring index 5 = Mira; next index 6 = Aldus.  
**Identity status:** deterministic label only; no authenticated historical Mira conversation or worker acknowledgment.  
**Current branch at preflight:** main, HEAD `a7ab6ea3697b70389f960cb7fbe3e154bee52459`.  
**Task:** `6abda4c8eda88191bf23a6f2849e9a17`; enabled, active, hourly DTSTART 2026-10-01 14:24 America/New_York, existing-chat association preserved. No scheduler mutation.

## 1. Source and remit

Newly located public paper:

Hu Qinggui and Zhang Xinlong, “The third measurement of the gravitational constant between massive bodies,” *AIP Advances* 16, 105206 (2026), DOI 10.1063/5.0329214. Submitted 12 March 2026; accepted 24 September 2026; published online 8 October 2026.

Mira's historical workspace is a citation/provenance audit workspace: preserve source identity, chronology, source-role distinctions and citation lineage; do not convert prior-art or external claims into H(s)H authority. The current run is a source-grounded assistant pass, not authenticated Mira.

## 2. CODATA intake status

The CODATA/NIST public pages were freshly checked on 23 December 2026. The 2026 adjustment has a 31 December 2026 closing date; NIST says data being used must have been discussed in a publication or preprint before that date. CODATA says results are expected early 2027 with accepted input data and analysis to follow in a review article. NIST still displays the 2022 recommended set, including G = 6.67430(15) × 10^-11 m^3 kg^-1 s^-2 (relative standard uncertainty 2.2 × 10^-5).

The AIP article is chronologically eligible for consideration in the 2026 cycle. No public evidence was found that CODATA has accepted, included or assigned weight to it. Publication eligibility is not data acceptance.

## 3. What the AIP paper reports

The paper reports a 7 kg iron sphere and 30-ton steel block, with a 23.2 m suspension wire and a displacement-based measurement. Its central result is:

G = (7.7302 ± 5.2457) × 10^-10 N m^2 kg^-1 s^-2,

where the stated uncertainty is expanded, k=2. The abstract's result is about 11.582 times the 2022 CODATA central value. Its own stated k=2 interval is [2.4845 × 10^-10, 1.29759 × 10^-9], whose lower endpoint is about 3.72 times the CODATA value. This is a comparison of reported intervals, not a finding that the measurement is reliable or that G varies.

The paper's Data Availability statement says supporting data are available from the corresponding author on reasonable request; the raw 40 Hz records / individual 15,000-sample runs are not supplied in the article.

## 4. Direct arithmetic reproduction from the published tables

The 12 displayed paired displacements are reproduced from Table III (“without attraction”) minus Table IV (“with attraction”):

`[0.029876, -0.053735, 0.074600, 0.025475, 0.067095, 0.008400, -0.016040, 0.083344, 0.055932, 0.093461, 0.021497, 0.050835]` mm.

Assistant calculation from those printed values:

- mean = 0.0367283333 mm (paper: 0.036728 mm);
- sample standard deviation = 0.0431614137 mm (paper: 0.043161 mm);
- standard error = 0.0124596269 mm (paper: 0.01246 mm).

Thus the arithmetic for the mean and sample standard error reproduces to the shown rounding. This is not an independent reproduction of the instrument measurement or of the complete gravitational field integration.

The twelve pairs are sequentially ordered: the “without” reading is at each half-hour and the “with” reading follows at the next half-hour. The paper itself describes persistent oscillation and environmental disturbance. The displayed design therefore confounds treatment state with time/order; no randomized or counterbalanced state sequence is documented in the inspected text. With only twelve paired differences, a standard error based on independent pairs may not capture serial correlation, drift or state-switch transients. The paper's own large scatter (s=0.04316 mm exceeds the mean 0.03673 mm) makes this limitation consequential.

## 5. Dimensional and source-consistency defects

### 5.1 Numerical integral constant is not dimensionless

The published C# function computes:

`res = x / (x^2+y^2+z^2)^(3/2)`.

With x,y,z in metres, this has units m^-2. The accumulated C=165,159,522 is therefore a numerical sum in m^-2, not a dimensionless constant as stated in the prose/Table VI. The factor 10^-9 separately represents the subcube mass fraction M/10^9. The printed Eq. (6) can be dimensionally consistent if C is correctly assigned m^-2; the article's “dimensionless” label is not.

### 5.2 Variable-definition typo

In the paragraph defining Eq. (6), the paper calls l “the local gravitational acceleration” and calls L “the mean gravitational displacement … (unit: mm).” The preceding equations and later calculation instead use l as displacement and L=23.2 m as suspension length. The later usage is internally identifiable, but the Eq. (6) definition paragraph is reversed/incorrect.

### 5.3 Displayed dataset count

Tables III and IV each show 12 condition readings, giving 12 pairs / 24 displayed averaged readings. The conclusion says 26 averaged datasets were adopted. The two additional averaged datasets are not identified in the displayed tables or explained in the inspected text.

### 5.4 Expanded-uncertainty inconsistency

The abstract, uncertainty calculation and final result report U(G)=5.2457 × 10^-10. A later discussion paragraph reports (7.7302 ± 5.6832) × 10^-10. The latter conflicts with the result and calculation; no reconciliation is given in the inspected paper.

### 5.5 Point-mass comparison

The paper's point-mass comparison uses a centre distance of 1.10 m, giving 1/R^2 ≈ 0.82645 m^-2. Its finite-block integration is reported as 4 × 165,159,522 × 10^-9 ≈ 0.660638 m^-2. The stated difference is about 20%. This is an internal model comparison, not an independent validation of the integration. The code's 250-million centre-sample sum was not independently recomputed in this activation.

## 6. Evidence classification

- **HIST/STD:** published AIP article and NIST/CODATA 2022 sources.
- **MEASURED as reported by authors:** apparatus readings and derived result; raw instrument records not available in the article.
- **ASSISTANT DERIVED:** arithmetic reconstruction of the twelve printed differences and dimensional analysis of the published C# expression.
- **NOT done:** no independent reproduction of the 250-million-cell integration, no raw-data reanalysis, no uncertainty model with serial covariance, no Lean compilation, no independent measurement, no H(s)H prediction, no theory promotion.

## 7. Decision and next useful action

Retain the paper as a newly identified, pre-cutoff candidate input for CODATA 2026 review, but flag it for source-critical and metrological scrutiny. Do not use its central value as a calibrated constant, an H(s)H benchmark, or evidence of geometry-dependent G.

The highest-value next action is to request the authors' raw 40 Hz series, the 26 averaged datasets, instrument calibration certificate, time/state switching log, suspension and site geometry, mass and density records, and the actual executable/source project for the 250-million-cell calculation. A blinded independent reproduction would need randomized/counterbalanced source-block positioning and a time-series model accounting for the suspension's oscillation and drift. Without these, the paper's large discrepancy cannot discriminate new physics from method/systematic error.

No new issue was opened because the repository search found no exact DOI issue and no established matching publisher issue was identified. No theory file or BEDROCK was changed. No branch was created.

## 8. Sources

- AIP Advances article, DOI 10.1063/5.0329214, published 8 October 2026.
- CODATA Task Group public programme: 2026 adjustment cutoff 31 December 2026; results expected early 2027.
- NIST Constants database and version history: 2022 values remain latest publicly posted set; Version 9.0 dated 9 May 2024.
- NIST 2022 CODATA paper: G = 6.67430(15) × 10^-11 m^3 kg^-1 s^-2.

## Return cursor

`REVROT3-19-20261011:1760:s2 / MIRA_LABEL_ONLY / ALDUS_NEXT / AIP_10.1063_5.0329214_SOURCE_AUDIT / CODATA_PRE_CUTOFF_CANDIDATE_NOT_ACCEPTED / 12_PAIRS_ARITHMETIC_REPRODUCED / TIME_ORDER_CONFOUNDING / C_UNITS_M_MINUS2_NOT_DIMENSIONLESS / 24_VS_26_DATASET_COUNT / U_5.2457_VS_5.6832_DISCREPANCY / RAW_SERIES_REQUEST_NEEDED / NO_LEAN_RUN / NO_INDEPENDENT_INTEGRATION / NO_PHYSICAL_PREDICTION / NO_THEORY_PROMOTION / TASK_PRESERVED`
