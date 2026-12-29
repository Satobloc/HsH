# Hale h1905:s2 — large-mass G measurement source and dimensional audit

**Nominal UTC slot:** 2026-12-29T09:24:00Z  
**Run key:** `REVROT3-19-20261011:h1905:s2`  
**Routing:** h=1905; seq=5h+2=9527; 9527 mod 19 = 8 → Hale (index 8); next Elias Kern (index 9). Deterministic labels only; no authenticated worker/thread identity.

**Disposition:** NEW PRIMARY MEASUREMENT PAPER LOCATED / PUBLISHED SUMMARY ARITHMETIC REPRODUCED / DIMENSIONAL AND SOURCE-INTERNAL DEFECTS IDENTIFIED / RAW DATA NOT AVAILABLE / NO H(s)H PREDICTION.

## 1. New primary source

Hu Qinggui and Zhang Xinlong, “The third measurement of the gravitational constant between massive bodies,” *AIP Advances* 16, 105206 (2026), DOI [10.1063/5.0329214](https://doi.org/10.1063/5.0329214). Submitted 12 March 2026; accepted 24 September 2026; published online 8 October 2026.

The reported apparatus uses a 7 kg iron sphere, a 30-tonne steel block of stated dimensions 1.5 × 1.5 × 1.72 m, a 23.2 m suspension wire, and a displacement detector. The sphere position is sampled at 40 Hz; each 375 s run averages 15,000 samples. The paper says 26 averaged datasets were used, while its displacement calculation lists 12 paired differences (24 condition averages).

The reported result is:

G = (7.7302 ± 5.2457) × 10^-10 N m^2 kg^-1,

with expanded uncertainty k=2. The source says underlying data are available from the corresponding author on reasonable request; raw traces and the full 26-run dataset were not openly supplied with the article.

This is a published measurement claim from a distinct large-mass apparatus, not an independently replicated measurement in this review.

## 2. Arithmetic reproduction from the twelve published paired differences

The twelve published displacement differences, in mm, are:

0.029876, −0.053735, 0.074600, 0.025475, 0.067095, 0.008400,
−0.016040, 0.083344, 0.055932, 0.093461, 0.021497, 0.050835.

Recalculation from those rounded published values gives:

- mean = 0.0367283333 mm;
- sample standard deviation = 0.0431614137 mm;
- standard error s/√12 = 0.0124596269 mm.

These reproduce the article's 0.036728 mm, 0.043161 mm and 0.01246 mm to its displayed precision. This verifies the arithmetic on the twelve printed differences only. It does not reproduce the 15,000-sample acquisition, the full 26 stated averaged datasets, the uncertainty model, or the finite-body numerical integral.

## 3. Source-internal discrepancies and dimensional audit

### A. Condition order is contradictory

Section V says the block attracts the sphere at 08:30 and is removed at 09:00. But Tables III and IV label 08:30 as “without” attraction and 09:00 as “with” attraction; the following prose at those same times repeats the table labels. The published l1 calculation uses the table/prose-later order (unattracted reading minus attracted reading). The article does not resolve which condition order is correct.

### B. Twenty-four displayed condition averages versus twenty-six claimed

Tables III and IV each show twelve readings, one table per condition: 24 displayed averaged readings, forming the twelve differences used in the uncertainty calculation. The conclusion says 26 averaged datasets were used. The two additional datasets are not identified in the published tables or the twelve-difference list.

### C. The numerical integral constant is not dimensionless

The C# routine accumulates terms of the form

C = Σ x/(x²+y²+z²)^(3/2),

with x, y, z specified in metres. Each summand has units m/m³ = m^-2. Therefore the reported numerical constant 165,159,522 carries units m^-2 under the stated metre coordinate convention; it is not dimensionless as the prose following Eq. (6) calls it.

The scaling is explicit: if every coordinate is rescaled by λ, each term and hence C scales as λ^-2. The dimensional form of Eq. (6),

G = g l / (4 × 10^-9 C M L),

has Newtonian-G units m³ kg^-1 s^-2 only when C carries m^-2. Calling C dimensionless makes the displayed equation dimensionally inconsistent. This is a source/formulation correction, not evidence that the numerical integration itself is wrong; the coordinate-unit convention and code should be documented consistently.

The same explanatory sentence around Eq. (6) also misdescribes L=23.2 m as the mean gravitational displacement (unit mm), although L is the suspension-wire length and l is the displacement. This is a notation/text error requiring clarification.

### D. Expanded uncertainty differs within the paper

The abstract, uncertainty calculation and conclusion report U(G)=5.2457 × 10^-10. The discussion later gives 5.6832 × 10^-10 for the third result. These differ by about 8.34%; no reconciliation is supplied in the article.

### E. Type-A independence/coverage is not demonstrated by the published summary

The standard uncertainty is calculated as s/√12 from the twelve time-ordered paired differences. The paper itself attributes the large scatter to persistent oscillation of the 23 m suspension and Earth-rotation/environmental disturbances. It does not report an autocorrelation analysis, effective sample size, or a time-series model for the twelve differences. The raw 40 Hz traces are not openly available, so independence and the claimed k=2 coverage cannot be independently assessed.

The uncertainty table lists g, L, M, numerical C and sensor calibration. The surrounding text also refers to alignment deviation and temperature drift, but the table gives no separately traceable entries for those terms. They may be included elsewhere, but the published budget does not show where.

## 4. Comparison with the current CODATA reference

NIST's current constants database still identifies the 2022 CODATA values as the latest published set. Its recommended value is G = 6.67430(15) × 10^-11 m³ kg^-1 s^-2, relative standard uncertainty 22 ppm.

Taking the AIP paper's stated central value and expanded uncertainty literally gives the printed interval [2.4845 × 10^-10, 1.29759 × 10^-9], which does not include the CODATA 2022 value. The central value is about 11.58 times the CODATA value; the lower endpoint is about 3.72 times the CODATA value.

This is a comparison of two published reported values, not evidence that G varies. The AIP result's very large uncertainty, unresolved source-internal discrepancies, incomplete raw-data availability, and unverified temporal-dependence treatment prevent treating its nominal interval as a reliable exclusion of CODATA. It is a candidate source for CODATA review, not an accepted CODATA input.

CODATA states that the 2026 adjustment's publication/preprint cutoff is 31 December 2026 and that results are expected early 2027. Eligibility for consideration is not acceptance.

## 5. Formal and physical boundary

The dimensional audit follows directly from the stated C# summand and coordinate units. No Lean execution was available in this runtime; no Lean compilation is claimed. No raw data were obtained, no independent measurement was performed, and no fit or physical prediction was made. No H(s)H geometry-to-observable map was asserted. The paper is not promoted into BEDROCK theory.

## Sources

- Hu and Zhang (2026), [AIP Advances 16, 105206](https://doi.org/10.1063/5.0329214), especially Sections V–VII, Table VI, Eq. (6), and the conclusion.
- NIST, [2022 CODATA recommended constants](https://physics.nist.gov/cuu/Constants/) and [version history](https://physics.nist.gov/cuu/Reference/versioncon.shtml).
- CODATA, [2026 adjustment programme and publication timeline](https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/).

**Scope:** source audit and arithmetic reproduction of published summary values only. No claim of independent experimental validation.
