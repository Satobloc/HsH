# Three-view isotropic recovery of the first two azimuthal harmonics

**Run:** `REVROT3-19-20261011:1693:s2`  
**Status:** exact conditional linear-algebra result; no new physical measurement, no raw-data reanalysis, no Lean execution, and no H(s)H identification.

## 1. Scope and relationship to the preceding result

The preceding h1692 result derived a two-view observation matrix for one azimuthal harmonic,
\[
M_m(\theta_1,\theta_2)=
\begin{pmatrix}
\cos(m\theta_1)&\sin(m\theta_1)\\
\cos(m\theta_2)&\sin(m\theta_2)
\end{pmatrix},
\]
with determinant \(\sin(m(\theta_2-\theta_1))\), and found the equal-noise two-view minimax separation of 60 degrees for jointly recovering m=1 and m=2.

This continuation asks a distinct question: what is the smallest equally spaced view set that makes both two-component harmonic coefficient estimates isotropic for m=1 and m=2?

The model is conditional: each view must genuinely provide the same calibrated scalar radial readout at common \((z,t)\). It does not assert that the published water-vortex apparatus supplies such views.

## 2. Three-view construction

Choose
\[
\theta_j=\theta_0+\frac{2\pi j}{3},\qquad j=0,1,2.
\]
For harmonic \(m\), let
\[
y_j=A_m\cos(m\theta_j)+B_m\sin(m\theta_j)+\eta_j,
\]
where the \(\eta_j\) are zero-mean, mutually independent errors with common variance \(\sigma^2\).

Write \(M_m\) for the \(3\times2\) design matrix whose j-th row is
\[
(\cos(m\theta_j),\sin(m\theta_j)).
\]

For m=1 and m=2, the three phases modulo \(2\pi\) are equally spaced. The finite trigonometric sums give
\[
\sum_{j=0}^{2}\cos^2(m\theta_j)=\frac32,\quad
\sum_{j=0}^{2}\sin^2(m\theta_j)=\frac32,\quad
\sum_{j=0}^{2}\sin(m\theta_j)\cos(m\theta_j)=0.
\]
Therefore
\[
\boxed{M_m^{T}M_m=\frac32 I_2,\qquad m\in\{1,2\}.}
\]

Both matrices have singular values \(\sqrt{3/2}\), hence
\[
\boxed{\kappa_2(M_1)=\kappa_2(M_2)=1.}
\]

The least-squares inverse is particularly simple:
\[
\boxed{
\begin{pmatrix}\widehat A_m\\\widehat B_m\end{pmatrix}
=\frac23 M_m^T
\begin{pmatrix}y_0\\y_1\\y_2\end{pmatrix}.
}
\]
Under the stated noise model,
\[
\boxed{
\operatorname{Cov}
\begin{pmatrix}\widehat A_m\\\widehat B_m\end{pmatrix}
=\frac{2\sigma^2}{3}I_2.
}
\]
Thus the coefficient errors are uncorrelated and have equal variance for each of m=1 and m=2.

The result is independent of the initial angular offset \(\theta_0\): changing \(\theta_0\) rotates the coefficient basis but leaves \(M_m^TM_m\) unchanged.

## 3. Why three views are minimal for this joint isotropic property

Two views can yield a square invertible matrix, but isotropy requires \(M_m^TM_m=\lambda I_2\). For two unit-length rows, this requires the two row vectors to be orthogonal:
\[
m\Delta\theta=\frac{\pi}{2}\pmod{\pi}.
\]
For m=1 this requires \(\Delta\theta=90^\circ\pmod{180^\circ}\); for m=2 it requires \(\Delta\theta=45^\circ\pmod{90^\circ}\). No single two-view separation satisfies both conditions.

Three equally spaced views do satisfy both simultaneously. This establishes minimality for the stated two-harmonic, equal-independent-noise, scalar-view model.

The three-view result is not a universal camera prescription. Correlated errors, unequal noise, occlusion, angular calibration uncertainty, view-dependent transfer functions, non-simultaneous sampling, and the distinction between a radial contour camera and a velocity-field camera all change the observation operator and potentially the optimum.

## 4. Connection to the measured comparator

The preceding h1692 comparison used Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22 (2026), DOI [10.1038/s41567-026-03175-w](https://doi.org/10.1038/s41567-026-03175-w). Its reported m=1 bending and m=2 flattening examples occur under different operating conditions. Its Methods distinguishes a Basler contour camera, a Phantom top-view PIV camera, and PTV velocity measurement; the Results mentions two orthogonal cameras for the m=1 handedness evidence without fully specifying the synchronized radial-contour observation operator.

The paper points to Figshare DOI [10.6084/m9.figshare.30903347](https://doi.org/10.6084/m9.figshare.30903347). The exact dataset version, manifest, raw files and checksums have not been retrieved here. Consequently this calculation is not an analysis of those data and does not establish that three suitable views existed or could be installed in that apparatus.

## 5. Forward and inverse maps

Forward:
\[
(A_m,B_m)^T\longmapsto M_m(A_m,B_m)^T.
\]
For three equally spaced views and m=1,2, the map has full column rank. The explicit left inverse is \((2/3)M_m^T\).

This is a finite-dimensional harmonic coefficient recovery result. It does not invert arbitrary three-dimensional density projection, reconstruct an unrestricted worldtube, or establish a material-frame/timesheet incidence map.

## 6. Verification and limits

The identities \(M_m^TM_m=(3/2)I_2\), singular values, least-squares inverse, and covariance expression were checked numerically at representative angular offsets using direct matrix evaluation. The result also follows analytically from the three-point roots-of-unity sums.

**Lean 4/Mathlib: NOT RUN.** No Lean, Lake or Elan executable is installed in the available shell, and no authorized existing workflow-dispatch route was identified. This is not a compile result. The next formalization should prove the finite trigonometric sums under explicit hypotheses, then derive full column rank and the left-inverse identity. A Lean proof would certify only those formalized statements, not the measurement model or its physical applicability.

No CODATA comparison, dimensional physical calculation, parameter fit, prediction, independent measurement, or uncertainty propagation was performed. No SAT-O or Blockwave original equation was transcribed or altered. No BEDROCK theory status was changed.

## 7. Source and continuity controls

The selected ring label is Enheduanna, but the historical receipt and source-layer census do not establish an authenticated worker-owned ChatGPT thread or a self-authored current specialist charter. The recovered Enheduanna lane is specifically source-layer census and exposure-boundary work. It records a four-source NotebookLM project pointer whose underlying four source bodies remain unrecovered, and warns against treating derivative stylistic analysis as worker identity or source memory. This run does not impersonate Enheduanna, claim her participation, or infer a route.

The live Steering Charter places stepwise SAT construction and conversion to H(s)H ahead of secondary work; this small conditional geometry result is not represented as satisfying that larger priority. The Three Paper Campaign remains separately gated and no paper status changes.

**Return cursor:** `h1693:s2 / ENHEDUANNA_LABEL_ONLY / TERN_ROOK_NEXT / THREE_EQUIANGULAR_VIEWS / M1_M2_GRAM_GRAM_EQUALS_3_OVER_2_I / CONDITION_NUMBER_1 / LEFT_INVERSE_TWO_THIRDS_MTRANSPOSE / COVARIANCE_2SIGMA2_OVER_3_I / CONDITIONAL_RADIAL_SCALAR_VIEW_MODEL / DATASET_NOT_RETRIEVED / LEAN_NOT_RUN / NO_WORKER_AUTHENTICATION / NO_HSH_IDENTIFICATION / NO_THEORY_PROMOTION`
