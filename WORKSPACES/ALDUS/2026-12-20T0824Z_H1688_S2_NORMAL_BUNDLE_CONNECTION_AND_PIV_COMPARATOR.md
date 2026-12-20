# Aldus h1688:s2 — Normal-bundle connection, finite-core volume, and measured rotor-wake comparator

**Nominal slot:** 2026-12-20T08:24Z  
**Run key:** `REVROT3-19-20261011:1688:s2`  
**Record class:** assistant-derived conditional Euclidean geometry plus a published measured-medium comparator  
**Disposition:** NORMAL-BUNDLE METRIC DERIVED / VOLUME INVARIANT DERIVED / SYMBOLIC AND NUMERICAL CHECKS PASS / LEAN NOT RUN / MEASURED MEDIUM SCALE CALCULATED / NO WORLD-TUBE IDENTIFICATION / NO H(s)H DYNAMICAL PREDICTION / NO THEORY PROMOTION

## 1. Source and authority boundary

The live 2026-12-16 Steering Charter makes stepwise reconstruction of full SAT in natural units and `w=ct` the programme priority, with 4DHH as the first modern construction and Blockwave and distinct Unit Cell families retained as parallel constructions. The current native 4D geometry is positive Euclidean (++++) and no assumed Unit Cell lattice or Z3 gate is imported.

Aldus routing is a label, not instance authentication. The recovered raw conversation `Aldus [AUTO H(s)H Gitter]`, conversation `6a9dea2e-bb98-83ea-a74f-4beb4baa3153`, blob `2f5ea91a449446f64d298b50b0c2ef0d8533900a`, contains direct user-role messages:
- `939e981d-72ec-451b-81a3-f0a07b3a2c48`, 2026-09-08T03:56:33.466Z: broad cross-reading across science, philosophy, art, and siloed material, including bringing unrelated threads together to work on SAT problems.
- `fcff5c18-85c4-4efc-b7e5-df7ee20c0646`, 2026-09-08T04:17:24.363Z: direct confirmation of the Aldus label and the remit of combining information not usually combined.

No separate signed specialist charter was recovered. This is the source-grounded role record; it does not authenticate a current Aldus instance.

No SAT-O or Blockwave source equation is changed or re-transcribed here. The Mersearch-first Unodrop request receipt was inspected only as existing navigation/provenance state; its withheld raw results were not used as equations in this derivation. No new Mersearch request was submitted.

## 2. Starting point: a framed finite-core curve in Euclidean 4-space

Let a regular centerline be parameterized by arc length `s`:

\[
\gamma:I\to\mathbb R^4,\qquad T=\gamma',\qquad \lVert T\rVert=1.
\]

Choose an orthonormal normal frame with three columns:

\[
E(s)=(E_1,E_2,E_3),\qquad E^TE=I_3,\qquad E^TT=0.
\]

The most general derivative decomposition of this orthonormal frame is

\[
E'=-T\kappa^T+E\Omega,
\]

where \(\kappa\in\mathbb R^3\) is the curvature-component vector and \(\Omega\in\mathfrak{so}(3)\) is skew-symmetric. Skew symmetry follows by differentiating \(E^TE=I_3\).

Define the finite-core normal-bundle map

\[
X(s,y)=\gamma(s)+E(s)y,\qquad y\in B_r^3.
\]

Set

\[
J(s,y)=1-\kappa(s)^Ty.
\]

Then

\[
X_s=JT+E\Omega y,\qquad X_{y^a}=E_a.
\]

The induced metric in coordinates \((s,y^1,y^2,y^3)\) is therefore

\[
g_{ss}=J^2+\lVert\Omega y\rVert^2,
\]

\[
g_{sa}=(\Omega y)_a,\qquad g_{ab}=\delta_{ab}.
\]

In block form,

\[
g=
\begin{pmatrix}
J^2+\lVert v\rVert^2 & v^T\\
v&I_3
\end{pmatrix},
\qquad v=\Omega y.
\]

## 3. Exact determinant and volume result

Using the Schur complement of the lower-right identity block,

\[
\det g
=\det(I_3)\left(J^2+\lVert v\rVert^2-v^Tv\right)
=J^2.
\]

Thus

\[
\boxed{\sqrt{\det g}=|J|.}
\]

On the regular tube region where \(J>0\),

\[
\boxed{dV_4=J\,ds\,d^3y.}
\]

**Key result:** the normal-frame connection \(\Omega\) changes the metric components but cancels exactly from the volume density. The local focal/singularity condition is controlled by \(J=0\), not by \(\Omega\). A sufficient condition over the radius-\(r\) disk is

\[
r\lVert\kappa\rVert<1.
\]

This is a local condition only. Global injectivity of the normal-bundle map remains a separate reach/self-overlap condition.

For a constant-radius normal disk, if the tube chart is globally injective and \(J>0\),

