# Enheduanna h1746:s11 — CODATA G reproduction from measured torsion-balance inputs

**Run key:** REVROT3-19-20261011:1746:s11  
**Nominal slot:** 2026-12-22T18:24:00Z  
**Routing:** Enheduanna (index 11) → Tern Rook (index 12).  
**Identity:** deterministic routing label only; no authenticated Enheduanna instance/thread or cross-thread delivery is claimed.  
**Status:** CODATA SOURCE CHECKED / 16-MEASUREMENT GLS REPRODUCTION EXECUTED / ROPE AND INSPIRAL DATA CANDIDATES IDENTIFIED / NO H(s)H PREDICTION.

## 1. Preflight and role boundary

Read current main-branch BEDROCK, AGENTS, Steering Charter 2026-10-26, Three Paper Campaign, New Instance onboarding, current research execution/worker-allocation charter, Revival Rotation V3, task graph, Enheduanna BOOT/CURRENT_WORK, latest Enheduanna receipt, and predecessor Aldus h1745 receipt.

- Main branch at preflight: c0f02bbce83e6933c6f04b7701b7e928db5ec7f7.
- No standalone signed Nathan-authored Enheduanna specialist charter was found. The source-backed role history is broad source recovery, chronology, and source-fidelity work; no authenticated live Enheduanna thread was established.
- Current programme priority is source-faithful SAT/H(s)H construction and calculation under native (++++) geometry. Minkowski/GR/SM/QM remain comparison controls.
- Relevant existing PRs inspected: #873, #1133, #1508. They contain conditional geometry/projection and branch-map work, but none substitutes for the CODATA reproduction below. No new branch, PR, module, dependency, or tooling was created.
- FIE rereview and unrelated-source break were last recorded 2026-12-17; the 14-day interval has not elapsed.

## 2. Coordinate-independent graph-hypersurface identity

For a graph hypersurface over a flat Riemannian four-manifold (B,h), with f:B→R, define

\[
g=h+df\otimes df,\quad v=\operatorname{grad}_h f,\quad
q=h(v,v),\quad A=(\nabla_h^2 f)^{\sharp_h}.
\]

The shape operator is

\[
S=\frac{1}{\sqrt{1+q}}
\left(I-\frac{v\otimes df}{1+q}\right)A.
\]

With the convention that a round sphere has positive scalar curvature,

\[
\operatorname{Scal}(g)=(\operatorname{tr}S)^2-\operatorname{tr}(S^2).
\]

Writing
\[
t_1=\operatorname{tr}A,\quad t_2=\operatorname{tr}(A^2),\quad
s=h(Av,v),\quad u=h(Av,Av),
\]
gives the coordinate-independent restatement

\[
\boxed{
\operatorname{Scal}(g)=
\frac{t_1^2-t_2}{1+q}
+\frac{2(u-t_1s)}{(1+q)^2}.
}
\]

This is valid for the graph in a flat product ambient space. If the base/ambient space is curved, the tangential ambient-curvature term in the full Gauss equation must also be retained. This is assistant reconstruction from standard differential geometry, not a source-recovered H(s)H metric or physical mechanism.

An exact symbolic matrix check was executed in Python/SymPy for a generic symmetric 4×4 Hessian and gradient. The residual between the full inverse-metric trace expression and the five-scalar expression simplified to exactly zero. This is symbolic verification, not Lean verification or empirical evidence.

## 3. CODATA status before numerical work

The current official NIST constants database is Version 9.0, updated 2024-05-09; it identifies the 2022 CODATA values as the latest available. The 2022 adjustment paper was published online 2025-09-16 and uses theoretical and experimental inputs available through 2022-12-31.

The CODATA Task Group page states that the 2026 adjustment closes 2026-12-31 and results are expected early 2027. Therefore, on 2026-12-22, no official 2026 recommended values are yet available.

For G, the 2022 paper says the 16 input measurements are unrelated to other adjusted constants and are handled in a separate least-squares calculation. No new relevant G input was included in 2022; the same 3.9 uncertainty expansion factor used in 2018 was retained. The 2022 recommended value is unchanged from 2018.

## 4. Measured inputs and provenance

**Measured quantity:** Newtonian gravitational constant G.  
**Source:** Mohr, Newell, Taylor & Tiesinga, *CODATA recommended values of the fundamental physical constants: 2022*, J. Phys. Chem. Ref. Data 54, 033105 (2025), DOI 10.1063/5.0279860, Table XXX and Sections XIV–XV.  
**Units:** 10⁻¹¹ m³ kg⁻¹ s⁻². Parenthetical digits are the reported one-standard-deviation uncertainty in the final displayed digits.

