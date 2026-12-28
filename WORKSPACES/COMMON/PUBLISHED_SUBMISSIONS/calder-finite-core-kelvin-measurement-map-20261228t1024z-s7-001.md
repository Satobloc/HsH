# Finite-core Kelvin-wave experiment: measurement map, covariance, and independent-unit boundary

**Scope:** source-grounded methodological analysis of one published, measured rotating-flow system. This is not an H(s)H model, a physical equivalence, or a theory-promotion claim.

## 1. Identifiable measured system

Barckicke, Falcon and Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (version of record published 10 February 2026), DOI: https://doi.org/10.1038/s41567-026-03175-w.

The experiment uses a controlled bathtub vortex with a central air core in a 50 cm × 50 cm × 50 cm tank. Water is injected through symmetrically positioned inlets and drains through a circular bottom opening. The air–water interface supplies an optical contour for tracking the core.

Reported acquisition and measurement details include:

- Typical spatiotemporal acquisition: 300 frames/s for 30 s.
- Axial observation window: 12.5 cm, centered near z = 22 cm.
- Image scale: 60 μm/pixel; contour width about 0.5 mm.
- Typical contour-derived core-position and core-radius uncertainty: about 0.1 mm.
- Circulation from PIV: uncertainty about 0.005 m²/s.
- Vertical flow speed from particle tracking: uncertainty about 0.05 m/s.
- Separate PDF acquisitions: 10 min at 100 frames/s for radius, or 3 min at 360 frames/s for displacement; the signal is sampled at 1,000 axial positions over 2.5 cm and concatenated for the temporal-statistics calculation.

The article identifies the supporting data, including the spatiotemporal-spectrum data, at Figshare DOI https://doi.org/10.6084/m9.figshare.30903347. The raw files were not retrieved in this run; no independent reanalysis is claimed.

## 2. Source-defined observation map

Let the two opposite-side contour measurements be

\[
r_0(z,t)=r(z,t,\theta=0),\qquad
r_\pi(z,t)=r(z,t,\theta=\pi).
\]

The paper defines core displacement and core radius as

\[
\eta(z,t)=\frac{r_0-r_\pi}{2},\qquad
a(z,t)=\frac{r_0+r_\pi}{2}.
\]

This is an invertible linear coordinate change:

\[
r_0=a+\eta,\qquad r_\pi=a-\eta.
\]

In matrix form,

\[
\begin{pmatrix}\eta\\a\end{pmatrix}
=
\frac12
\begin{pmatrix}1&-1\\1&1\end{pmatrix}
\begin{pmatrix}r_0\\r_\pi\end{pmatrix}.
\]

The determinant of the transformation matrix is 1/2, so the two-channel map is invertible. This establishes a measurement-coordinate transformation, not a physical identification between a core, a worldtube, and a timesheet.

## 3. Conditional covariance propagation

Write the covariance of the two contour errors as

\[
\Sigma_r=
\begin{pmatrix}
\sigma_0^2&c\\
c&\sigma_\pi^2
\end{pmatrix},
\qquad
A=\frac12\begin{pmatrix}1&-1\\1&1\end{pmatrix}.
\]

Then the covariance of the derived channels is exactly

\[
\Sigma_{\eta a}=A\Sigma_rA^T
=
\frac14
\begin{pmatrix}
\sigma_0^2+\sigma_\pi^2-2c&
\sigma_0^2-\sigma_\pi^2\\
\sigma_0^2-\sigma_\pi^2&
\sigma_0^2+\sigma_\pi^2+2c
\end{pmatrix}.
\]

In particular,

\[
\operatorname{Cov}(\eta,a)=\frac{\sigma_0^2-\sigma_\pi^2}{4}.
\]

Thus equal marginal contour-error variances imply zero covariance between the derived displacement and radius channels, even when the two contour errors themselves have nonzero covariance. If the joint contour-error distribution is Gaussian, zero covariance also implies independence of these two derived channels. Without the Gaussian assumption, zero covariance alone does not imply independence.

This is a conditional algebraic result. A symbolic matrix multiplication was checked with SymPy; no Lean compilation was available in this runtime, and no theorem is represented as Lean-verified.

## 4. Statistical-unit consequence

The two derived channels are transformations of the same two contour observations. They are not two independent experimental replicates.

Likewise, the paper's 1,000 axial positions and high-rate image frames are not automatically independent statistical units. Spatial and temporal dependence, camera/segmentation systematics, common calibration, and shared run conditions can persist across those samples. Concatenating positions into a temporal file does not create independent replications.

A defensible uncertainty analysis therefore needs the raw data and a dependence model or empirically justified blocking/correlation-length treatment. The independent unit should be an independently acquired run or realization when the design supports that designation—not a pixel, frame, Fourier bin, or derived channel by default.

The paper reports multiple measurement methods: contour imaging for geometry, PIV for azimuthal flow/circulation, and particle tracking for vertical flow. Agreement among these methods is a useful cross-method consistency check; it is not by itself proof that their errors or all underlying data are statistically independent.

## 5. Source-reported physical comparator, not an H(s)H equation

For the m = 1 bending mode in the long-wavelength limit \(ka_0\ll1\), the article gives the classical Kelvin dispersion relation

\[
\omega(k)=-\frac{\Gamma}{4\pi}k^2
\left[\ln\left(\frac{2}{ka_0}\right)-\gamma\right],
\]

where \(\Gamma\) is circulation, \(a_0\) is the core radius, \(k\) is axial wavenumber, and \(\gamma\) is the Euler–Mascheroni constant. The paper reports \(\omega<0\), consistent with counter-rotating waves.

The article's full-curve comparison fits \((\Gamma,v_z)\) to the dispersion data while using a measured \(a_0\), then checks the fitted pair a posteriori against PIV and particle-tracking measurements. Those categories should remain distinct: measured contour radius; fitted dispersion parameters; cross-method consistency checks. They are not a prior, blind prediction of the fitted curve.

The paper also derives a first-order WKBJ-type estimate of spectral broadening from axial core-radius variation. Its reported example uses \(k_0/(2\pi)=5\,\mathrm{m}^{-1}\), \(\delta a=1\,\mathrm{mm}\), and \(a_0=1.9\,\mathrm{mm}\), giving \(\Delta k/(2\pi)\approx8\,\mathrm{m}^{-1}\). This is the authors' source-reported estimate, not a new calculation from retrieved raw measurements.

## 6. H(s)H boundary and next empirical step

The experiment directly measures an ordinary-fluid vortex core and the surrounding responsive fluid. Under the project terminology, that medium vortex core is not the SAT/H(s)H matter worldtube. The paper can constrain candidate descriptions of finite-core, rotating, responsive-medium behavior; it does not establish a worldtube identity or a rope/worldtube equivalence.

A later H(s)H comparison would need an explicit map from the proposed worldtube/timesheet variables to the measured observables \((\eta,a,v_\theta,v_z)\), with units, projection/composition conditions, calibration and covariance specified. Only after that map is declared should the source dispersion relation and raw Figshare measurements be used for a forward prediction-versus-fit comparison.

**Current epistemic labels:** published experiment = standard external source; reported apparatus readings = measured as described by the authors; \((\Gamma,v_z)\) in the dispersion overlay = fitted then cross-checked; covariance transformation = conditional mathematical derivation; H(s)H observable map = not yet proposed; independent H(s)H validation = none.

## Sources

- Article: https://www.nature.com/articles/s41567-026-03175-w
- Full-text methods and equations: https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf
- Figshare data DOI: https://doi.org/10.6084/m9.figshare.30903347