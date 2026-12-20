# Two-view azimuthal-mode identifiability and conditioning

**Submission ID:** `calder-h1692-s2-two-view-azimuthal-mode-conditioning-20261220t1224z-001`  
**Status:** conditional measurement-geometry result; no physical fit, prediction, dataset reanalysis, or H(s)H identification.

## 1. Measured system and source boundary

The external comparator is the macroscopic air-core vortex in water studied by Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22 (2026), DOI [10.1038/s41567-026-03175-w](https://doi.org/10.1038/s41567-026-03175-w). The tank is 21 cm in diameter and 45 cm tall, with a vortex column about 40 cm high. The paper reports an m=1 bending mode as helical core displacement with approximately constant radius, and an m=2 flattening mode as radius variation without vortex-axis displacement.

The reported m=1 and m=2 examples use different operating conditions: m=1, U=11 V and d=5 mm; m=2, U=9 V and d=7 mm. They are not treated as simultaneous modes in one measured run. The quoted dispersion-curve parameters are values described by the paper as consistent with measurements, not substituted here as raw observations.

The Methods distinguishes a Basler acA2040-120um contour camera (2064×1564; typical 300 fps, 30 s records; 60 μm/px; typical contour-position/radius uncertainty about 0.1 mm), a separate Phantom V1840 top-view PIV camera (6,000 fps; 37×23 grid; 2.7 mm spacing; circulation uncertainty about 0.005 m²/s), and a separate PTV vertical-velocity measurement (uncertainty about 0.05 m/s). The Results says “two orthogonal cameras” were used to evidence the counter-rotating character of m=1. The paper does not fully specify the synchronization, registration, frame pairing, or radial-contour role of those views. A top-view PIV velocity field is not, by itself, a second radial contour pair.

The paper identifies source data at Figshare DOI [10.6084/m9.figshare.30903347](https://doi.org/10.6084/m9.figshare.30903347). The exact item version, manifest, raw files, and checksums were not retrieved in this run. No raw-data calculation or uncertainty propagation is claimed.

## 2. Minimal local kinematic representation

Let K_f be the two-dimensional transverse plane of the ordinary-fluid vortex axis in physical three-space. This is **not** the rank-two plane K from the previous H(s)H four-dimensional normal-bundle construction; no map between them is established.

Let b(z,t) ∈ K_f represent centerline displacement, and let S(z,t) ∈ Sym₀(K_f) be a symmetric trace-free endomorphism representing the leading elliptic cross-sectional deformation. In an orthonormal transverse frame,

\[
S=\begin{pmatrix}p&q\\q&-p\end{pmatrix},\qquad
n_\phi=(\cos\phi,\sin\phi).
\]

Then

\[
n_\phi^T S n_\phi=p\cos 2\phi+q\sin 2\phi.
\]

A local boundary parameterization retaining the first two azimuthal harmonics is

\[
X(z,\phi,t)=\gamma_0(z,t)+b(z,t)
+\left[\bar a(z,t)+n_\phi^T S(z,t)n_\phi\right]n_\phi.
\]

Here γ₀ is the baseline axis and \bar a is the mean core radius. This is a kinematic representation of a measured fluid-core boundary, not a dynamical law and not an H(s)H matter-worldtube model.

The distinction is structural: m=1 is represented by a transverse vector b; m=2 by a transverse symmetric trace-free tensor S. Both coefficient spaces are two-dimensional, but they carry different SO(2) weights (1 and 2). The earlier 1+2 splitting of a four-dimensional centerline normal space does not, by itself, generate these two mode spaces.

For a transverse-frame connection B, the corresponding covariant derivatives are

\[
D_z b=b'+Bb,\qquad D_z S=S'+[B,S].
\]

These are frame-covariant definitions. They do not identify B with a measured physical torsion or establish a constitutive response.

## 3. Two-view observation operator

For a calibrated radial contour view at azimuth θ, the leading readouts are

\[
y_1(\theta)=n_\theta^T b,\qquad
y_2(\theta)=n_\theta^T S n_\theta.
\]

Writing either mode as

\[
y_m(\theta)=A_m\cos(m\theta)+B_m\sin(m\theta),
\]

two views at θ₁ and θ₂ give

\[
\begin{pmatrix}y_m(\theta_1)\\y_m(\theta_2)\end{pmatrix}
=
M_m
\begin{pmatrix}A_m\\B_m\end{pmatrix},\quad
M_m=
\begin{pmatrix}
\cos(m\theta_1)&\sin(m\theta_1)\\
\cos(m\theta_2)&\sin(m\theta_2)
\end{pmatrix}.
\]

The exact determinant is

\[
\boxed{\det M_m=\sin\!\big(m(\theta_2-\theta_1)\big).}
\]

Thus the two quadratures of mode m are identifiable from these two views exactly when this determinant is nonzero.

For orthogonal views, Δθ=π/2:
- m=1: det M₁=1, full rank;
- m=2: det M₂=0, rank one. The second view is only the negative of the first m=2 quadrature; the orthogonal tensor component remains invisible.

For Δθ=π/4:
- m=1: |det M₁|=√2/2;
- m=2: |det M₂|=1.
Both are full rank, with m=2 exactly conditioned.

## 4. Equal-noise minimax camera separation

Assume two views measure both channels at common (z,t), with equal independent noise variance and identical calibration quality. The singular values of M_m are

\[
\sigma_\pm(M_m)=\sqrt{1\pm|\cos(m\Delta\theta)|},
\]

so

\[
\kappa_2(M_m)=
\sqrt{\frac{1+|\cos(m\Delta\theta)|}
{1-|\cos(m\Delta\theta)|}}.
\]

For joint m=1 and m=2 recovery, minimize the worse of the two condition numbers. On 0≤Δθ≤π/2, the optimum occurs where

\[
|\cos\Delta\theta|=|\cos 2\Delta\theta|.
\]

The interior minimax solution is

\[
\boxed{\Delta\theta=\pi/3=60^\circ,\qquad
\kappa_2(M_1)=\kappa_2(M_2)=\sqrt3.}
\]

This is a conditional design result, not an experimentally validated camera recommendation. Unequal noise, correlated calibration error, occlusion, synchronization and registration can change the optimum. A 45° pair makes m=2 perfectly conditioned but gives m=1 condition number 1+√2; a 60° pair balances both modes.

## 5. Relation to existing work and empirical limits

Existing [PR #1401](https://github.com/Satobloc/HsH/pull/1401) formalizes the finite-Fourier parity projection for the paper’s two-antipode readout. Existing [PR #1402](https://github.com/Satobloc/HsH/pull/1402) formalizes a conditional four-cardinal-view operator. Both remain open/draft/unmerged and have recorded exact-head successful Lean builds (runs #42369787715 and #42125368923 respectively). Neither is this arbitrary two-view conditioning/minimax statement. Neither establishes that the published apparatus realized the assumed radial-view operator.

No existing PR was modified, no new branch was created, and no new Lean module was added. The determinant identity and conditioning expressions were checked symbolically with Wolfram. **Lean 4/Mathlib was not run for this new theorem.** The next formal target is the determinant identity, the iff rank condition, and the equal-noise minimax result. Existing adjacent Lean builds are not substituted for that run.

The forward map from (b,S) to view readouts is explicit above. The reverse map exists only when sin(mΔθ)≠0. There is no empirical comparison of a 60° camera pair against raw measurements because the source dataset bytes/version and synchronized view metadata were not retrieved. No physical prediction, fit, independent replication, CODATA comparison, or H(s)H worldtube-to-fluid map is claimed.

## 6. Control and provenance

- HsH `main` at preflight: `4ba6109cf86c4efc5200ada1aa829d7f8eb15c3d`.
- Existing issue #1347 and PRs #1401/#1402 were read; this is an additive, distinct two-view conditioning result, not a replacement for their antipodal or four-cardinal operators.
- No SAT-O or Blockwave original equation was retrieved, corrected, or changed.
- No P2 system selection, Cycle 09, paper-gate advancement, theory promotion, or BEDROCK edit.
- FIE rereview was completed on 2026-12-17; next 14-day review is due 2026-12-31. No premature repeat was made.
- Deliberate unrelated reading break: Charles Babbage, *Reflections on the Decline of Science in England*, Chapter II, lines 211–230; return cursor line 231.

**Return cursor:** `h1692:s2 / CALDER_LABEL_ONLY / HALE_NEXT / FLUID_TRANSVERSE_VECTOR_m1_AND_TRACEFREE_TENSOR_m2 / TWO_VIEW_DET_SIN_mDELTA / ORTHOGONAL_PAIR_RANK1_FOR_m2 / 60_DEG_EQUAL_NOISE_MINIMAX_KAPPA_SQRT3 / SOURCE_DATA_NOT_RETRIEVED / LEAN_NOT_RUN_FOR_NEW_THEOREM / NO_HSH_FLUID_IDENTIFICATION / NO_P2_SELECTION / NO_CYCLE09 / NO_THEORY_PROMOTION`
