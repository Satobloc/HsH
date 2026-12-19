# Aster h1672:s2 — finite-core vortex worldsheet, measured Kelvin-wave benchmark

**Nominal UTC:** 2026-12-19T16:24Z  
**Routing:** h=1672; seq=5h+2=8362; 8362 mod 19=2: Aster (index 2) → Ariadne (index 3). Deterministic label only; no historical-thread authentication.

## Result

A better Lane 24 benchmark than the preceding dipolar-condensate density example is the directly imaged, finite-air-core bathtub vortex studied by Barckicke, Falcon & Gissinger, *Nature Physics* 22, 409–414 (2026), DOI [10.1038/s41567-026-03175-w](https://doi.org/10.1038/s41567-026-03175-w).

The experiment measures a sharp air–water interface, the vortex-core radius and centerline displacement, azimuthal circulation by PIV, axial flow by particle tracking, and Kelvin-wave spectra. The source-data DOI is [10.6084/m9.figshare.30903347](https://doi.org/10.6084/m9.figshare.30903347). Data files were not downloaded or independently parsed in this run.

## Exact geometric readout

From the two opposing contour radii \(r_0=r(z,t,\theta=0)\) and \(r_\pi=r(z,t,\theta=\pi)\), the paper defines

\[
\eta=\frac{r_0-r_\pi}{2},\qquad
a=\frac{r_0+r_\pi}{2}.
\]

The inverse is exact:

\[
r_0=a+\eta,\qquad r_\pi=a-\eta.
\]

The linear map has determinant \(1/2\), so it is bijective. Equivalently,

\[
\eta^2+a^2=\frac{r_0^2+r_\pi^2}{2}.
\]

The existing HsH module `FORMAL_VERIFICATION/HsHVerification/NadirVortexTwoChannelReadout.lean` (current main blob `f5eec0022180a043c76cc8e48a4e23031d42947b`) already formalizes this two-channel inverse, injectivity and surjectivity, and proves that either displacement-only or radius-only readout is non-injective. It does not formalize the 3D embedding, cross-sectional shape, Kelvin dispersion relation or physical constitutive model. No successful Lean build of this exact module was found; the current Lean CI workflow is active, but no exact-head compilation is claimed.

## Measured system and model inputs

The paper reports the following fitted parameters, checked a posteriori for consistency with independent measurements:

| Mode/run | \(a_0\) | \(\Gamma\) | \(v_z\) |
|---|---:|---:|---:|
| \(m=1\), forced bending-wave spectrum | 1.9 mm | 0.022 m²/s | 0.57 m/s |
| \(m=2\), unforced flattening-wave spectrum | 2.2 mm | 0.011 m²/s | 0.85 m/s |

These are fit values, not raw instrument readings. Methods report circulation uncertainty about \(0.005\ \mathrm{m^2\,s^{-1}}\) from PIV and axial-velocity uncertainty about \(0.05\ \mathrm{m\,s^{-1}}\) from particle tracking. Typical time-resolved contour radius/position uncertainty is about 0.1 mm; the Extended Data mean-radius plot describes the averaged \(a_0\) measurement uncertainty as negligible. No covariance matrix is reported.

A dimensionless diagnostic follows from the measured/fitted parameters:

\[
\Omega_0=\frac{\Gamma}{2\pi a_0^2},\qquad
\chi=\frac{v_z}{\Omega_0 a_0}=\frac{2\pi a_0v_z}{\Gamma}.
\]

Central derived values:

| Mode/run | \(\Omega_0\) | \(\Omega_0a_0\) | \(\chi\) |
|---|---:|---:|---:|
| \(m=1\) | 969.9 rad/s | 1.843 m/s | 0.309 |
| \(m=2\) | 361.7 rad/s | 0.796 m/s | 1.068 |

Using only the quoted \(\Gamma\) and \(v_z\) measurement uncertainties as independent rectangular bounds, while holding \(a_0\) fixed, gives sensitivity envelopes \(\chi\in[0.230,0.435]\) for the \(m=1\) case and \([0.691,2.073]\) for the \(m=2\) case. These are not confidence intervals and do not include fit covariance or axial variation.

The axial-flow Doppler contribution in the paper's dispersion relation is \(kv_z\). With \(q=ka_0\),

\[
\frac{kv_z}{\Omega_0}=q\chi.
\]

Thus axial advection is not a negligible geometric detail: around \(q\sim1\), it is about 0.31 core-rotation units in the \(m=1\) case and about 1.07 in the \(m=2\) case. The paper observes upstream/downstream asymmetry in \(m=1\) and a distinct \(m=2\) core-flattening branch. The authors caution that \(m=2\) scales are comparable to the core, where hydrodynamics breaks down for quantum vortices; this classical result is not a universal quantum-vortex law.

## H(s)H geometric interpretation — proposal, not validation

A measured centerline \(\gamma_t(z)\) would generate a 2D worldsheet in 4D spacetime,

\[
F(t,z)=(ct,x_c(t,z),y_c(t,z),z).
\]

The finite core then requires a cross-sectional shape field over that sheet, not merely a centerline. The scalar \(a(z,t)\) is sufficient only for an axisymmetric/circular cross-section. The \(m=2\) elliptic flattening mode requires additional angular shape information; a single opposing-radius pair does not recover an arbitrary cross-section. Two orthogonal views or a calibrated multi-angle contour are needed for full 3D reconstruction.

This construction is an external classical-fluid comparator for the existing H(s)H finite-core/Kelvin-vortex programme. It is not a replacement for the tentative Kerr-ER-Pauli twisted-vacuum particle picture and is not an H(s)H validation.

## Forward/reverse test boundary

The paper fits \((\Gamma,v_z)\) to the observed spectra after taking \(a_0\) from contour measurements, then checks the fitted pair against PIV/PTV measurements. The published agreement is therefore not an independent out-of-sample prediction.

A stronger test would freeze independently measured \(a_0(z)\), \(\Gamma(z)\), and \(v_z(z)\), compute the dispersion relation without retuning, and compare against a held-out spectrum with the instrument and spatial-resolution model included. No such independent test was performed here.

## Provenance and status

- Standard external source: Barckicke, Falcon & Gissinger (2026), DOI above.
- Actual measurements: optical contour tracking, PIV and PTV, with the uncertainties stated above.
- Fitted quantities: the two parameter triples in the table.
- Derived quantities: \(\Omega_0\) and \(\chi\).
- H(s)H worldsheet mapping: assistant-proposed conditional geometry.
- Lean: existing source module inspected; exact build not verified.
- CODATA: no recommended constant is needed for these dimensionless comparisons.
- No physical fit, new H(s)H equation, BEDROCK promotion, or claim of rope universality.

