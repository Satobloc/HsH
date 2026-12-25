# Aster h1805:s2 — NIST/BIPM finite-body readout sensitivity and geometric identifiability

**Nominal UTC:** 2026-12-25T05:24:00Z  
**Run key:** `REVROT3-19-20261011:1805:s2`  
**Classification:** ASSISTANT_RECONSTRUCTION / PRIMARY_PAPER_TABLE_REANALYSIS / NO_HSH_PREDICTION / NO_LEAN_RUN

## 1. Routing, source authority, and role boundary

- \(h=1805\); \(seq=5h+2=9027\); \(9027\bmod19=2\): Aster (index 2).
- Next ring label: Ariadne (index 3).
- Routing is deterministic only. No authenticated Aster or Ariadne instance/thread, and no cross-thread delivery, is claimed.

The historical Aster raw conversation was fetched by its recorded immutable blob SHA-1 `1bf6e65c4ac1650297acb67d7e39f700454a03c8`. The full export contains 39 user-role messages. The directly relevant 2026-09-21 instruction prioritizes uniting the geometric solvers across UI/TX, Whirligig/Donut, spheres, Gendarme/Graticule, superhelices/hyperhelices, transformations, nested structures, 4D work, and planes of rotation. Separate direct messages assign source-fidelity review and historical Paper A review. No signed standalone Aster charter was found. Current Code Grurple state remains REVIEW FROZEN / CROSS-READ OPEN; no Paper A review was undertaken here.

## 2. Live control preflight

Read current `main` copies of BEDROCK, AGENTS, Steering Charter 2026-10-26, Three Paper Campaign, New Instance Start Here, Phase Steering, Revival Rotation V3, thread-first rule, Aster BOOT/CURRENT_WORK/INBOX/CONTINUITY, and the latest h1804 receipts. Main ref at preflight: `34cd0f601bbbc648f645976ae46dafde96e8f8ad`.

The controlling December 16 Steering Charter keeps the :24 task as H(s)H generative geometry/worldtube/CODATA. The whole-programme primary priority remains stepwise construction of a working SAT model in natural units and \(w=ct\), followed by H(s)H conversion. This report is a measured-system comparator and does not displace that priority.

The existing NIST/BIPM covariance and contrast work was checked before calculation: issues #3476, #2282 and #2284. The covariance-only GLS, common readout contrast and material-by-readout interaction are not repeated.

## 3. Primary source and measurement chain

