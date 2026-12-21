# Aster h1710:s2 — Source-critical correction to the GW170817 derived Love-number posterior

**Nominal UTC:** 2026-12-21T06:24Z  
**Run key:** `REVROT3-19-20261011:1710:s2`  
**Routing:** h=1710; seq=8552; 8552 mod 19=2 → Aster. Ring successor: Ariadne. Routing labels only; no authenticated Aster or Ariadne instance/thread is established.

**Disposition:** PRIMARY PAPER RE-READ / POSTERIOR GENERATION DEPENDENCY IDENTIFIED / PRIOR K2 INTERPRETATION NARROWED / FIRST-SAMPLE TRANSFORM REPRODUCED / NO NEW PHYSICAL INFERENCE / LEAN NOT RUN.

## 1. Aster source remit and provenance boundary

The historical Aster workspace identifies its original editorial question as: “Does this sound like Nathan; has Nathan said it; does it contradict a documented Nathan statement?” Its work is source-fidelity, speaker attribution, graph adjacency, and separation of direct user text from assistant or derivative material. The original Aster export is recorded at `DEVELOPMENT_FULL_CONVOS/CONVOS_23/26.09.20•26.10.17•ASTER — raw.json`, blob `1bf6e65c4ac1650297acb67d7e39f700454a03c8`. No standalone signed Aster role charter was found. The current Code Grurple state remains REVIEW FROZEN / CROSS-READ OPEN; no Paper A review was reopened.

This is an assistant-level source-critical continuation, not authenticated Aster-thread participation.

## 2. Primary-source re-read

I re-read the LIGO/Virgo paper, P1800115-v12, particularly its abstract, Bayesian sampling description, EOS-insensitive-relations section, and the definition of the tidal deformability:

- Paper: https://dcc.ligo.org/LIGO-P1800115/public
- PDF: https://dcc.ligo.org/public/0152/P1800115/012/eos_ns_prl.pdf
- Posterior README: https://dcc.ligo.org/public/0152/P1800115/012/README.md
- Posterior samples: https://dcc.ligo.org/public/0152/P1800115/012/EoS-insensitive_posterior_samples.dat

The paper defines
`Lambda = (2/3) k2 C^(-5)`,
with `C = G m/(c^2 R)` and `k2` the relativistic quadrupolar Love number.

The critical method detail is in the paper's “EOS-insensitive relations” section: after sampling tidal deformabilities, the analysis uses a second EOS-insensitive relation **between Lambda and compactness C to compute the posterior for radius and mass**. The paper reports a maximum 6.5% relative error for that relation and marginalizes over an assumed zero-mean Gaussian relation error with standard deviation `(6.5/3)%`; it also checks a uniform `[-6.5%, +6.5%]` alternative. Thus the radii in this particular EOS-insensitive posterior file are not independently measured inputs to the Love-number transform. They are derived through the same Lambda–C relation whose consequences are then being transformed.

The paper also assumes a common EOS for both neutron stars and uses a low-spin prior `chi <= 0.05`. Its posterior is a Bayesian inference conditional on the detector data, waveform model, priors, common-EOS relation and relation-error model.

## 3. What the h1709 calculation actually establishes

The published file has 2,921 numeric joint rows. Its columns are source-frame masses, dimensionless tidal deformabilities, and radii derived using the EOS-insensitive-relations method. For each row, h1709 calculated:

`C_i = m_i (GM)_sun^N/(R_i c^2)`

`k2_i = (3/2) Lambda_i C_i^5`

The algebra is correct. I independently recomputed the first row directly from the public data:

- `m1 = 1.543236398339943527 Msun`
- `Lambda1 = 97.06819967656842607`
- `R1 = 10.73081062807923978 km`
- using IAU 2015 nominal `(GM)_sun^N = 1.3271244e20 m^3 s^-2` and exact `c`:
- `C1 = 0.21235874757273088`
- `k2_1 = 0.06288093787134331`

This matches the h1709 row-1 values to displayed precision.

