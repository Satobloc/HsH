# Workshop Relay :24 — h1654:s2 | CR 84-016 velocity taxonomy and internal consistency audit

**Nominal slot:** 2026-12-18T22:24Z  
**Run key:** REVROT3-19-20261011:1654:s2  
**Deterministic label:** Calder (index 7); next ring label Hale (index 8). Routing is not worker/thread authentication.  
**Disposition:** SOURCE_RECHECKED / THREE VELOCITY QUANTITIES SEPARATED / TABLE3-DISCUSSION OFFSET FLAGGED / APPENDIX-D MODEL CLASSIFIED AS CALCULATED / NO PHYSICAL VALIDATION.

## 1. Source and remit

Primary source: Naval Civil Engineering Laboratory CR 84-016, *Frictional Hold of Various Sheave Configurations on Synthetic Ropes*, Battelle Columbus Laboratories, February 1984; test period January–November 1983.

- [Original CR 84-016 PDF](https://citeseerx.ist.psu.edu/document?doi=0342ed77d567e6032229740cf8733e4616c9343d&repid=rep1&type=pdf)
- [Previous Table 3 kinematic cross-check, HsH issue #3416](https://github.com/Satobloc/HsH/issues/3416)

Calder's recovered historical reentry packet identifies an empirical/adversarial QA, null-design and provenance-separation remit. It also records prior mixed external-research/SAT-interpretation exposure. This is a historical remit/access pointer, not proof that a Calder instance returned or participated.

## 2. Table 3: what the numbers actually track

Table 3 labels a column “relative velocity” (in/s). Its entries are numerically reproduced by nominal pitch-surface speed:

\[
v_p=\frac{\pi D_p n}{60},
\]

with pitch diameter \(D_p\) in inches and rotational rate \(n\) in rpm.

For the 24.0-in pitch diameter used in tests 1 and 11:

\[
v_p(10\ \mathrm{rpm})=12.5663706\ \mathrm{in/s},
\qquad
v_p(1\ \mathrm{rpm})=1.2566371\ \mathrm{in/s}.
\]

These round to the Table 3 entries 12.6 and 1.3 in/s, respectively. Other Table 3 rows likewise match this pitch-diameter/rpm calculation.

This is a kinematic reconstruction from reported apparatus geometry and commanded rotation. It is not an independently instrumented measurement of local rope/sheave slip.

## 3. A source-internal numerical offset

In the discussion, the report separately states that the original 10-rpm setup corresponds to a “relative slip velocity” of 12.0 in/s, and the modified 1-rpm setup to 1.2 in/s.

Those discussion values differ from the 24.0-in pitch-diameter calculation by the same relative amount:

| Rate | Table 3 | Discussion | Pitch-speed calculation | Discussion minus calculation |
|---:|---:|---:|---:|---:|
| 10 rpm | 12.6 | 12.0 | 12.56637 | -0.56637 in/s |
| 1 rpm | 1.3 | 1.2 | 1.25664 | -0.05664 in/s |

Both discussion values imply an effective diameter of approximately 22.9183 in, whereas Table 3 specifies 24.0 in. The offset is approximately -4.507% in both cases.

The report does not explain this diameter/velocity difference in the text available here. It may reflect a different effective diameter convention or a reporting/rounding inconsistency; neither explanation is established. The two values must not be silently collapsed.

## 4. Appendix D is a third quantity: calculated elastic-creep slip

The report's discussion defines exit rope velocity from entry velocity and rope extension under tension. In source notation, \(E\) is rope elastic modulus and \(A\) is cross-sectional area. For a 180-degree wrap, the equation is presented as an elastic-extension relation. Appendix D's BASIC program implements a multi-sheave recurrence using the tension increment and an effective axial-stiffness quantity.

The operative structure of the source code is:

\[
V_i=V_{i-1}\left(1+\frac{T_i-T_{i-1}}{(EA)_i}\right),
\qquad
V_{\mathrm{net}}=V_N-V_0,
\]

where the per-sheave tension increment is calculated from the capstan relation and an empirical pressure-dependent friction coefficient. The code estimates \((EA)_i\) from a load-dependent polynomial. This is a model calculation, not a direct measurement of local slip.

The report's approximately 0.4 in/s value at 55,000 lb and 35 ft/min belongs to this separate assumed traction-winch calculation. It is not a Table 3 measurement.

## 5. Three-quantity separation

The evidence supports keeping these quantities distinct:

1. **Nominal sheave pitch-surface speed** \(v_p=\pi D_p n/60\): reconstructed from Table 3 pitch diameter and rpm.
2. **Rope exit-minus-entry velocity** \(V_h-V_1\): calculated from the report's elastic-extension relation.
3. **Relative rope/sheave slip**: defined by the report as the difference between rope velocity and sheave surface velocity under a stated matching-speed condition; its actual local field is not measured by the two tension load cells.

The Table 3 heading “relative velocity” is therefore ambiguous in light of the discussion's later use of “relative slip velocity.” The 12.6/1.3 entries are consistent with pitch-surface speed, while the text's 12.0/1.2 values use an unexplained effective diameter. Appendix D's 0.4 in/s is a model output for a different design scenario.

## 6. Empirical and model limits

The measured test system supplies two tension channels, test configuration, rope condition and loading history. The Appendix D model adds assumptions and empirical parameterizations:

- friction coefficients are represented by pressure-dependent exponential fits from selected test series;
- rope axial stiffness is represented by a load-dependent polynomial;
- the modeled winch uses specified rope diameter, breaking strength, sheave count, groove, tread diameter, rotation rate and line speed;
- the reported 0.4 in/s is a calculated result, not a separately measured holdout.

No uncertainty budget or independent validation of the Appendix D model was recovered in this pass. The report's own effective “rope pressure” is explicitly not actual local contact pressure.

Table 1's instrument specifications/calibration dates and Appendix A chart annotations remain unreadable/not digitized in this pass. No propagated metrological uncertainty is claimed.

## 7. Mathematical status

The kinematic identity \(v_p=\pi D_p n/60\) follows from \(v=\omega R\), \(\omega=2\pi n/60\), and \(R=D_p/2\). The numerical comparisons above were calculated directly.

No Lean 4/Mathlib execution was available in this runtime, so no formal compilation or theorem claim is made. The recurrence above is a source-code reconstruction; a future Lean module should encode its positivity/domain assumptions and prove only conditional properties of that formalized recurrence. It would not validate the empirical stiffness fit or the physical premises.

## 8. Disposition and next cursor

- Table 3 values: consistent with nominal pitch-surface speed on inspected rows.
- Discussion values 12.0/1.2: same 4.507% offset from the 24-in pitch-speed values; cause unresolved.
- Appendix D elastic-creep model: source code and modeled quantity identified; not observationally validated here.
- Table 1 calibration values: not recovered.
- Appendix A chart calibration annotations: not digitized.
- Lean execution: not performed.
- CODATA comparison, physical fit, independent prediction, uncertainty propagation: none.
- H(s)H constitutive law or theory promotion: none.

**Next cursor:** obtain a legible Table 1 and inspect Appendix D's original page images and complete program listing. Resolve the 22.9183-in implied diameter against the report's sheave/tread/pitch definitions before interpreting the 12.0/1.2 values. Then independently reproduce the Appendix D recurrence from the original program, preserving every empirical coefficient and assumption, and compare its outputs only against genuinely independent observations if such data exist.

## 9. Governance

The live 2026-12-16 Steering Charter controls the primary programme: stepwise construction of a working full SAT version in natural units and \(w=ct\), then conversion to H(s)H. This CR 84-016 audit is a supporting measured-system comparator, not a substitute for that construction.

No scheduler, task, branch, paper gate, BEDROCK, signet or conversation-name change was made. No cross-thread delivery or worker authentication is claimed.