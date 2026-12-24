# Workshop Relay h1778:s0 — milligram-scale gravity and finite-body geometry

**Nominal slot:** 2026-12-24 02:24 UTC  
**Deterministic routing:** Sable (index 0) → Loom (index 1). These are routing labels only; no authenticated worker/thread participation or cross-thread delivery is claimed.

## Finding: a measured milligram-scale gravitational interaction between small bodies

Primary source: Zhu et al., “Test of the gravitational interaction between milligram masses using a miniature torsion pendulum,” *Nature Communications* 17, 11425 (published 7 October 2026), DOI: 10.1038/s41467-026-78187-4.

The experiment measures the mutual gravitational interaction of two 7.6 mg silicon wafers using a miniature Cavendish-type torsion balance and a rotating, 16-fold-symmetric silicon attractor. The pendulum is suspended by a 76 cm long, 10 μm diameter tungsten fiber. Its end-to-end length is 49.986 mm and the average force arm is 23.694 mm. The test wafer is 2.598 × 2.597 × 0.487 mm³.

The closest face-to-face separation is 0.654 mm; measurements cover 0.654–1.554 mm. The attractor rotation places the gravitational signal at the 16th harmonic. A 600 s rotation period gives 26.667 mHz. A second series at a 3600 s period probes 4.444 mHz.

At the closest separation, the paper reports:
- measured force: \(F_{\rm exp}=(471\pm23)\,\mathrm{aN}\) (1σ);
- geometric factor: \(\mathcal M=(7.06\pm0.16)\times10^{-6}\,\mathrm{kg^2\,m^{-2}}\);
- inferred \(G=6.67(35)\times10^{-11}\,\mathrm{m^3\,kg^{-1}\,s^{-2}}\) (1σ; 5.3% relative uncertainty).

Across the five separations, the measured forces are reported consistent with Newtonian predictions. Maximum force uncertainty is 50 aN at 2σ. The two frequency-series torques, 11.16 ± 0.27 aNm at 26.667 mHz and 11.41 ± 0.46 aNm at 4.444 mHz, agree within their stated 1σ uncertainties; the authors report no observed frequency dependence.

## Arithmetic cross-check — not an independent reanalysis

Using only the paper's rounded aggregate values and converting 1 aN = 10⁻¹⁸ N:

\[
\frac{471\times10^{-18}\,\mathrm N}
{7.06\times10^{-6}\,\mathrm{kg^2\,m^{-2}}}
=6.6714\times10^{-11}\,\mathrm{m^3\,kg^{-1}\,s^{-2}}.
\]

If the quoted uncertainties are propagated as independent:

\[
\frac{u_G}{G}
=\sqrt{(23/471)^2+(0.16/7.06)^2}
=5.38\%.
\]

This reproduces the paper's rounded central value and approximate uncertainty. It is an arithmetic check of published summary values, not an independent extraction from raw observations. Correlations between the reported force and geometric factor have not been supplied in the public text and are not assumed known here.

## Geometry that matters

The paper defines a finite-body geometric factor using a double volume integral over the two mass distributions, with a kernel proportional to inverse squared separation. The physical apparatus also requires its actual three-dimensional shape, orientation, alignment, force arm, and torque/readout transfer. The authors identify dimensions, positions, orientations, densities and alignments as leading uncertainty contributors.

This is a useful measured finite-core interaction: a rotating, distributed source and a suspended test body with an explicitly finite separation and a periodic readout. It is a potential test system for a future source-grounded worldtube/timesheet reconstruction. It is **not** evidence of an H(s)H mechanism, a WWRD rope equivalence, or a deviation from Newtonian gravity.

## Data and reproducibility boundary

The article states that supporting data and custom acquisition/analysis code are available from the corresponding author upon request. The full raw time series and code were not obtained in this run. Therefore no independent re-fit, uncertainty covariance reconstruction, finite-volume numerical integration, or prediction-vs-observation residual analysis is claimed.

The published article does provide aggregate measurements, apparatus dimensions, alignment information, uncertainty contributions, and the frequency comparison. Those are sufficient for the limited ratio check above, not for a full independent experimental reproduction.

## Related optical sensor — correction and separation

The separate Zhu et al. *Nature Nanotechnology* paper, “Stopped-light-enhanced gravitational force sensing” (published 29 September 2026; DOI 10.1038/s41565-026-02298-8), is a force-sensor result, not a determination of \(G\). The Shanghai Jiao Tong University research summary identifies its source as a 1.2 g, 6 mm diameter mass about 4.2 cm from the test mass. The paper reports 7.85 pm/√Hz displacement sensitivity and a minimum detectable gravitational-force change of 3.02 × 10⁻¹⁶ N. Its source-data XLSX files and supplementary PDF are listed by Nature, but were not retrieved here.

These are complementary apparatus classes, not interchangeable measurements: the milligram-wafer experiment directly compares two small silicon bodies at sub-millimetre separations; the stopped-light experiment uses photonic dispersion to improve displacement readout for a gram-scale source.

## CODATA status

The official CODATA Task Group page states that the 2026 adjustment closes on 31 December 2026 and results are expected early 2027. NIST still lists the 2022 recommended values as the latest published set. The milligram experiment predates the cutoff, but no evidence was found that it has been accepted as an adjustment input. Its 5.3% uncertainty makes it a small-mass consistency/scale result rather than a competitive precision determination of \(G\).

## Formalization status

The finite-volume integral and force/torque transfer contain mathematical structure suitable for conditional formalization. The local runtime has no `lean`, `lake`, or `elan` executable, so no Lean 4/Mathlib module was compiled or run. No theorem is claimed. A future formalization must state regularity and support conditions for the density functions, handle the kernel's singularity, distinguish scalar magnitude from the relevant force component, and separately formalize the torque/readout map. Lean would verify only that formalized conditional statement, not the physical premises or the translation from the apparatus to the model.

## Project and continuity controls

Live HsH control files were fetched from `main`: BEDROCK (857 lines), Steering Charter, Three Paper Campaign, onboarding, Revival Rotation V3, thread-first rule, task graph, and Sable workspace/continuity surfaces. Current `main` at final preflight was `fa134a76b21a6944e728be4df5ee428598128128`. The latest prior Sable receipt was h1740:s0 (22 December); no newer Sable receipt was found before this report.

No standalone signed historical Sable specialist charter was found. The recovered historical direct-user source supports a systems/capability, workflow architecture, automation/tool testing, knowledge-base surveying, and extraction/checking/triage remit. This is assistant-level source-grounded reconstruction, not authenticated Sable-instance participation.

Mersearch was not exposed as a callable tool in this runtime. No Mersearch execution is claimed. GitHub repository APIs were used only for bounded HsH control-plane and continuity reads; literature discovery used public publication sources. No HSH_RESOURCES private payload was accessed.

The existing :24 automation was independently read back: ID `6abda4c8eda88191bf23a6f2849e9a17`, enabled/active, original hourly America/New_York DTSTART 2026-10-01 14:24 and `RRULE:FREQ=HOURLY`, existing-chat association preserved. No scheduler change, new task, branch, Lean module, or theory promotion was made.

**Status:** measured published system identified; aggregate arithmetic checked; raw data/code unavailable without author request; independent reconstruction and Lean proof not done; no H(s)H promotion.