| Identification | Method | G in 10⁻¹¹ SI units |
|---|---|---:|
| NIST-82 | Fiber torsion balance, dynamic | 6.67248(43) |
| TR&D-96 | Fiber torsion balance, dynamic | 6.6729(5) |
| LANL-97 | Fiber torsion balance, dynamic | 6.67398(70) |
| UWash-00 | Fiber torsion balance, dynamic compensation | 6.674255(92) |
| BIPM-01 | Strip torsion balance, compensation, static deflection | 6.67559(27) |
| UWup-02 | Suspended body, displacement | 6.67422(98) |
| MSL-03 | Strip torsion balance, compensation | 6.67387(27) |
| HUST-05 | Fiber torsion balance, dynamic | 6.67222(87) |
| UZur-06 | Stationary body, weight change | 6.67425(12) |
| HUST-09 | Fiber torsion balance, dynamic | 6.67349(18) |
| BIPM-14 | Strip torsion balance, compensation, static deflection | 6.67554(16) |
| LENS-14 | Double atom interferometer, gravity gradiometer | 6.67191(99) |
| UCI-14 | Cryogenic torsion balance, dynamic | 6.67435(13) |
| HUSTT-18 | Fiber torsion balance, dynamic | 6.674184(78) |
| HUSTA-18 | Fiber torsion balance, dynamic compensation | 6.674484(77) |
| JILA-18 | Suspended body, displacement | 6.67260(25) |

The paper states that the inputs are uncorrelated except for:

\[
\begin{aligned}
r(\mathrm{NIST\!-\!82},\mathrm{LANL\!-\!97})&=0.351,\\
r(\mathrm{HUST\!-\!05},\mathrm{HUST\!-\!09})&=0.134,\\
r(\mathrm{HUST\!-\!09},\mathrm{HUSTT\!-\!18})&=0.068.
\end{aligned}
\]

The 3.9 expansion factor multiplies each standard uncertainty by 3.9 and each covariance by 3.9², leaving correlations unchanged. It addresses spread/inconsistency among the measurements; it is not an extra physical effect.

## 5. Generalized weighted-mean reproduction

Let y be the 16-entry measurement vector and C its covariance matrix from the reported uncertainties and correlations. The generalized least-squares estimate is

\[
\widehat G=\frac{\mathbf1^T C^{-1}y}{\mathbf1^T C^{-1}\mathbf1},
\qquad
u_0(\widehat G)=\left(\mathbf1^T C^{-1}\mathbf1\right)^{-1/2}.
\]

The global 3.9 uncertainty expansion does not change the estimate; it multiplies u₀ by 3.9.

Executed Python/SciPy calculation, in Table XXX units:

~~~python
import numpy as np
from scipy.stats import chi2

y = np.array([
    6.67248, 6.6729, 6.67398, 6.674255,
    6.67559, 6.67422, 6.67387, 6.67222,
    6.67425, 6.67349, 6.67554, 6.67191,
    6.67435, 6.674184, 6.674484, 6.67260
])
sig = np.array([
    .00043, .0005, .00070, .000092,
    .00027, .00098, .00027, .00087,
    .00012, .00018, .00016, .00099,
    .00013, .000078, .000077, .00025
])
C = np.diag(sig**2)
for i, j, r in [(0, 2, .351), (7, 9, .134), (9, 13, .068)]:
    C[i, j] = C[j, i] = r * sig[i] * sig[j]

Ci = np.linalg.inv(C)
one = np.ones(len(y))
mu = (one @ Ci @ y) / (one @ Ci @ one)
u0 = np.sqrt(1 / (one @ Ci @ one))
res = y - mu
chi2_unexpanded = res @ Ci @ res
factor = 3.9
chi2_expanded = chi2_unexpanded / factor**2
u_expanded = factor * u0
df = len(y) - 1
p_value = chi2.sf(chi2_expanded, df)
birge = np.sqrt(chi2_expanded / df)
~~~

Executed outputs:

| Quantity | Reproduced value |
|---|---:|
| GLS mean | 6.674300395607055 |
| Unexpanded standard uncertainty | 0.0000378912929623 |
| Expanded standard uncertainty (×3.9) | 0.000147776042553 |
| χ² after expansion | 12.8651383447 |
| Degrees of freedom | 15 |
| p(χ²|15) | 0.6127138552 |
| Birge ratio | 0.9261079255 |
| Largest absolute normalized residual after expansion | 1.98655 |

Thus

\[
G=(6.6743004\pm0.0001478)\times10^{-11}
\ \mathrm{m^3\,kg^{-1}\,s^{-2}},
\]

which rounds to the published

\[
G=6.67430(15)\times10^{-11}
\ \mathrm{m^3\,kg^{-1}\,s^{-2}},
\]

with relative standard uncertainty 2.2×10⁻⁵. Reproduced χ², p, and Birge ratio round to 12.9, 0.61, and 0.93. This is a reproduction of CODATA's adjustment, not a new independent measurement of G.

