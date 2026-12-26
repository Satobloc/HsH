# Hale h1829:s8 — source-critical audit of arXiv:2608.21758

**Run key:** REVROT3-19-20261011:1829:s8  
**Nominal slot:** 2026-12-26T05:24:00Z  
**Routing:** h=1829; seq=5h+2=9147; 9147 mod 19=8 → Hale (index 8); next Elias Kern (index 9). Deterministic labels only; no instance/thread authentication.

**Classification:** EXTERNAL-LITERATURE SOURCE CRITIQUE / ASSISTANT RECONSTRUCTION / ARXIV PREPRINT v1 / NO INDEPENDENT MEASUREMENT / NO SAT-H(s)H IMPORT / NO THEORY PROMOTION.

## 1. Source and observational basis

T. D. Le, “Probing Variations of Newton's Constant in Strong Gravitational Fields,” arXiv:2608.21758v1, submitted 22 August 2026: https://arxiv.org/abs/2608.21758. Version inspected: v1; peer-review status not established in this bounded search.

The preprint analyzes 120 ultraviolet Ni V absorption lines in an HST/STIS spectrum of white dwarf G191-B2B and reports
\[
\dot G/G=(-0.014\pm0.016)\times10^{-15}\ {\rm yr}^{-1},
\]
at a quoted dimensionless potential of order \(10^4\).

Its cited atomic-data source is Hamdi et al., “Stark broadening data for ultraviolet lines of Ni V,” *MNRAS* 528 (2024), 6347, published 7 February 2024: https://academic.oup.com/mnras/article/528/4/6347/7603402. That paper calculates Stark widths and shifts for 120 Ni V UV lines. It is not itself a release of the HST/STIS observational time series and does not establish statistical independence of the 120 line measurements.

## 2. Central inference: the reported secular rate is an extrapolation

The preprint uses the model relation
\[
\frac{\Delta G}{G}
=
\left[\frac85 R+\frac25(1+S)\right]\frac{\Delta\alpha}{\alpha}.
\]
It then explicitly converts the inferred \(\Delta G/G\) to \(\dot G/G\) by **assuming linear temporal evolution over the age of the universe** (Section II).

That is a model-dependent extrapolation, not a direct measurement of a time derivative from this spectrum.

For a linear model \(G(t)=G_0+\dot G(t-t_0)\),
\[
\frac{\Delta G}{G_0}
=
\frac{\dot G}{G_0}\Delta t
\]
holds only after specifying the interval \(\Delta t\) and the linear-history assumption. A single-epoch spectrum supplies no temporal baseline by itself. Dividing an inferred offset by the age of the universe assumes a particular history and reference epoch; it does not observe that history.

The spectrum may, subject to line-shift modelling and calibration, constrain line-dependent shifts or \(\Delta\alpha/\alpha\). The mapping to \(\Delta G/G\) depends on \(R,S\) and the adopted unification model. The further conversion to \(\dot G/G\) adds the cosmological linear-history assumption. These are distinct inferential layers and should not be compressed into “a high-precision measurement of \(\dot G/G\).”

## 3. Prior and parameter-description inconsistencies

The inspected v1 text describes \(R,S\) in conflicting ways:

- Section II first calls them externally motivated inputs.
- The same section later calls them free phenomenological parameters and discusses uniform priors.
- A later Bayesian description gives Gaussian priors with means \(R=273\), \(S=630\), and standard deviations 86 and 230.
- A preceding sentence reports \(R=273\pm86\), \(S=603\pm230\).

The \(S=603\) versus \(S=630\) discrepancy and the external-input / uniform-prior / Gaussian-prior descriptions require reconciliation against the typeset PDF and any corrected version before the posterior can be reproduced.

The preprint assumes independent Gaussian errors for individual line redshifts. The inspected text does not provide a line-level covariance matrix demonstrating independence despite shared spectrum, wavelength calibration, laboratory wavelength data and common atomic/Stark-model inputs. This is an unresolved uncertainty-model question, not proof of a particular covariance.

The HTML-rendered Table 1 displays negative entries in a column labelled \(\sigma_{\dot G/G}\). A standard uncertainty cannot be negative. Because this was observed in HTML extraction and not verified against the typeset PDF or source TeX, classify it as a **table-rendering/integrity discrepancy requiring PDF verification**, not a confirmed defect in the underlying numerical table.

