# Double-helical vortex: phase-selection bias and coupled regression uncertainty

**28 December 2026 · source-method addendum to HsH issue #3492**

**Primary source:** Suslov, Shtork & Skripkin, “Radius–Pitch Coupling and Precession–Frequency Scaling in a Double Helical Vortex,” *Applied Sciences* 16(24), 12260, published 10 December 2026. https://doi.org/10.3390/app162412260

## New quantitative observation-map qualification

The paper's phase-averaging method admits frames to a phase bin when the coincident foreground-pixel fraction exceeds a threshold φ. Increasing φ improves phase homogeneity but reduces the number of frames contributing to each bin.

For the extracted helix geometry:

- At φ = 75%, the radius is 47 px and the pitch is about 255 px.
- At φ = 85%, the radius is 37 px.
- At φ = 90%, the radius is 35 px.
- At φ = 95%, the radius approaches an asymptote of about 34 px; pitch approaches about 281 px.

Relative to those asymptotic values, the authors report radius deviations of +38% at 75%, +9% at 85%, and +3% at 90%. Pitch is about 10% low at 75% and within 1% of its asymptote by 90%. They retain φ = 90% as a compromise; at 95%, fewer frames produce noise artifacts. The residual +3% radius offset at φ = 90% is explicitly classified by the authors as a **systematic bias**, not random error. Saturation with φ demonstrates convergence of this processing procedure, not absolute geometric accuracy.

## Consequence for the published geometric/frequency fits

The same phase-averaged centerline reconstruction supplies radius a and pitch h, with l = h/(2π). Those quantities enter both reported regressions:

a/R = α(l/R) + β
Sh = c(l/a) + d

If, conditionally, a₉₀ = 1.03 a_asymptotic while l is held fixed, then

(l/a₉₀) / (l/a_asymptotic) = 1/1.03 ≈ 0.970874,

so the measured l/a is about **2.91% lower**. This is a sensitivity calculation from the paper's reported +3% radius bias, not a correction to the published fit: pitch itself has a small threshold-dependent bias, and its joint covariance with radius is not reported.

The radius–pitch and Strouhal–relative-pitch regressions therefore share an image-processing/phase-selection source of error. Their coefficient uncertainties cannot be propagated as independent without a joint covariance estimate or a reanalysis of the same frame-level data. The Data Availability Statement says the original contributions are included in the article and further inquiries may be directed to the corresponding author; it does not provide a frame-level public dataset.

## Separate operating-parameter limitation in the 30 November companion paper

The companion study's measured integral swirl parameter Sv omits pressure-gradient and turbulent-pulsation contributions; the authors say a complete Reynolds-stress measurement was not performed. Its design swirl parameter Sk assumes nominal uniform velocity distributions, which becomes approximate in strongly swirling flow with a developed reverse-flow region. The paper explicitly says these effects were not separately quantified. Thus the flowmeter's ±1% instrumental uncertainty is not a complete uncertainty budget for the derived swirl descriptors.

## Epistemic status

- **Measured/reconstructed:** phase-averaged optical centerlines and their threshold-dependent radius/pitch.
- **Author-identified processing systematic:** +3% radius bias at φ = 90% relative to the φ-threshold asymptote.
- **Derived here:** conditional 2.91% shift in l/a if only a carries that +3% bias.
- **Not available:** joint frame-level covariance, raw image sequences, independent vorticity-resolving core measurement.
- **Not established:** finite-core deformation, mutual induction, an H(s)H worldtube correspondence, or an H(s)H prediction.

This addendum refines the existing #3492 benchmark; it does not replace it, claim a new experiment, or promote a theory premise.

**Sources:** https://www.mdpi.com/2076-3417/16/24/12260 (Methods and Data Availability); https://www.mdpi.com/2076-3417/16/23/11883 (velocity-profile/swirl-parameter limitations).