Primary source: S. Schlamminger et al., “Redetermination of the gravitational constant with the BIPM torsion balance at NIST,” *Metrologia* 63 (2026) 025012, DOI [10.1088/1681-7575/ae570f](https://doi.org/10.1088/1681-7575/ae570f), published 2026-04-16. The [NIST-hosted version-of-record PDF](https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075) was opened and read at the geometry, readout, sensitivity, technical-data, dimensional-metrology and uncertainty sections.

The apparatus uses four cylindrical source masses on a rotating carousel and four cylindrical test masses on a suspended torsion disk. With \(\Delta\phi=\phi_s-\phi_t\), the finite-body torque model is

\[
N(\Delta\phi)=G\frac{8m_sm_t}{R_s}\Gamma(\Delta\phi),
\]

where \(\Gamma\) is a dimensionless mass-integration factor calculated from the measured component geometry. The paper reports \(\Gamma_{\max}\approx0.485\) for this geometry.

The two readout maps are distinct:

\[
G_f=\frac{\omega_0^2R_s}{16m_sm_t\Gamma_{\max}}I\Delta\phi_t
\]

for free deflection (Eq. 8), and

\[
G_s=\frac{R_s}{16m_sm_t\Gamma_{\max}}\Delta\langle N_{\rm el}\rangle
\]

for ideal electrostatic servo (Eq. 20), with the measured finite-gain residual twist correction \(\kappa\Delta\phi_t\) added in the actual torque balance.

This is not one scalar measurement repeated four times. It is one finite-body gravitational coupling observed through mechanically and electrically distinct readout chains, across copper and sapphire source-mass campaigns.

## 4. New result: local log-sensitivity contrast

Table 1 reports relative sensitivities

\[
c_x(y)=\frac{x}{y}\frac{\partial y}{\partial x}
      =\frac{\partial\ln y}{\partial\ln x}.
\]

For input order \((m_s,m_t,R_s,R_t,I_{\rm disk},\phi_t)\), the published rows are:

\[
J=
\begin{pmatrix}
-1&-0.1&-5.4&2.4&0.11&1\\
-1&-1&-5.4&4.4&0&-1
\end{pmatrix},
\qquad
y=(G_f,G_s).
\]

Therefore the first-order sensitivity of the free/servo ratio is the row difference:

\[
\nabla_{\ln x}\ln(G_f/G_s)
=(0,\;0.9,\;0,\;-2,\;0.11,\;2).
\]

This yields a concrete local identifiability separation:

- Source mass \(m_s\) cancels to first order in the method ratio.
- Source mounting-circle radius \(R_s\) also cancels to first order.
- Test-mass mass \(m_t\), test-mass mounting radius \(R_t\), disk inertia \(I_{\rm disk}\), and fitted pendulum angle \(\phi_t\) do not cancel.
- The \(R_t\) sensitivity differs materially between methods (2.4 versus 4.4).
- The \(R_s\) sensitivity is large (-5.4) but common to both methods, so a free/servo contrast cannot diagnose an \(R_s\) error.

The displayed \(2\times6\) sensitivity matrix has rank 2 (computed from the rounded published coefficients). Thus these two scalar readouts alone cannot identify six independent infinitesimal input perturbations. The ratio supplies one particular nuisance-cancelling contrast; it does not invert the full geometry.

This is a local differential statement about the paper's standard-physics estimator, not a global invariance and not an H(s)H response.

## 5. Geometry uncertainty contribution

Table 2 gives \(R_s=213.9642\) mm and \(R_t=120.0315\) mm. Table 4 gives combined standard uncertainties \(u(R_s)=230\) nm and \(u(R_t)=200\) nm.

First-order single-input contributions, using Table 1, are:

\[
u_r(R_s)=\frac{230\ {\rm nm}}{213.9642\ {\rm mm}}
        =1.07495\ {\rm ppm},
\]

\[
|c_{R_s}|u_r(R_s)=5.8047\ {\rm ppm}
\]

for either method.

For the test-mass mounting radius:

\[
u_r(R_t)=\frac{200\ {\rm nm}}{120.0315\ {\rm mm}}
        =1.66623\ {\rm ppm},
\]

giving approximately 3.999 ppm for \(G_f\) and 7.331 ppm for \(G_s\).

These are individual first-order sensitivity contributions, not a complete combined uncertainty budget. No quadrature combination is asserted because the full covariance among geometric inputs and all other model terms has not been reconstructed here.

## 6. Partial-arc geometry and reverse-map limitation

The dimensional-metrology section adds an important qualification to any reverse reconstruction:

- The CMM could not access a full \(360^\circ\) around the installed masses.
- Test-mass coverage was approximately \(120^\circ\); source-mass coverage was approximately \(190^\circ\)–\(210^\circ\).
- The original masses exhibited micrometre-scale tri-lobed form error and the source masses were slightly tapered.
- Partial-arc cylinder fitting can bias inferred center and mounting-circle radius.
- Diamond-turned replacement test masses reduced the partial/full-coverage discrepancy to about \(-0.05\ \mu\mathrm m\); the original test masses differed by about \(0.98\ \mu\mathrm m\).
- Table 3 records source-mass partial/full-coverage differences varying with carousel position and orientation.
- Table 4's combined radius uncertainties are 230 nm for \(R_s\) and 200 nm for \(R_t\).

Thus a reverse geometry map cannot treat the mass bodies as ideal cylinders with perfectly observed centers. It must retain sampling geometry, form error, taper, temperature/CTE correction and the actual campaign-specific mounting-radius determination. A scalar \(G\) estimate cannot recover those degrees of freedom.

## 7. Explicit map composition and epistemic boundary

The standard forward composition is:

\[
q_{\rm body}
\longrightarrow
\Gamma(q_{\rm body},\Delta\phi)
\longrightarrow
N_g(\Delta\phi)
\longrightarrow
\begin{cases}
\text{free-deflection dynamics and angle readout}\\
\text{electrostatic capacitance-gradient torque readout}
\end{cases}
\longrightarrow (G_f,G_s).
\]

The reverse map is many-to-one at the two-readout sensitivity level. It needs independent geometric metrology, mass-density characterization, alignment, disk inertia, angle calibration, capacitance-gradient calibration, environmental/systematic terms and their covariance.

The experiment is a useful finite-body rotating/contact-free benchmark. It does not establish a physical equivalence to climbing-rope mechanics, a universal finite-core law, or an H(s)H worldtube/timesheet response. No H(s)H candidate observable, prediction, fit, holdout or falsifier was instantiated.

## 8. Formalization and execution status

A definite linear-algebra statement is available: the rank of a \(2\times6\) matrix is at most 2, and the method-ratio sensitivity is the difference of the two rows. The numerical rank and row difference were checked with exact rational arithmetic on the displayed decimal coefficients. The local runtime has no `lean`, `lake` or `elan` executable. No Lean 4/Mathlib compilation or execution is claimed; the formal proof remains outstanding.

The theorem, if formalized, would check only the exact matrix statement. It would not establish that the published sensitivity coefficients are correctly transcribed, that the experimental model is complete, or that any H(s)H physical premise is true.

## 9. CODATA and disposition

The fresh NIST [CODATA programme page](https://www.nist.gov/programs-projects/codata-values-fundamental-physical-constants) and [database version history](https://pml.nist.gov/cuu/Reference/versioncon.shtml) continue to identify CODATA 2022 Version 9.0 as the latest published recommended set. No new recommended set was found in this run.

**Disposition:** MEASURED_SYSTEM_SOURCE_READ / FORWARD_READOUT_MAP_RECONSTRUCTED / LOCAL_SENSITIVITY_CONTRAST_COMPUTED / PARTIAL_ARC_GEOMETRY_LIMIT_IDENTIFIED / CODATA22_LATEST / NO_RAW_ACQUISITION_DATA / NO_HSH_PREDICTION / LEAN_NOT_RUN / NO_THEORY_PROMOTION.

Existing issue #3476 is reused; no duplicate issue is appropriate. Existing issues #2282/#2284 remain the prior covariance-aware contrast work. This artifact is a new geometric/readout-sensitivity addendum, not a repetition of those results.
