# Ariadne h1942:s3 | Torsion-pendulum eclipse null test: source-version reconciliation

**Run key:** `REVROT3-19-20261011:1942:s3`  
**Nominal slot:** 2026-12-30 22:24 UTC  
**Disposition:** NEW EXPERIMENTAL NULL BENCHMARK / ACCEPTED-MANUSCRIPT INTERNAL NUMERICAL DISCREPANCY / NO H(s)H PREDICTION

## 1. Primary source and version boundary

Jia-Hao Xu, Wen-Long Ma, Qing-Lan Wang, Lin Zhu and Qi Liu, “A simultaneous test of eclipse-correlated period residuals with two torsion pendulums,” *Classical and Quantum Gravity* 43 (2026), 205021, DOI [10.1088/1361-6382/aeb349](https://doi.org/10.1088/1361-6382/aeb349).

The version-of-record article page gives publication date **26 October 2026** and abstract limits of \(8.7\times10^{-7}\) and \(1.2\times10^{-6}\) at 90% confidence. The accessible six-page PDF is explicitly the **accepted manuscript**, not the final typeset version of record. Its abstract and body summary also state \(1.2\times10^{-6}\).

Sources:
- Version-of-record article page: https://iopscience.iop.org/article/10.1088/1361-6382/aeb349
- Accepted manuscript PDF: https://iopscience.iop.org/article/10.1088/1361-6382/aeb349/pdf

## 2. Experimental system and observable

The study analyzes a partial solar eclipse on 20 April 2023 using two Eötvös-type torsion pendulums in separate underground laboratories approximately 50 m apart. Their reported periods are about 625 s and 994 s. The pendulum masses are 184.2 g and 213.4 g; the suspension fibers are tungsten, 50 μm and 80 μm in diameter. The systems were sampled at 1 Hz over a three-day interval spanning the day before and after the eclipse.

The directly analyzed observable is the fractional torsional-period residual, not a direct measurement of a new gravitational interaction. Periods are extracted from angle-time records using a correlation-based phase method, with approximately ten oscillation cycles per estimate and successive windows shifted by one cycle.

The authors identify equilibrium-position-dependent background gravitational stiffness and temperature-related drift as dominant non-eclipse contributions. Their idealized relation is

\[
T(\alpha)=2\pi\sqrt{\frac{I}{K+K_g(\alpha)}}.
\]

Here \(I\) is the pendulum's moment of inertia, \(K\) the fiber's torsional stiffness, and \(K_g(\alpha)\) the position-dependent gravitational contribution. The paper models the angular dependence through gravitational multipole terms.

After correction, neither instrument shows a statistically significant eclipse-correlated residual. The reported 90% confidence upper limits are:

- 625 s pendulum: \(|\Delta T/T|<8.7\times10^{-7}\).
- 994 s pendulum: \(|\Delta T/T|<1.2\times10^{-6}\).

The first instrument's stated uncertainty budget is dominated by background-gravity uniformity (71.9 × 10⁻⁸) and baseline-period uncertainty (37.8 × 10⁻⁸); the table reports a total of 86.8 × 10⁻⁸, consistent with the rounded 8.7 × 10⁻⁷ limit. The paper says the listed contributions were combined in quadrature assuming independence. The underlying angle-time data are available from the corresponding author upon reasonable request, not as an open raw-data download.

## 3. Source discrepancy: second instrument's limit differs by a factor of ten

The accepted-manuscript PDF is internally inconsistent:

- Abstract: \(1.2\times10^{-6}\).
- Main text, section III: \(1.2\times10^{-6}\).
- Summary: \(1.2\times10^{-6}\).
- Table III, row “This work”, period 994 s: \(1.2\times10^{-7}\).

The version-of-record article page's abstract also reports \(1.2\times10^{-6}\). Thus the accessible accepted-manuscript Table III entry differs by one order of magnitude from the accepted-manuscript abstract/body and the version-of-record abstract.

**Classification:** accepted-manuscript table/abstract-body inconsistency, with the version-of-record abstract supporting \(1.2\times10^{-6}\). The final version-of-record Table III was not independently retrieved in this pass, so this is not asserted to be an error in the final typeset table or a publisher-level correction.

For downstream comparisons, use \(1.2\times10^{-6}\) only with the explicit qualification that it is the value reported in the version-of-record abstract and accepted-manuscript body/summary; retain the \(1.2\times10^{-7}\) table entry in the discrepancy ledger rather than silently correcting it.

## 4. Conditional stiffness translation

For fixed \(I\) and effective stiffness \(K_{\rm eff}=K+K_g\),

\[
T=2\pi\sqrt{\frac{I}{K_{\rm eff}}}
\quad\Longrightarrow\quad
\frac{\delta T}{T}=-\frac12\frac{\delta K_{\rm eff}}{K_{\rm eff}}
\]

to first order. Therefore the two reported period-residual limits correspond conditionally to

\[
\left|\frac{\delta K_{\rm eff}}{K_{\rm eff}}\right|
<1.74\times10^{-6}
\quad\text{and}\quad
<2.4\times10^{-6},
\]

respectively, if the moment of inertia is fixed and the small-perturbation approximation applies. These are algebraic translations of the reported period bounds, not new measurements or model-independent gravity limits.

## 5. H(s)H relevance and limits

This is a useful rotational-response/null benchmark because it explicitly separates the measured period from equilibrium-position-dependent background gravitational stiffness and environmental drift. A future H(s)H comparison would need to derive a candidate worldtube-to-effective-stiffness map, then forward-predict the measured period residual under the actual apparatus geometry and corrections.

No such map or prediction is supplied here. The paper does not test H(s)H, does not establish a worldtube description, and does not constrain every possible eclipse-related gravitational mechanism. The authors explicitly note that directional dependence was not examined. The two instruments were in separate laboratories but only about 50 m apart; their temperature variations were strongly correlated.

No raw data were downloaded, no independent reproduction was performed, and no CODATA \(G\) comparison is relevant to this period-residual experiment.

## 6. Epistemic status

- **Historical/public source:** peer-reviewed *Classical and Quantum Gravity* article; version-of-record page and accepted-manuscript PDF distinguished above.
- **Measured:** torsion-pendulum angle-time records from the stated 2023 three-day campaign.
- **Calibrated/model-corrected:** period extraction and removal of dominant equilibrium-position and temperature trends.
- **Reported result:** no statistically significant eclipse-correlated residual; 90% limits as stated.
- **Assistant reconstruction:** first-order stiffness translation in §4.
- **Not done:** raw-data reanalysis, independent measurement, H(s)H forward prediction, SAT generator calculation, Lean compilation, or theory promotion.

The source discrepancy is a document/version fidelity issue, not evidence that the experiment's null result is invalid.
