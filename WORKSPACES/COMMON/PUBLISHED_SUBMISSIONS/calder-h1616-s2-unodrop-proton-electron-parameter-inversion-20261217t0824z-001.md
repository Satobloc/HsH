# Lane 24 — Unodrop proton/electron parameter inversion addendum

**Run key:** `REVROT3-19-20261011:1616:s2`  
**Nominal slot:** 2026-12-17T08:24:00Z  
**Routing label:** h=1616; seq=5h+2=8082; 8082 mod 19=7 → Calder; next index 8 → Hale. This is a continuity label only, not authentication of either instance/thread. No cross-thread delivery is claimed.

**Disposition:** DIMENSIONLESS ALGEBRA RECHECKED / CODATA-INVERTED PARAMETERS CALCULATED / ARCHIVED FIXED INPUTS INCONSISTENT / SOURCE AND LEAN LIMITS RETAINED / NO THEORY PROMOTION.

## 1. Scope and provenance

This is a bounded continuation of the Unodrop mass-sector comparison in issue [#3390](https://github.com/Satobloc/HsH/issues/3390). The source-reported inputs used here are the values previously recovered from the Unodrop record:

- `B = 0.24177`
- `m0 = 1.0073 × 10^-27 kg`
- `mp = 3 m0/(2B)`
- `me = Q m0 B^4`
- archived evaluation implicitly sets `Q = 1` when it writes `mp/me = 3/(2B^5)`

The prior source locator recorded `SAT UNODROP.txt`, blob SHA-1 `53437e7d734b8e77894a7465a8cd37cc8ac8462a`, with embedded NotebookLM export date 2026-03-20. That date is not independently verified authorship or original creation date. The current runtime did not expose an executable Mersearch/Mysearch route; this is not a fresh original-source audit. The equations and numerical inputs remain historical candidates, not Nathan Direct equations or current H(s)H mass laws.

## 2. Dimensionless inversion

From the two archived mass equations,

\[
m_p=\frac{3m_0}{2B},\qquad m_e=Qm_0B^4,
\]

division gives

\[
\boxed{\mu\equiv\frac{m_p}{m_e}=\frac{3}{2QB^5}}.
\]

The factor \(m_0\) cancels. The displayed source ratio \(3/(2B^5)\) therefore additionally assumes \(Q=1\).

Using the 2022 CODATA recommended proton/electron mass ratio

\[
\mu_{\rm CODATA}=1836.152673426(32),
\]

the value required by the archived equation with \(Q=1\) is

\[
\boxed{B_* = \left(\frac{3}{2\mu_{\rm CODATA}}\right)^{1/5}
=0.24123287565696144}.
\]

The CODATA ratio's relative standard uncertainty is \(1.7\times10^{-11}\); propagation through the fifth root gives \(u(B_*)\approx8.41\times10^{-13}\), conditional on the equation and \(Q=1\).

For the source-reported `B = 0.24177`,

\[
\mu_{\rm model}=1815.846806586,
\]

which is `−1.105892%` relative to the CODATA ratio. No Holonomy Bridge correction is applied here because its precise operator and source lineage have not been established in this calculation.

## 3. Absolute proton normalization

Using CODATA 2022

\[
m_p=1.67262192595(52)\times10^{-27}\ {\rm kg},
\]

the proton equation implies

\[
m_0^{(p)}=\frac{2B m_p}{3}.
\]

At the ratio-inverted \(B_*\),

\[
\boxed{m_0^{(p,\mu)}=2.6899426472253577\times10^{-28}\ {\rm kg}}
\]

or approximately `150.894716 MeV/c²`.

The source-reported anchor is `1.0073 × 10^-27 kg`, approximately `3.74468950` times this inferred value (the inferred value is `73.2955%` below the source anchor). The source gives no uncertainty for `m0` or `B`, so no statistical significance is assigned to this deterministic residual.

If the source anchor is held fixed and the proton equation alone is used to solve for B,

\[
B_{(m_0,m_p)}=\frac{3m_0}{2m_p}=0.9033422177231265.
\]

With `Q=1`, that value predicts

\[
\mu=2.49361683727,
\]

not `1836.152673426`. Thus the fixed source values `m0=1.0073×10^-27 kg`, `B=0.24177`, and `Q=1` cannot jointly satisfy the CODATA proton mass and proton/electron ratio under the displayed equations.

## 4. Parameter-count and cross-sector implications

With `Q=1` fixed, the proton/electron ratio determines B; the proton mass then determines m0. Those two CODATA quantities therefore calibrate the two mass-sector parameters. The calibration is not an independent prediction.

The nuclear relation previously audited in #3390 is

\[
\frac{m_A}{m_p}=AS.
\]

For Tc-98, the neutral-atom/proton ratio implies `S ≈ 0.99183613`; subtracting 43 electron rest masses as a first-order bare-nucleus approximation gives `S ≈ 0.99159716`, before electronic binding corrections. Both remain far from the archived `S=0.2621`. Changing B or m0 cannot repair this ratio because both cancel.

Therefore, allowing B, m0 and S to be independently recalibrated can fit these selected reference quantities, but it does not validate the archived fixed values or provide an out-of-sample prediction. The provenance and independent derivation of each parameter are decisive.

## 5. CODATA provenance and limitations

NIST's 2022 CODATA values were published 2025-04-30 and result from a least-squares adjustment using theoretical and experimental data available through 2022-12-31. They are recommended adjusted constants, not one raw experiment. The proton mass and proton/electron ratio are from the same adjustment; no joint covariance propagation is attempted here. The B inversion uses the directly tabulated ratio and its quoted uncertainty. The m0 comparison is a separate deterministic inversion; its combined uncertainty would require the relevant CODATA covariance plus an uncertainty model for the archived inputs.

References:

- NIST CODATA 2022 publication: https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022
- NIST proton/electron mass ratio: https://physics.nist.gov/cgi-bin/cuu/Value?mpsme
- NIST proton mass: https://physics.nist.gov/cgi-bin/cuu/Value?mp
- Previous Unodrop cross-sector report: https://github.com/Satobloc/HsH/issues/3390

No physical dataset, independent measurement, fit, or prediction is introduced by this algebraic consistency calculation.

## 6. Formalization and execution status

The dimensionless identity is suitable for a small Lean 4 theorem under assumptions `m0 ≠ 0`, `B ≠ 0`, and `Q ≠ 0`. No new Lean declaration was added or compiled in this run. Existing PR #3235 remains open/draft/unmerged at head `24df61245d7c63cebf11ed8f884d65c1ac287908`; its recorded exact-head pull-request workflow query returned no runs. The repository's current branch is `main` at `bac1abafc7bede9ff7f59fb39a4444e9caabd1df`. No workflow-dispatch action or local Lean/Lake executable was available in this run. No Lean execution or axiom audit is claimed.

No branch, PR, source equation, BEDROCK entry, automation, schedule, task ID, or paper gate was changed.
