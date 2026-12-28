# GWTC-6.0 propagation test: what it constrains, and what it does not

**Prepared:** 2026-12-28 06:24 UTC. **Scope:** public-source interpretation of the LVK GWTC-6 cosmology paper. This is not an H(s)H prediction or independent reanalysis.

## 1. The new result

The LVK collaboration's December 14, 2026 preprint, *GWTC-6: Constraints on the Cosmic Expansion Rate and Modified Gravitational-Wave Propagation* (arXiv:2612.23218; LIGO-P2600315-v9), analyzes 303 standard sirens: GW170817 as one bright siren plus 302 dark sirens. The sample is selected using FAR < 0.25 yr^-1; 61 of the dark sirens are O4c events.

Its baseline combined result is H0 = 71.9 (+8.8/-6.3) km s^-1 Mpc^-1 (median and 68.3% equal-tailed interval), using FullPop-4.0 and luminosity-weighted DES r-band galaxy information under flat LCDM.

For modified propagation it tests two parameterizations of the GW/EM luminosity-distance ratio:
- phenomenological Xi0-n;
- running effective Planck mass alpha_M, with alpha_M(z) = c_M / E(z)^2.

The GR limits are Xi0 = 1 and c_M = 0. Under the FullPop-4.0 spectral-siren baseline, the paper reports Xi0 = 1.1 (+0.4/-0.3), n = 3.2 (+4.1/-2.4), and c_M = 0.7 (+1.4/-1.3). The authors conclude that they find no evidence for a departure from GR in GW propagation.

## 2. Important qualification: this is a propagation-only test

The paper explicitly assumes:
- luminal GW propagation speed;
- no modifications to GW generation or to the waveform at source;
- flat-LCDM expansion history for the modified-propagation comparison;
- Planck-2015 Omega_m,0 = 0.3065 in the baseline.

Thus it tests a restricted propagation sector, not arbitrary modified gravity, not altered compact-binary generation, and not an alternative local worldtube geometry. A null result here cannot be promoted to a general rejection of H(s)H generation hypotheses.

The authors also report model sensitivity. For FullPop 3 Peaks and B-spline mass models, c_M = 0 lies outside the 68.3% interval but inside the 90% interval; after considering multiple mass models they explicitly do not interpret this as evidence for a GR departure. The Xi0 = 1 GR value remains within the 68.3% interval for all three mass models.

## 3. The data model matters

The analysis uses hierarchical Bayesian population inference. In schematic form,

p({d_i}|Lambda) ∝ xi(Lambda)^(-N_obs) × product_i integral dtheta [p(theta|d_i,Lambda)/pi_PE(theta)] p_pop(theta|Lambda).

Here xi(Lambda) is the detection-selection fraction estimated with simulated signal injections; p_pop is the assumed source-population model; and the source posterior samples are reweighted by their PE priors. The dark-siren analysis additionally uses line-of-sight galaxy redshift priors, including a model for galaxies missing from the catalog.

The collaboration uses two independent pipelines, icarogw and gwcosmo. Strongly-modeled mass populations give tighter constraints but are more exposed to population-model misspecification; the weakly modeled B-spline alternative yields weaker but consistent H0 constraints.

This is exactly why a future H(s)H comparison must keep population assumptions, selection effects, calibration, waveform-family systematics and propagation assumptions separate.

## 4. Conditional mathematical correspondence

Under the paper's flat-LCDM assumptions and its chosen alpha_M ansatz, it gives the asymptotic/low-redshift matching relations

ln Xi0 = [c_M/(6 Omega_Lambda)] ln(1/Omega_m),
n = -3/ln(Omega_m).

These are model-specific correspondence relations, not a universal equivalence between the two parameterizations. The paper notes that Xi0-n has an additional redshift-shape parameter n, whereas the alpha_M ansatz fixes the redshift evolution through the assumed dark-energy density.

No Lean 4 compilation was performed in this run. No new formalization is claimed. The algebraic correspondence is extracted from the cited paper and remains conditional on its stated cosmological and propagation assumptions.

## 5. Lane 24 relevance

This is a valuable independent standard-physics benchmark for cosmological propagation, but it is not yet a direct H(s)H test. To compare fairly, an H(s)H forward model would need to state separately:
1. source-generation modifications, if any;
2. propagation law and its redshift dependence;
3. mapping from the model's observable amplitude to an inferred luminosity distance;
4. selection effects and population assumptions;
5. independent event-level data and covariance.

The paper's result constrains only the particular propagation parameterizations under its source-GR and background-cosmology assumptions. It does not supply the missing H(s)H source or propagation maps.

## Sources

- LVK collaboration, arXiv:2612.23218 (submitted 2026-12-14): https://arxiv.org/abs/2612.23218
- LIGO DCC, P2600315-v9: https://dcc.ligo.org/LIGO-P2600315-v9/public
- Full paper, PDF: https://zga-arxiv.unionpdf.com/pdf/2612.23218
- GWTC-6.0 data release: https://gwosc.org/GWTC-6.0/