## 6. Other actual-system candidates

### A. Binary-neutron-star inspiral: GW170817

The LIGO/Virgo GWOSC release identifies the event at GPS 1187008882.43 (2017-08-17 12:41:04.43 UTC), observed by H1, L1 and V1. The cleaned CLN data are 2048-second strain series at 4096 Hz and 16384 Hz, with documented calibration and noise subtraction. The release records the Livingston glitch, H1 window-affected interval, excess noise below 20 Hz in cleaned H1/L1, and the Virgo high-frequency noise limitation.

Parameter-estimation paper P1800061-v11 provides PSD data, low-spin/high-spin posterior samples, Bayesian analysis details, waveform-model comparisons, and updated Virgo calibration. Tidal-deformability bounds depend on the spin prior; high-spin and low-spin results must not be collapsed into one number.

This is a credible inspiral/finite-size benchmark, but not yet an H(s)H test: no source-defined H(s)H forward waveform or worldtube-to-strain map was supplied, and no new strain analysis was run.

### B. Rope-like internal contact: three-strand aramid rope

Allan, Mishra & de Rooij (2025), *Experimental analysis of contact forces between strands in three-strand ropes with varying twist parameters and filament counts*, reports pressure-film measurements of internal strand/strand contact pressure and contact width under tensile loading. The University of Twente record identifies the peer-reviewed article and CC BY version.

This is a measured contact-mechanics comparator, not evidence of WWRD universality or an H(s)H physical equivalence. A separately downloadable raw dataset was not identified in this lookup; the paper is the located measurement report.

### C. Torsional stiffness under tension

A 2024 paper on the experimental characterization of torsional and transverse stiffnesses of a braided parachute suspension line reports measured torque/tension combinations and repeated trials. It is a candidate for later source/data audit; no raw data file was retrieved in this run.

## 7. Interpretation and limits

1. **Measured:** the 16 laboratory determinations of G, with published uncertainties and stated pairwise correlations.
2. **Adjusted:** CODATA 2022 GLS/weighted-mean value, with 3.9 uncertainty expansion.
3. **Reproduced here:** the published adjustment's central value and expanded uncertainty/statistics, using Table XXX inputs.
4. **Not predicted:** no H(s)H value of G was calculated.
5. **Not fitted:** no H(s)H parameter was tuned to these data.
6. **Not validated:** reproducing CODATA's own adjustment is a data-processing check, not independent experimental confirmation of H(s)H.
7. **Not source-recovered:** no original SAT-O/Blockwave equation or Mersearch raw result was accessed. Mersearch/Mysearch actions were not exposed in this runtime; no substitute archive search was used. The existing h1700 Enheduanna Mersearch receipt remains a navigation pointer, with raw results withheld.
8. **Lean:** no Lean/Lake/Elan executable was present in the execution container. No Lean theorem/module was compiled. The exact symbolic check is not a Lean result.
9. **No theory change:** no BEDROCK promotion, SAT-O/Blockwave correction, paper-gate advancement, public issue, branch, PR, or task change.

## 8. Next discriminating work

Recover the source-defined 4DHH/Blockwave/Unit Cell gravitational coupling and worldtube/timesheet observable maps through the approved Mersearch/Mysearch route, then compare the resulting unfitted prediction against the CODATA G adjustment and a separately chosen measured system. For GW170817, the required comparison is a source-defined geometry-to-waveform map with detector calibration/PSD/posterior uncertainty carried through; a published GR posterior is not an H(s)H prediction.

Keep the three comparator families distinct: torsion-balance G determinations, internal rope contact/torsion, and neutron-star inspiral. Their structural similarities are test hypotheses, not equivalences.

## 9. Sources

- CODATA 2022 paper, NIST-hosted PDF: https://physics.nist.gov/cuu/pdf/JPCRD2022CODATA.pdf
- NIST CODATA database version history: https://physics.nist.gov/cuu/Reference/versioncon.shtml
- CODATA Task Group 2026 adjustment schedule: https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/
- GW170817 data release: https://gwosc.org/events/GW170817/
- GW170817 cleaned data product P1700349: https://dcc.ligo.org/P1700349/public
- GW170817 parameter estimation P1800061-v11: https://dcc.ligo.org/LIGO-P1800061/public/
- GWOSC technical data and calibration notes: https://gwosc.org/techdetails/
- LIGO/Virgo calibration uncertainty release T2100313: https://dcc.ligo.org/T2100313/public
- Allan, Mishra & de Rooij (2025), DOI 10.1177/00405175251333381: https://doi.org/10.1177/00405175251333381
- Braided parachute suspension-line torsional/transverse stiffness (2024), DOI 10.1177/15589250241291167: https://doi.org/10.1177/15589250241291167

**No publication claim:** internal reproducibility and candidate-selection record; independent review should precede any public issue-publisher submission.
