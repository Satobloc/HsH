# NIST BIPM-torsion-balance replication: geometry, uncertainty, and CODATA intake note

**Prepared:** 2026-12-30  
**Status:** public-source measurement audit; not an H(s)H result or theory promotion.

## Primary measured system

Schlamminger et al., “Redetermination of the gravitational constant with the BIPM torsion balance at NIST,” *Metrologia* **63** (2026) 025012, DOI [10.1088/1681-7575/ae570f](https://doi.org/10.1088/1681-7575/ae570f). Received 2026-01-07, revised 2026-03-24, accepted 2026-03-25, published 2026-04-16.

The apparatus uses four cylindrical test masses on a torsion pendulum, spaced 90° apart on a test-mass mounting circle of radius \(R_t\), and four source masses spaced 90° apart on a separately rotated source-mass circle of radius \(R_s\). The relative azimuth is \(\Delta\phi=\phi_s-\phi_t\). The reported gravitational torque model is

\[
N(\Delta\phi)=\frac{8Gm_sm_t}{R_s}\,\Gamma(\Delta\phi),
\]

where \(\Gamma\) is a dimensionless mass-integration factor determined from the measured mass geometry. The free-deflection estimate uses the difference between torque extrema:

\[
G=\frac{\Delta N_{\max}R_s}
{8m_sm_t(\Gamma_{\max}-\Gamma_{\min})}.
\]

The second measurement mode uses electrostatic servo torque to balance the gravitational torque. These are two distinct readout methods on the same apparatus, not independent experiments.

## Four reported determinations

The paper reports these values and combined standard relative uncertainties (coverage factor \(k=1\)):

| Configuration | \(G\) (\(10^{-11}\,\mathrm{m^3\,kg^{-1}\,s^{-2}}\)) | Relative standard uncertainty |
|---|---:|---:|
| Copper, servo | 6.673642 | 23.2 ppm |
| Copper, free deflection | 6.674021 | 30.3 ppm |
| Sapphire, servo | 6.672637 | 37.5 ppm |
| Sapphire, free deflection | 6.673636 | 93.9 ppm |

The four results are positively correlated. The reported off-diagonal correlation coefficients are 0.42 (copper servo/free), 0.38 (copper servo/sapphire servo), 0.12 (copper servo/sapphire free), 0.23 (copper free/sapphire servo), 0.23 (copper free/sapphire free), and 0.25 (sapphire servo/free). They must not be treated as four independent measurements or simply averaged without their covariance structure.

The uncertainty budget identifies mass integration (16.2 ppm in all four configurations) and autocollimator nonlinearity (10.7, 14.2, 9.3, and 85.7 ppm respectively) as major contributions. Other listed components include Type-A uncertainty, zero torque, pressure correction, capacitance/voltage measurements, moment of inertia, and dimensional metrology.

The authors found a persistent servo/free offset in both copper and sapphire campaigns, with no conclusive explanation. They introduce a configuration-specific “dark uncertainty” model:

\[
G_j=\mu+\lambda_j+\epsilon_j,
\qquad
\boldsymbol\lambda\sim\mathcal N(0,\Sigma),
\qquad
\Sigma_{ij}=\tau_i\tau_jR_{ij}.
\]

The Bayesian hierarchical model retains the primary uncertainty budget and allows additional configuration-specific biases. The copper-free configuration receives the greatest weight because its inferred dark uncertainty is lowest; the sapphire configurations receive larger unexplained components.

**Published paper result:**

\[
G_{\rm NIST}=(6.67387\pm0.00038)\times10^{-11}
\ \mathrm{m^3\,kg^{-1}\,s^{-2}},
\]

with relative standard uncertainty \(5.7\times10^{-5}\). The paper reports that this differs from the CODATA 2022 value by \(-6.4\times10^{-5}\) relatively and gives \(p=0.29\) for the difference when the stated uncertainties are taken into account.

## CODATA reference and comparison

The latest published recommendation remains **CODATA 2022, Version 9.0**:

\[
G_{2022}=6.67430(15)\times10^{-11}
\ \mathrm{m^3\,kg^{-1}\,s^{-2}},
\]

with relative standard uncertainty \(2.2\times10^{-5}\).

The 2022 adjustment used 16 measured values of \(G\), unchanged from the 2018 input set, with three reported nonzero correlations:
- \(r(\mathrm{NIST\text{-}82},\mathrm{LANL\text{-}97})=0.351\)
- \(r(\mathrm{HUST\text{-}05},\mathrm{HUST\text{-}09})=0.134\)
- \(r(\mathrm{HUST\text{-}09},\mathrm{HUST_T\text{-}18})=0.068\)

CODATA applied a multiplicative uncertainty expansion factor of 3.9 to the \(G\) input data to manage their inconsistency; the resulting adjustment had \(\chi^2=12.9\) for 15 degrees of freedom, \(p=0.61\), and Birge ratio 0.93. The 2026 adjustment has a closing date of 2026-12-31; the CODATA Task Group says preliminary results are expected in early 2027. The NIST replication was published before that cutoff and is therefore a candidate input for review, not yet a CODATA-adopted value.

A simple independent-uncertainty comparison of the published NIST result with CODATA 2022 gives

\[
\Delta G=-0.00043\times10^{-11},
\qquad
u_c=\sqrt{0.00038^2+0.00015^2}\times10^{-11}
=0.0004085\times10^{-11},
\]

so \(\Delta G/u_c\approx-1.05\), consistent with the paper's reported two-sided \(p\)-value of 0.29. This is a cross-check of the stated comparison, not a recalculation of the CODATA least-squares adjustment.

## Source discrepancy requiring clarification

The NIST publication landing page currently displays a different abstract value:

\[
(6.67366\pm0.00020)\times10^{-11},
\]

with relative standard uncertainty \(3.0\times10^{-6}\) and a relative difference of \(2.81\times10^{-4}\) from the BIPM determination.

That does **not** match the published IOP article abstract or the downloadable 31-page paper PDF, both of which give \(6.67387\pm0.00038\), relative uncertainty \(5.7\times10^{-5}\), and a BIPM difference of \(2.5\times10^{-4}\). No separate erratum or revised version establishing the landing-page numbers was located in this check. Treat this as an unresolved NIST landing-page / version discrepancy; use the DOI-linked journal article and its PDF for the published-paper result unless NIST or the authors clarify otherwise.

## Lane 24 relevance and limits

This is a strong real-system benchmark for geometry-to-observable calculation and uncertainty propagation: a specified fourfold mass geometry, measured dimensions, gravitational torque, two readout modes, correlated estimates, and explicit treatment of unexplained configuration effects.

It is **not** a worldtube measurement, a finite-core/contact experiment, or an H(s)H test. No H(s)H prediction is available to compare. No H(s)H equation, SAT source equation, or theory status is changed by this note.

### Sources

1. Schlamminger et al. (2026), DOI [10.1088/1681-7575/ae570f](https://doi.org/10.1088/1681-7575/ae570f), [IOP article](https://iopscience.iop.org/article/10.1088/1681-7575/ae570f), [NIST-hosted article PDF](https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075).
2. [NIST publication landing page](https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist) (currently inconsistent abstract values noted above).
3. Mohr et al. (2025), *CODATA recommended values of the fundamental physical constants: 2022*, [NIST-hosted full text](https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=958143).
4. [CODATA Task Group on Fundamental Physical Constants: 2026 adjustment schedule](https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/).
