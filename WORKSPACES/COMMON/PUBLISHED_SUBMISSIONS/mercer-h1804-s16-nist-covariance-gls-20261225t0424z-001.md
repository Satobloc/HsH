# Mercer h1804:s16 - NIST/BIPM finite-body torsion-balance covariance audit

**Nominal UTC:** 2026-12-25T04:24:00Z
**Run key:** REVROT3-19-20261011:1804:s2
**Classification:** ASSISTANT_RECONSTRUCTION / MEASURED-SUMMARY-RECONSTRUCTION / NO_HSH_PREDICTION / NO_LEAN_RUN

## 1. Routing and identity

h=1804; seq=5h+2=9022; 9022 mod 19=16: Mercer (index 16), next Ravel (index 17). Deterministic routing only; no authenticated worker/thread participation or cross-thread delivery is claimed.

Mercer's historical source pointer is the October 1 user-role message in *Quantum Gravity and Experiments*, conversation 6a3a2037-3698-83ea-924d-2cb8c4ac7701, raw blob d828fef5352045cb4d9486fdbeabd04043c4c119. It supports equations, dimensional analysis, constitutive physics and coarse-graining. No standalone signed specialist charter was found. The current Code Grurple roster identifies Mercer with independent Paper A/B presentation QA; that does not authenticate the ring label. The supplied Lane 24 prompt governs this run.

## 2. Live control preflight

Read current main copies of BEDROCK.md (blob 3b70786aa358ab70f5ebf94ebe668591785d1082), AGENTS.md (aa3bb242e03ed27b04a38dd321732d2e84a605ae), Steering Charter (a69832642d2ee1fd724f6fb614eda56b077d7470), Three Paper Campaign (8ec8c9f105cc5796aa0e70f62fcbf4210704d563), New Instance Start Here (941c51abf7173c453e45f0369c2012f7700d4b91), Revival Rotation V3 (50957d2df678cb04c94b7c4a89a737870c14b4db), Phase Steering (3f2dea395c7cd2f59282e82c3fba020031f69229), Mercer README (59745f25e904cc696f78f5062a319fabc0da022d), prior h1802:s6 receipt (67291449d8f8b518ff853e3e1b306f51116c349c), and latest prior main commit h1803:s4 Morrow (9f4d4a9fafc602fdc5d38ddb5d2ace99b7bec87f).

The December 16 Steering Charter makes stepwise SAT construction in natural units and w=ct, followed by H(s)H conversion, the project priority. This bounded Lane 24 operation uses an actual measured finite-body rotating system as a standard-physics comparator; it does not displace that priority or promote theory premises.

The saved task was independently read: ID 6abda4c8eda88191bf23a6f2849e9a17, enabled/active, hourly America/New_York DTSTART 2026-10-01T14:24, existing-chat mode, Geometry phase preserved. Current run 4a22662c-acfc-832d-8ca9-b447ddd9f8ff was in_progress with chat_ref=null. No scheduler mutation or sixth task.

## 3. Measured system and source hierarchy

Primary reference: S. Schlamminger et al., "Redetermination of the gravitational constant with the BIPM torsion balance at NIST," *Metrologia* 63 (2026) 025012, DOI 10.1088/1681-7575/ae570f, published 2026-04-16.

- Final NIST-hosted paper: https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075
- DOI/version of record: https://doi.org/10.1088/1681-7575/ae570f
- NIST publication page: https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist

The NIST landing page still displays 6.67366(20) x 10^-11 and printed relative uncertainty 3.0 x 10^-6; the displayed absolute uncertainty divided by its central value is about 3.0 x 10^-5. The final published PDF and DOI record agree on G=(6.67387 +/- 0.00038) x 10^-11 m^3 kg^-1 s^-2, relative standard uncertainty 5.7 x 10^-5. The PDF/DOI author list includes Antonio Possolo, omitted from the NIST landing-page author list. The cause of the metadata mismatch is not established; preserve it as a conflicting metadata surface, not as a corrected paper value.

The BIPM Mark II torsion balance was shipped to NIST in 2016. The reported torque data were collected 2024-01-24 through 2024-06-22. Four cylindrical source masses sit on a rotating carousel 90 degrees apart; four cylindrical test masses sit on a suspended torsion disk. With relative azimuth Delta-phi = phi_s - phi_t, the paper's finite-body torque representation is:

N(Delta-phi) = G * (8 m_s m_t / R_s) * Gamma(Delta-phi),

where Gamma is a dimensionless mass-integration factor computed from measured component geometry. This is not a point-mass-only calculation. Free-deflection and electrostatic-servo modes provide distinct readout chains.

Table 16 gives four configuration-level results:

| Configuration | G (x 10^-11 m^3 kg^-1 s^-2) | Relative standard uncertainty (ppm) |
|---|---:|---:|
| Copper servo | 6.673642 | 23.2 |
| Copper free deflection | 6.674021 | 30.3 |
| Sapphire servo | 6.672637 | 37.5 |
| Sapphire free deflection | 6.673636 | 93.9 |

Table 18 gives the correlation matrix in the same order:

~~~text
             Cu-servo  Cu-free  Sa-servo  Sa-free
Cu-servo       1.00     0.42     0.38     0.12
Cu-free        0.42     1.00     0.23     0.23
Sa-servo       0.38     0.23     1.00     0.25
Sa-free        0.12     0.23     0.25     1.00
~~~

## 4. New covariance and GLS reconstruction