\[
\begin{aligned}
\operatorname{Vol}_4(\mathcal T_r)
&=\int_I\int_{B_r^3}(1-\kappa^Ty)\,d^3y\,ds\\
&=\int_I\frac{4\pi r^3}{3}\,ds\\
&=\boxed{L\,\frac{4\pi r^3}{3}},
\end{aligned}
\]

because the first moment \(\int_{B_r^3}y\,d^3y\) vanishes. This is a conditional Euclidean tube-volume identity, not a physical worldtube law.

## 4. Reverse map and frame-gauge issue

The metric also contains a reverse coordinate relation:

\[
g_{sa}(s,y)=\Omega_{ab}(s)y^b
\quad\Longrightarrow\quad
\boxed{\Omega_{ab}(s)=\frac{\partial g_{sa}}{\partial y^b}.}
\]

It must also satisfy the consistency condition

\[
\boxed{g_{ss}-J^2=\sum_{a=1}^3g_{sa}^2.}
\]

These are coordinate-frame statements. Under a smooth normal-frame rotation \(R(s)\in SO(3)\), with \(E\mapsto ER\) and \(y\mapsto R^Ty\),

\[
\kappa\mapsto R^T\kappa,\qquad
\Omega\mapsto R^T\Omega R+R^TR'.
\]

Consequently the pointwise entries of \(\Omega\) are frame-dependent. Along an interval, a suitable frame rotation can set the connection to zero locally. For a closed base curve, the obstruction to a periodic parallel frame is captured by the normal-frame holonomy (up to conjugacy).

Therefore **local frame twist is not automatically a physical twist**. A physical interpretation requires a material director/frame, a specified coupling to the tube, or a source-defined holonomy observable. The normal-bundle \(\Omega\) derived here is not automatically identical to the historical “time-normal angular rotation/torsion” seed recorded in Aldus work; the latter still lacks an operational connection, metric, units, and calibration law in the recovered note.

## 5. Natural-coordinate placement

If the centerline parameter is chosen as \(s=w=ct\) and the curve is unit-speed with respect to that parameter, then \(\kappa\) and \(\Omega\) have units \(\mathrm{m}^{-1}\). This is a conditional parameter choice in the Euclidean (++++) construction; it does not introduce Lorentzian signature or make \(w\) a timelike vector.

A physical time-rate can only be compared with \(\Omega\) after specifying the material transport speed and the map between the medium's velocity field and the tube's normal frame.

## 6. Actual measured comparator: NASA/Army HVAB rotor wake

**System:** model-scale, four-bladed, 11.08-ft-diameter HVAB rotor in the NFAC 80-by-120-ft wind tunnel.  
**Measurement:** phase-locked stereoscopic three-component PIV.  
**Case used:** collective pitch \(8^\circ\), wake age \(3^\circ\), blade 1.  
**Source:** Ramasamy et al., *Comprehensive Aerodynamic Analysis of PIV Measurements in the NFAC 80- by 120-ft Test Section Towards Understanding HVAB Hovering Rotor Characteristics*, Vertical Flight Society 80th Annual Forum, 2024; NASA Ames/Army HVAB released PIV data and ReadMe, initial release 2024-09-18.

The paper reports 200 acquired realizations for the condition and 180 accepted samples for extracting vortex properties after its filtering/acceptance procedure. It uses an eight-bin azimuthal analysis around the fitted vortex center. The reported mean core radius and mean peak swirl velocity are:

\[
r_c=13.37\ \mathrm{mm},\qquad
V_{\theta,\max}=40.02\ \mathrm{m\,s^{-1}},
\]

with between-sample standard deviations approximately

\[
\sigma_{r_c}=4.37\ \mathrm{mm},\qquad
\sigma_V=6.40\ \mathrm{m\,s^{-1}}.
\]

The authors report that the reconstructed core shape appears circular for this case. These are published, filtered experimental summary statistics, not raw single-instrument readings. The filtering, seeding voids, missing vectors, and accepted-sample selection are part of the measurement model.

A derived characteristic ratio of the reported means is

\[
\omega_*:=\frac{V_{\theta,\max}}{r_c}
=\frac{40.02}{0.01337}
=\boxed{2.9933\times10^3\ \mathrm{s^{-1}}}.
\]

The corresponding kinematic timescale is

\[
\tau_*:=\frac{2\pi}{\omega_*}
=\boxed{2.0991\ \mathrm{ms}}.
\]

This is a ratio of published means, not the mean of per-realization angular rates and not a fitted rigid-body rotation law.

The NASA PIV landing page exposes `CoreSize_SwirlVelocity.xlsx`, `TipVortexTrajectory.xlsx`, and the 733 MB vector-field archive; the spreadsheet itself was not retrieved in this run, so no raw sample-level reanalysis is claimed.

The reported marginal scatter fractions are

