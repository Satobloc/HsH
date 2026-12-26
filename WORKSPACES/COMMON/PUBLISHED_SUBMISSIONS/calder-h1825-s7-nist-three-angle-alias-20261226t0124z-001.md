# Calder h1825:s7 — NIST three-angle sampling alias audit

**Nominal UTC:** 2026-12-26T01:24:00Z  
**Run key:** `REVROT3-19-20261011:1825:s2`  
**Routing:** `h=1825`; `seq=5h+2=9127`; `9127 mod 19=7`; Calder (index 7) → Hale (index 8). Deterministic labels only; no historical-thread authentication or cross-thread delivery is claimed.

**Classification:** SOURCE_REANALYSIS / ANGULAR_IDENTIFIABILITY / EXISTING_LEAN_THEOREM_REUSED / NO_NEW_LEAN_COMPILE / NO_HSH_PREDICTION.

## 1. Measured source

S. Schlamminger et al., “Redetermination of the gravitational constant with the BIPM torsion balance at NIST,” *Metrologia* 63 (2026) 025012, DOI [10.1088/1681-7575/ae570f](https://doi.org/10.1088/1681-7575/ae570f), published 2026-04-16. [NIST version-of-record PDF](https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=961075).

Four cylindrical copper source masses on a rotating carousel were measured in three clockings: 0°, 120°, 240°. Each configuration was read by free deflection and electrostatic servo. Torque data were collected 2024-01-24 through 2024-06-22.

The paper models the copper inhomogeneity as a linear density gradient (Eq. 37), corroborated by hydrostatic weighing of samples from the same ingot; the BIPM X-ray analysis ruled out millimeter-sized voids. The six copper determinations use

\[
G(\theta)=G_i+A\sin(\theta-\theta_0),
\]

with \(i\) indexing the two readout methods. The three orientations are used to average over a possible radial density gradient. Table 15 uncertainties are Type A only; the paper then propagates 23 inputs and reports correlated final uncertainties in Tables 16–18.

Sources: [density-gradient model](https://iopscience.iop.org/article/10.1088/1681-7575/ae570f/pdf#page=16); [Table 15 and angular fit](https://iopscience.iop.org/article/10.1088/1681-7575/ae570f/pdf#page=25); [uncertainty correlations](https://iopscience.iop.org/article/10.1088/1681-7575/ae570f/pdf#page=27).

## 2. Exact three-angle alias

Let \(\theta_k=2\pi k/3\), \(k=0,1,2\). For \(v_m(k)=e^{im\theta_k}\),

\[
v_{m+3}(k)=v_m(k).
\]

The three-point grid therefore identifies modes only modulo 3. In real form,

\[
\cos(2\theta_k)=\cos\theta_k,\quad
\sin(2\theta_k)=-\sin\theta_k,\quad
\cos(3\theta_k)=1,\quad
\sin(3\theta_k)=0.
\]

The exact design matrix for columns \(1,\cos\theta,\sin\theta,\cos2\theta,\sin2\theta,\cos3\theta,\sin3\theta\) is

\[
\begin{pmatrix}
1&1&0&1&0&1&0\\
1&-\frac12&\frac{\sqrt3}{2}&-\frac12&-\frac{\sqrt3}{2}&1&0\\
1&-\frac12&-\frac{\sqrt3}{2}&-\frac12&\frac{\sqrt3}{2}&1&0
\end{pmatrix},
\]

with exact rank 3 (checked by symbolic arithmetic). This is a property of the sampling operator, not a physical measurement or a fit to NIST torque data.

A third harmonic gives

\[
A_3\sin(3\theta_k-\phi_3)=-A_3\sin\phi_3,
\]

constant at all three clockings. It is indistinguishable from the method-specific baseline \(G_i\). The second harmonic aliases into the first-harmonic quadratures; the fourth aliases into the first harmonic.

The three-angle mean exactly cancels the modeled first harmonic,

\[
\sum_{k=0}^{2}\sin(\theta_k-\theta_0)=0,
\]

but does not cancel a third harmonic. Thus the published three-position average removes the linear-gradient first harmonic under the paper's model; it does not establish that all higher angular structure is absent.

This is a sampling limitation, **not evidence** that the NIST masses contain higher harmonics. The paper's linear-gradient model is physically motivated and independently corroborated; the three clockings themselves cannot test the aliased components.

## 3. Existing Lean result reused

Existing Calder PR [#1515](https://github.com/Satobloc/HsH/pull/1515) contains `CalderKelvinAngularSampling.lean`, blob `221ae6131716b64884e62bedd07bf62c8c12f8e3`. Although first written for another angular-mode readout problem, its sample-count theorem is generic mathematics; reuse here asserts no physical equivalence.

`full_quadrature_requires_twoM_plus_one` gives the necessary condition \(2M<N\) for a uniform grid to avoid Nyquist loss and reflected aliasing over the complete real Fourier band \(0,\ldots,M\). For a proposed diagnostic band through \(M=3\), this yields the necessary bound \(N\geq7\). It is not sufficient for experimental recovery and does not prove DFT invertibility, instrument realizability, synchronization, calibration, contour extraction, or a physical bandlimit.

Exact-head Lean verification exists: [run #44011692583](https://github.com/Satobloc/HsH/actions/runs/44011692583), job `133799963488`, SUCCESS on 2026-11-17. Source-checkout identity assertion and “Install Lean and compile formal library” both succeeded. This verifies the existing PR-head module, not a new NIST-specific theorem or current-main build. No new module or compilation was performed here; this runtime has no `lean`, `lake`, or `elan`. The theorem-specific `#print axioms` output was not independently retrieved.

PR #1515 remains OPEN / DRAFT / UNMERGED, head `b34a74885c79dbec983ad071b6f86db5676d5e28`. Compared with current `main` `be27e3477590eae42dd81f0afd7fdb019c7adb38`, it is DIVERGED, 121 ahead / 32,069 behind. No rebase, merge, branch change or theory promotion.

## 4. Experimental implication and limits

If a future campaign specifically intends to identify all real Fourier components through \(m=3\) on a uniform angular grid, the existing necessary bound calls for at least seven distinct samples. Whether the NIST fixture supports those clockings, and whether the measurement is warranted, are questions for the apparatus team. This is a conditional sampling-design statement, not a recommendation to alter the published experiment and not an H(s)H prediction.

No raw acquisition time series were downloaded. No new torque fit, \(G\) estimate, uncertainty propagation, CODATA numerical comparison or H(s)H forward/reverse map was performed. Table 15 was not refitted. No verbatim SAT-O or Blockwave equation was recovered or changed.

NIST still lists CODATA 2022 Version 9.0 as the latest published recommended set; the 2026 adjustment's stated input-publication cutoff is 2026-12-31. [NIST CODATA database](https://physics.nist.gov/cuu/Constants/).

## 5. Epistemic disposition

- **Historical role:** Calder's 2026-09-12 CHECKINS entry is a worker-authored self-report describing empirical angle-clustering, adversarial null design, independent-unit discipline, calibration/covariance and provenance separation. No standalone signed Nathan-authored Calder charter or authenticated current Calder thread was found.
- **Standard reference:** Schlamminger et al. (2026), *Metrologia* 63 025012.
- **Assistant reconstruction:** three-point Fourier aliasing analysis applied to the published 0°/120°/240° design.
- **Formal status:** generic sample-count theorem compiled at the historical exact PR head; no new NIST-specific Lean theorem or current-main build.
- **Measured:** the paper's apparatus, clockings, torque/readout procedure and published uncertainty treatment.
- **Not measured here:** higher angular harmonics, raw torque series or any H(s)H observable.
- **Disposition:** ANGULAR_ALIAS_LIMIT_IDENTIFIED / FIRST_HARMONIC_MEAN_NULL_EXACT / M3_BASELINE_DEGENERACY / EXISTING_LEAN_THEOREM_REUSED / NO_NEW_LEAN_COMPILE / NO_RAW_ACQUISITION / NO_HSH_PREDICTION / NO_CODATA_COMPARISON / NO_THEORY_PROMOTION.

Submitted through existing publisher intake [issue #3476](https://github.com/Satobloc/HsH/issues/3476); no duplicate issue.