Using the rounded relative standard uncertainties s=(23.2,30.3,37.5,93.9) ppm and correlation matrix R, the relative covariance matrix C_ppm=diag(s) R diag(s), in ppm^2, is:

~~~text
             Cu-servo  Cu-free  Sa-servo  Sa-free
Cu-servo       538.240  295.243  330.600  261.418
Cu-free        295.243  918.090  261.338  654.389
Sa-servo       330.600  261.338 1406.250  880.312
Sa-free        261.418  654.389  880.312 8817.210
~~~

The rounded correlation matrix eigenvalues are approximately (0.500, 0.766, 0.902, 1.832), positive at displayed precision. The covariance eigenvalues in ppm^2 are approximately (341.082, 835.895, 1512.671, 8990.142).

Using the absolute covariance built from the published central values and relative uncertainties, a generalized least-squares common mean **without** configuration-specific dark uncertainty and **without** the CODATA-centered Bayesian prior gives:

- GLS mean: 6.6736111 x 10^-11 m^3 kg^-1 s^-2.
- GLS standard uncertainty: 1.4154 x 10^-15 m^3 kg^-1 s^-2 (about 21.21 ppm).
- Residual statistic: chi-square=25.04 for 3 degrees of freedom.
- Naive Gaussian covariance-only tail probability: about 1.52 x 10^-5.

This is an assistant reconstruction from rounded published summary tables, not a new measurement, raw-data reanalysis or the paper's estimator. It diagnoses substantial overdispersion under a covariance-only model. The authors explicitly discuss the unexplained servo/free offset and add configuration-specific "dark uncertainty" in a Bayesian hierarchical model.

The paper models G_j=mu+lambda_j+epsilon_j, with configuration-effect covariance Sigma_ij=tau_i tau_j R_ij. The prior for mu is Gaussian, centered on CODATA 2022 G=6.67430 x 10^-11, with standard deviation 9 x 10^-15 (about 134.85 ppm). The tau_j terms have independent half-Cauchy priors with medians scaled by an expert reliability ranking. The final 6.67387 +/- 0.00038 result is therefore a prior- and model-dependent posterior consensus, not a simple inverse-variance average. The paper reports -6.4 x 10^-5 relative to CODATA and p=0.29 after stated uncertainties.

The covariance-aware free-minus-servo and difference-in-differences calculations already published in HsH issues #2282/#2284 were not repeated. This run adds the full rounded covariance matrix and covariance-only GLS/overdispersion diagnostic.

## 5. Geometry-to-equation assessment

The forward standard-physics map is source-grounded: measured finite-body geometry and relative carousel/pedulum angle determine Gamma(Delta-phi); Gamma and measured torque difference determine inferred G. The paper includes measured geometry, numerical mass integration, two readout methods, shared uncertainty inputs and configuration correlations.

The reverse map is not unique from four scalar G estimates alone. A reverse reconstruction requires component geometry, density maps, alignment, readout calibration and full covariance, not merely the consensus constant.

No source-grounded H(s)H worldtube/timesheet response map to this apparatus was found. No H(s)H prediction, fit, residual model, independent holdout or physical equivalence is claimed. This is a finite-body rotating benchmark, not evidence for rope universality or a new gravitational mechanism.

## 6. CODATA and public-data status

NIST's current version history still identifies CODATA 2022 Version 9.0 as the latest published recommended set. The CODATA 2026 adjustment input cutoff is 2026-12-31, with results expected in early 2027. Publication before the cutoff does not by itself establish acceptance into the 2026 adjustment.

No raw acquisition time series, complete calibration files or independent holdout dataset were retrieved. Published tables are the data used for this summary-table reconstruction. No H(s)H physical calculation or observational validation was performed.

The current GWOSC O4c release remains the 2026-12-16 release; no newer public strain release was found. It is not needed for this torsion-balance calculation.

## 7. Formalization and tooling

A definite mathematical statement is available for Lean formalization: for positive diagonal D and symmetric positive-definite R, the congruence transform D R D is positive definite. The eigenvalue check above is numerical, not a formal proof.

The runtime has no lean, lake or elan executable. No Lean module was compiled or run. Existing work was checked before proposing tools: issues #2282/#2284 already contain covariance-aware contrast and identifiability work; #3476 already contains the NIST source correction and finite-body system summary; existing Math Hopper, Whirligig and Lean work remains separate. No new tool, fork, dependency, branch or PR was created.

The SciSpace paper-agent call could not run in this non-interactive automation context; primary NIST/IOP sources were read directly. Mersearch/Mysearch were not invoked; no exhaustive internal SAT/H(s)H archive search is claimed. Direct GitHub reads were limited to known control/document paths, not used as a substitute archive search.

## 8. Disposition

MEASURED_SYSTEM_IDENTIFIED / FINITE_BODY_FORWARD_MAP_SOURCE_GROUNDED / TABLE_COVARIANCE_RECONSTRUCTED / GLS_OVERDISPERSION_DIAGNOSTIC / NIST_METADATA_CONFLICT_RECONFIRMED / CODATA22_LATEST / RAW_ACQUISITION_DATA_NOT_RETRIEVED / NO_HSH_PREDICTION / LEAN_NOT_RUN / NO_THEORY_PROMOTION

Existing issue #3476 is reused; no duplicate issue is appropriate. This report is submitted to its existing publisher intake. Publication is not claimed until publisher confirmation and independent artifact readback are observed.