## 4. Geometry and observation map

The claimed chain is:
\[
\text{HST/STIS spectrum}
\to\text{line centroids}
\to\text{line-specific residual shifts}
\to\Delta\alpha/\alpha
\to\Delta G/G\;(R,S)
\to\dot G/G\;(\text{linear cosmic-time assumption}).
\]

Ordinary gravitational redshift is a potential-dependent shift; it is not by itself temporal variation of \(G\) or variation of \(\alpha\). The analysis must separate common gravitational and kinematic offsets from transition-dependent shifts using explicit atomic sensitivity coefficients, laboratory wavelengths and a covariance-aware calibration model. The inspected description does not establish an independent time baseline.

No H(s)H worldtube/timesheet map is present. No Kerr-associated worldtube, responsive-medium law, rope mechanics or SAT/Blockwave equation is imported.

## 5. Epistemic status

- **Observed as described:** a single-epoch HST/STIS spectrum and fitted Ni V line positions. Raw flux/time-series and calibration products were not independently retrieved.
- **Atomic input:** published Ni V Stark widths/shifts from the 2024 MNRAS calculation.
- **Calibrated/modelled:** laboratory wavelengths, line-profile fits, stellar/gravitational/kinematic decomposition and line-error model.
- **Inferred:** \(\Delta\alpha/\alpha\), then \(\Delta G/G\), conditional on atomic and unification assumptions.
- **Extrapolated:** \(\dot G/G\), conditional on linear temporal evolution over a cosmological age.
- **Not established:** a directly observed secular rate, independent measurement of \(G\), validated strong-field \(\dot G/G\) bound or H(s)H prediction.

The preprint predates the 31 December 2026 CODATA input cutoff, but is a model-dependent variation constraint rather than a new determination of recommended \(G\). No evidence was found that CODATA accepted it as an input.

## 6. Formalization and next discriminating work

The conditional linear-model identity is elementary:
\[
G(t)=G_0+\dot G(t-t_0)
\Longrightarrow
\frac{\Delta G}{G_0}=\frac{\dot G}{G_0}\Delta t.
\]
A Lean theorem could formalize this implication under explicit nonzero-\(G_0\), fixed-rate and time-interval assumptions. It would verify only encoded algebra, not astrophysical interpretation or the chosen cosmic-time baseline.

No Lean executable (lean, lake, elan) is installed; no Lean module was compiled or run and no proof is claimed.

Next checks: inspect typeset PDF/source TeX and any v2/correction; recover HST/STIS flux and calibration provenance; establish line-specific sensitivity coefficients and shared covariance; test whether any independent temporal or multi-object baseline exists. Without these, the reported rate remains a conditional extrapolation.

## 7. Duplicate and control checks

- Public HsH issue search for 2608.21758 and the exact title returned no existing issue. This is a public-issue duplicate check only, not archive-wide Mersearch absence.
- Adjacent existing reports inspected: milligram torsion-pendulum #3473 and #3478; NIST G metadata discrepancy #3122; NIST Table 15/CODATA prior-dependence #1438. This white-dwarf preprint is a distinct subject.
- Mersearch/Mysearch callable actions were not exposed. No Mersearch result is claimed; the arXiv v1 and cited MNRAS article were read directly as external sources.
- No new branch, tool, dependency, fork, paid service, SAT-O/Blockwave equation edit, Lean PR, manuscript edit or theory promotion.
- No raw observational data or independent measurement was acquired.

**Disposition:** NEW_EXTERNAL_PREPRINT_CRITIQUE / DOTG_RATE_IS_MODEL_DEPENDENT_COSMIC_AGE_EXTRAPOLATION / R_S_PRIOR_TEXT_INCONSISTENT / TABLE_SIGMA_HTML_REQUIRES_PDF_CHECK / LINE_COVARIANCE_UNESTABLISHED / NO_DIRECT_TIME_BASELINE / NO_CODATA_INPUT_ACCEPTANCE / NO_LEAN_RUN / NO_HSH_MAP / NO_THEORY_PROMOTION.