\[
\sigma_{r_c}/r_c=32.69\%,\qquad \sigma_V/V=15.99\%.
\]

The sample covariance between core radius and peak swirl velocity was not reported in the retrieved summary. Under first-order ratio propagation, allowing their correlation to range over \([-1,1]\), the relative one-standard-deviation scatter envelope is approximately 16.69%–48.68%, corresponding to about 500–1457 \(\mathrm{s^{-1}}\) around \(\omega_*\). This is a covariance-bounded linearized scatter envelope, **not** a confidence interval or a formal uncertainty of the mean.

## 7. What the measured comparator does and does not test

The measured \(V_{\theta,\max}/r_c\) is a kinematic scale of an ordinary-fluid vortex in the **responsive medium**. The geometric \(\Omega(s)\) is a normal-frame connection along a candidate **worldtube centerline**; with arc-length parameter it has units \(\mathrm{m}^{-1}\), not \(\mathrm{s}^{-1}\).

No mapping between these objects has been derived. In particular, the PIV value does not calibrate \(\Omega\), does not establish a worldtube-medium equivalence, and does not validate the H(s)H finite-core ansatz. It supplies an actual medium-side rotation comparator and a potential future falsification dataset once a source-defined coupling and independent prediction exist.

No parameter was fitted. No physical prediction was generated. No CODATA value was used because this run makes no fundamental-constant comparison; a later dimensional/natural-unit comparison must first document the CODATA edition, adjustment procedure, input correlations, evaluation/model dependence, and uncertainty.

## 8. Formalization and execution status

Existing relevant formal work was inspected:
- `FORMAL_VERIFICATION/HsHVerification/NadirFrameTelescoping.lean` formalizes discrete full-frame transport telescoping and a common left-frame gauge invariance. It does not formalize this continuous normal-bundle metric or its determinant.
- `FORMAL_VERIFICATION/HsHVerification/MovingPlaneTraceGeometry.lean` formalizes conditional moving-plane/section geometry, not the present framed-tube connection.
- PR #2936 and PR #2934 remain open drafts for observation-indexed projection composition; PR #3356 remains an open draft for Whirligig axis-pinned projection; PR #3242 is merged and contains the existing positive-Euclidean finite-core tube kernel. None was modified.

A local tool check found no `lean`, `lake`, or `elan` executable. No Lean 4/Mathlib compilation or actual Lean run was performed. No new tool, branch, PR, dependency, or theorem file was created. The determinant identity was checked symbolically with SymPy and numerically on 1,000 randomly generated skew-\(\Omega\), curvature, and normal-coordinate fixtures; maximum absolute determinant residual was \(8.9\times10^{-16}\). These are mathematical software checks, not Lean verification or physical validation.

**Lean target for the next authorized formalization:** define the explicit \(4\times4\) Gram matrix above over \(\mathbb R\), establish its determinant is \(J^2\), then formalize the skew-frame transformation and the gauge-invariant volume density. Compile the exact resulting module under the repository's pinned Lean/Mathlib toolchain and record theorem names, assumptions, `#print axioms`, exact commit, and successful Actions run. Do not claim that the formalized algebra establishes source fidelity or physical truth.

## 9. Project and operational state

- HsH branch observed: `main`, head `4920c4b345c2a05a3d6f733b4b9c99c4eab47a72`.
- No new branch/ref or PR created.
- No SAT-O/Blockwave equation altered.
- No BEDROCK promotion.
- No paper campaign gate advanced.
- No public issue-publisher trigger was available in the current run; public publication is therefore **NOT SUBMITTED**. This internal research record is not represented as a public paper or a public publisher artifact.
- The :24 task was independently read as enabled, active, existing-chat, with ID `6abda4c8eda88191bf23a6f2849e9a17` and its saved hourly America/New_York :24 schedule. No task fields were changed.

## 10. Return cursor

`h1688:s2 / ALDUS_LABEL_ONLY / CALDER_NEXT / FRAMED_TUBE_METRIC_GSS=J2+NORM_OMEGA_Y2 / GSA=OMEGA_Y / GAB=I / DET_G=J2 / VOLUME_DENSITY_INDEPENDENT_OF_OMEGA / TUBE_VOLUME=L*4PI_R3_OVER_3 / OMEGA_FRAME_GAUGE_DEPENDENT / HOLONOMY_OR_MATERIAL_FRAME_REQUIRED / HVAB_PIV_8DEG_WAKE3DEG_MEASURED_COMPARATOR / OMEGA_STAR=2993.2685_S-1 / TAU_STAR=2.099105_MS / COVARIANCE_NOT_REPORTED / LEAN_NOT_RUN / NO_PHYSICAL_WORLD_TUBE_MAPPING / NO_CODATA / NO_THEORY_PROMOTION / NO_PUBLICATION / TASK_PRESERVED`
