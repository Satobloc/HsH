# Aster h1748:s2 — NIST/BIPM torsion-balance geometry-to-torque source audit

**22 December 2026 · nominal 20:24Z**  
**Status:** source equations transcribed from the final journal PDF; rounded-table reconstruction executed; two source-quality discrepancies isolated; no H(s)H prediction.

## 1. Source authority and version discrepancy

Primary source: Schlamminger et al., “Redetermination of the gravitational constant with the BIPM torsion balance at NIST,” *Metrologia* 63 (2026) 025012, DOI [10.1088/1681-7575/ae570f](https://doi.org/10.1088/1681-7575/ae570f). The journal PDF says received 7 January, revised 24 March, accepted 25 March, published 16 April 2026. The final PDF names Antonio Possolo among nine authors and reports
\[
G=(6.67387\pm0.00038)\times10^{-11}\ \mathrm{m^3\,kg^{-1}\,s^{-2}},
\]
with relative standard uncertainty \(5.7\times10^{-5}\).

The NIST publication landing page instead displays \(6.67366\pm0.00020\) in the same units, relative uncertainty \(3.0\times10^{-6}\), and lists eight authors, omitting Possolo. NIST's April 16 news article and the final IOP journal PDF agree on \(6.67387\pm0.00038\). This is a **version/metadata mismatch**, not established as a simple typo. The final journal PDF is used below; the landing-page discrepancy remains recorded, not silently overwritten.

## 2. Source-defined geometry and forward map

Four source masses and four test masses occupy two mounting circles with fourfold azimuthal symmetry. Let \(\Delta\phi=\phi_s-\phi_t\), \(\eta=R_t/R_s\). The paper's torque equation is
\[
N(\Delta\phi)=G\frac{8m_sm_t}{R_s}\Gamma(\Delta\phi,\eta). \tag{26}
\]

Its point-mass potential expansion retains even Legendre degrees after the four-source sum. Differentiating to torque cancels the remaining odd-index terms, leaving
\[
\Gamma(\Delta\phi,\eta)=
\sum_{l=1}^{\infty}\eta^{4l}
\left[P_{4l}^{1}(\cos\Delta\phi)-P_{4l}^{1}(\sin\Delta\phi)\right]. \tag{27}
\]

The leading term is proportional to \(\eta^4\). At fixed \(R_t\), the prefactor contributes \(R_s^{-1}\), so the leading far-separation scaling is
\[
N\propto Gm_sm_t\frac{R_t^4}{R_s^5}.
\]
This is the geometric multipole suppression produced by the fourfold arrangement, not a new H(s)H law.

The measured torque difference between opposing extrema is
\[
\Delta N=G\frac{16m_sm_t}{R_s}\Gamma_{\max},
\]
using \(\Gamma_{\min}\simeq-\Gamma_{\max}\). The extrema are separated by 37.67 degrees.

The two readout chains are distinct:

- Free deflection: \(\Delta\phi_t=\Delta N_{\max}/(\partial^2E_{\rm pot}/\partial\phi_t^2)\), with \(\omega_0^2=(\partial^2E_{\rm pot}/\partial\phi_t^2)/I\). The paper's Eq. (10) then expresses \(G_f\) using \(\omega_0^2\), geometry, \(I_{\rm disk}\), and the measured equilibrium-angle shift.
- Electrostatic servo: \(G_s=R_s\Delta\langle N_{\rm el}\rangle/(16m_sm_t\Gamma_{\max})\), with the finite-loop residual elastic torque \(\kappa\Delta\phi_t\) added as a correction.

The servo torque is built from measured capacitance gradients and calibrated RMS voltages. The paper explicitly notes the ideal infinite-gain assumption in its compact equation and the finite-gain correction in the apparatus.

## 3. Executed reconstruction from published aggregate inputs

Inputs are from the paper's Table 2 (average masses and mounting radii) and Table 15 (measured torque differences and configuration-specific \(\Gamma_{\max}\)). Convert to SI before substitution:
- Copper: \(m_s=11.19168\,\mathrm{kg}\).
- Sapphire: \(m_s=5.01560\,\mathrm{kg}\).
- Test mass: \(m_t=1.150156\,\mathrm{kg}\).
- Copper 0-degree source mounting radius: \(R_s=0.2139642\,\mathrm m\).
- Copper 0-degree \(\Gamma_{\max}=0.485637\).

For each row I independently evaluated
\[
G_{\rm row}=\frac{\Delta N\,R_s}{16m_sm_t\Gamma_{\max}}.
\]

| Configuration | Reconstructed \(G\) (\(10^{-11}\) SI) | Table 16 published \(G\) (\(10^{-11}\) SI) | Difference |
|---|---:|---:|---:|
| Copper servo, mean of 0/120/240° rows | 6.67366851 | 6.673642 | +3.97 ppm |
| Copper free, mean of 0/120/240° rows | 6.67403229 | 6.674021 | +1.69 ppm |
| Sapphire servo | 6.67264038 | 6.672637 | +0.51 ppm |
| Sapphire free | 6.67364286 | 6.673636 | +1.03 ppm |

The close agreement is a reproducibility check on the published aggregate equation and tables, not a new measurement. Small residuals are expected because the paper's final reductions use underlying individual mass/geometry inputs and the stated combined analysis, whereas this reconstruction uses rounded averages and rounded table entries.

As a separate standard-reference comparison, CODATA 2022 gives \(G=6.67430(15)\times10^{-11}\). With the copper 0-degree Table 2/15 inputs, this predicts
\[
\Delta N_{\rm CODATA}=31.1995545\ \mathrm{nN\,m}.
\]
The reported free and servo torque differences are 31.1979 and 31.1962 nN m, respectively (Table 15 Type-A uncertainties only: 0.0003 and 0.0004 nN m). Raw residuals are −1.655 and −3.355 pN m. These are not assigned a significance here: full systematic and covariance treatment is required. This is a CODATA-versus-measured-apparatus comparison, not an H(s)H prediction.

Using the final NIST consensus \(G\) to predict the same torque gives 31.1975445 nN m, but that is a closure check using a \(G\) estimate derived from the same experiment and is therefore not independent validation.

## 4. Source-critical dimensional inconsistency

The paper's prose and Eqs. (22), (26), and (27) call \(\Gamma\) dimensionless. This is required by dimensional analysis:
\[
[G]\,[m_sm_t/R_s]
=(\mathrm{m^3\,kg^{-1}\,s^{-2}})
(\mathrm{kg^2\,m^{-1}})
=\mathrm{kg\,m^2\,s^{-2}}=\mathrm{N\,m}.
\]
Therefore \([\Gamma]=1\).

However, Table 10's column heading prints \(\Gamma/(\mathrm{kg^2\,m^{-1}})\), while its numerical values (including 0.485641) match the dimensionless geometry factor used in Table 15. This is an internal unit-label inconsistency, most likely a table-heading/typesetting error. The equations and other tables consistently require dimensionless \(\Gamma\); the report does not alter the source text.

## 5. Point-mass series cross-check

Using the rounded Table 2 ratio \(\eta=120.0315/213.9642=0.5609887075\), I numerically evaluated the displayed Legendre series and maximized over \(\Delta\phi\). The assistant reconstruction gives \(\Gamma_{\max}=0.4579904248\) at approximately 71.50743 degrees. The paper reports 0.457946 for the eight point masses, a relative difference of about 97 ppm.

This is not classified as an error: the source's exact unrounded geometry/convention and calculation inputs have not been recovered sufficiently to reconcile the difference. It is an explicit open reproduction residual, not silently fitted away.

## 6. Systematics and epistemic boundaries

The paper reports pressure-dependent torque, thermally mediated residual-gas effects, autocollimator nonlinearity, mass-integration uncertainty, and a persistent free/servo offset. It introduces configuration-specific dark uncertainty in a Bayesian hierarchical model. The prior for the consensus \(\mu\) is centered on CODATA 2022; consequently the final consensus must not be treated as an unconditioned independent scalar measurement for naive weighted averaging.

No raw instrument time series, complete per-mass coordinate set, capacitance time series, or full covariance posterior samples were independently reprocessed here. No H(s)H response kernel, forward model, reverse map, fitted parameter, or physical prediction was supplied or tested.

## 7. Formalization status

The unit equation and algebraic rearrangement are definite conditional mathematics. Lean/Lake/Elan were checked in the runtime and are absent; no Lean compilation or execution is claimed. This is a narrow dimensional/algebraic source audit, not a Lean proof and not a validation of the physical premises.

No SAT-O/Blockwave equation was recovered or changed. No theory promotion or public issue was made.

## Sources

- Final journal PDF: https://iopscience.iop.org/article/10.1088/1681-7575/ae570f/pdf
- NIST publication record: https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist
- NIST news, 16 April 2026: https://www.nist.gov/news-events/news/2026/04/nist-weighs-mystery-gravitational-constant
- CODATA/NIST 2022 constants: https://pml.nist.gov/cuu/Constants/index.html