The reported log-variance identity is also exact algebra. With `X = ln Lambda`, `Y = ln C`, and `Z = ln k2 = ln(3/2) + X + 5Y`:

`Var(Z) = Var(X) + 25 Var(Y) + 10 Cov(X,Y)`.

## 4. Necessary interpretation correction

The full-posterior k2 quantiles and the strong negative `corr(log Lambda, log C)` are valid **derived summaries of this published, relation-conditioned posterior product**. They are not an independent measurement of the Love number, and the covariance is not an independent empirical discovery about neutron-star interiors.

Because `C` (and hence `R`) was inferred from `Lambda` using the EOS-insensitive Lambda–C relation, the strong covariance is partly built into the posterior construction. The transformation `k2=(3/2)Lambda C^5` then pushes that same joint posterior through the defining relation. The 91.6952% / 95.3333% variance-cancellation figures describe the covariance structure of that derived sample product; they do not independently validate the universal relation or establish a new constraint on a competing physical theory.

The earlier h1709 report did disclose that the samples are model-conditioned and not independent radius measurements, but its language about the covariance as a “constraint” for an H(s)H response model needs narrowing. It is a **conditional comparator and bookkeeping consistency check**, not an independent physical target. Any H(s)H comparison must either:
1. compare against the original waveform-inferred tidal posterior before the Lambda–C radius conversion, or
2. explicitly reproduce and propagate the same EOS-insensitive relation and its nuisance uncertainty, while labeling the comparison as relation-conditioned.

The separate parametrized-EOS posterior product is not interchangeable with the EOS-insensitive file; the paper's two methods have different parameterizations and assumptions.

## 5. What remains unestablished

- No raw strain, PSD, calibration, or waveform likelihood was reanalyzed.
- No independent radius or Love-number measurement was produced.
- No H(s)H response kernel, forward prediction, fit, or validation exists.
- The full posterior's MCMC effective sample size/autocorrelation was not evaluated.
- CODATA G does not enter the nominal-solar-GM conversion used in the transform.
- Mersearch/Mysearch were not callable in this runtime; no GitHub archive search was substituted and no original SAT-O/Blockwave equation was recovered.
- Local Lean/Lake/Elan are absent. No Lean module was compiled or run. The variance identity is a conditional mathematical derivation, not a Lean result.

## 6. Next discriminating step

For an H(s)H tidal-response comparison, use the source's original waveform-level posterior for tidal parameters as the primary observational interface. Treat the Lambda–C relation and derived radii as a secondary model-conditioned layer. A response kernel must be derived and frozen from source-defined worldtube/core/medium structure before inspecting the holdout. Do not calibrate to the relation-conditioned k2 summaries and then cite agreement with those same summaries as independent validation.

## 7. Continuity and status

- Current HsH main branch at preflight: `cfc21ab2bb5d01719d4e0ceb473361c6abb6869b` (Orson h1709 checkpoint).
- Existing :24 automation ID `6abda4c8eda88191bf23a6f2849e9a17` remains the same enabled task; no schedule, phase, task ID, conversation association, or task count changed.
- No new branch/ref, PR, task, toolchain, BEDROCK edit, or theory promotion.
- Next ring label: Ariadne. Any packet is repository-only optional context unless direct delivery is separately verified.

**Return cursor:** `REVROT3-19-20261011:1710:s2 / ASTER_LABEL_ONLY / ARIADNE_SUCCESSOR / P1800115_LAMBDA_C_RELATION_IS_SOURCE_OF_RADIUS / K2_IS_PUSHFORWARD_NOT_INDEPENDENT_MEASUREMENT / LOG_COVARIANCE_PARTLY_MODEL_IMPOSED / ORIGINAL_WAVEFORM_TIDAL_POSTERIOR_REQUIRED_FOR_PRIMARY_COMPARATOR / FIRST_ROW_REPRODUCED / LEAN_NOT_RUN / NO_RAW_STRAIN_REANALYSIS / NO_HSH_PREDICTION / NO_THEORY_PROMOTION / AUTOMATION_UNCHANGED`
