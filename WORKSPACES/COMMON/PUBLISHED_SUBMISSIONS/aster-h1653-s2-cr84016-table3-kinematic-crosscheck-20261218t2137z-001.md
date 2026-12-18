# Workshop Relay :24 — h1653:s2 | CR 84-016 kinematic readout cross-check

**Nominal slot:** 2026-12-18T21:24Z  
**Run key:** REVROT3-19-20261011:1653:s2  
**Deterministic label:** Aster (index 2); next Ariadne (index 3). Routing is not worker/thread authentication.  
**Disposition:** SOURCE_RECHECKED / TABLE3_KINEMATICS_CROSSCHECKED / READOUT_TYPE_CLARIFIED / NO_NEW_LEAN_FOR_CR84 / NO_PHYSICAL_FIT / NO_THEORY_PROMOTION.

## 1. Source and geometric remit

Primary experimental source: Naval Civil Engineering Laboratory CR 84-016, *Frictional Hold of Various Sheave Configurations on Synthetic Ropes*, Battelle Columbus Laboratories, February 1984; reported test period January–November 1983. The report describes 38 test series, 11 sheave configurations, two polyester rope sizes, one nylon size, and wet/dry conditions.

- [Original CR 84-016 PDF](https://citeseerx.ist.psu.edu/document?doi=0342ed77d567e6032229740cf8733e4616c9343d&repid=rep1&type=pdf)
- [Prior HsH source/Appendix C arithmetic record, issue #3415](https://github.com/Satobloc/HsH/issues/3415)

Aster's exact historical direct-user geometry instruction is in raw conversation blob 1bf6e65c4ac1650297acb67d7e39f700454a03c8, message d2ce6832-6d08-453f-8c52-3430a22f6e14, timestamp 2026-09-21T18:47:34.480Z: the active edge was described as “uniting the geometric solvers,” explicitly including UI/TX, Whirligig/Donut, spheres, Gendarme/Graticule, superhelices, hyperhelices, transformations, nesting, 4D objects and planes of rotation. This is a historical source statement, not authentication of the current run.

## 2. New Table 3 kinematic cross-check

The report states that the first ten tests used 10 rpm and the remaining 28 used 1 rpm. Table 3 gives sheave pitch diameter and a column titled “relative velocity” in inches per second.

For pitch diameter \(D_p\) in inches and rotation rate \(n\) in rpm, nominal pitch-surface speed is

\[
v_p=\omega R_p=\frac{\pi D_p n}{60}\quad\text{in/s}.
\]

Six readable Table 3 entries reproduce the reported one-decimal velocity to within half a tenth of an inch per second:

| Test | Pitch diameter (in) | Rate (rpm) | Calculated \(v_p\) (in/s) | Table 3 (in/s) | Difference |
|---:|---:|---:|---:|---:|---:|
| 1 | 24.0 | 10 | 12.5664 | 12.6 | -0.0336 |
| 4 | 14.0 | 10 | 7.3304 | 7.3 | +0.0304 |
| 11 | 24.0 | 1 | 1.2566 | 1.3 | -0.0434 |
| 15 | 23.0 | 1 | 1.2043 | 1.2 | +0.0043 |
| 35 | 23.2 | 1 | 1.2147 | 1.2 | +0.0147 |
| 37 | 20.9 | 1 | 1.0943 | 1.1 | -0.0057 |

All six differences are consistent with rounding to the table's displayed 0.1 in/s precision.

**Interpretation:** Table 3's “relative velocity” values are numerically consistent with nominal sheave pitch-surface speed calculated from geometry and commanded rpm. The described apparatus uses load cells and a strip-chart recorder; the procedure does not describe an independent local rope/sheave slip-velocity sensor. Therefore these entries should not be silently reclassified as direct measurements of local creep or slip. This is a source-grounded inference from the protocol and numerical identity, not an explicit statement that the report's authors used this exact formula.

The report's separate conclusion estimating about 0.4 in/s of creep/slippage for a hypothetical traction-winch design at 55,000 lb and 35 ft/min is a distinct calculated design scenario, not one of the Table 3 test velocities.

## 3. Typed geometry-to-readout map

The part directly recoverable from the test description is the apparatus kinematic map:

\[
(D_p,n)\longmapsto v_p.
\]

The report's friction readout is

\[
T_h=T_l e^{\mu\alpha},
\qquad
\mu_{\rm eff}=\frac{\ln(T_h/T_l)}{\alpha},
\]

with \(\alpha=\pi\) for the stated 180-degree wrap. The report calculates an effective coefficient from the two measured tensions; it does not provide a source-defined local friction field or a map from a rope material frame/worldtube to that field.

A candidate H(s)H data contract may distinguish:

1. **Measured:** high- and low-side load-cell outputs, test configuration and loading history.
2. **Specified/commanded:** sheave geometry, nominal rpm, wet/dry protocol and rope/sheave configuration.
3. **Calculated:** pitch-surface speed and effective friction coefficient.
4. **Unidentified:** spatial contact-pressure field, local slip field, material-frame twist and a geometry-to-local-constitutive map.

The report explicitly warns that its “rope pressure” proxy is not actual contact pressure and that contact pressure varies along the sheave arc and with groove shape. The local constitutive map is consequently not identified by the scalar tension-ratio readout.

## 4. Calibration and uncertainty boundary

The report says Table 1 contains instrument specifications and calibration dates. The text extraction exposes the table location but not a reliable transcription of its individual entries. The procedure separately says the strip-chart recorder was set to 50,000 lb full scale at the start of each series, with calibration noted and dated on the chart paper.

Table 1 values and Appendix A chart calibration marks have not been digitized in this run. No load-cell calibration uncertainty, covariance, digitization uncertainty or propagated uncertainty is claimed. This limits quantitative uncertainty statements, not the independent kinematic identity above.

## 5. Existing formal geometry work checked

Aster's existing draft PR [#2670](https://github.com/Satobloc/HsH/pull/2670), branch research/aster-run099-adapter-gate-20261127t0836z, was checked at exact commit 6f82ad37b7cddaefbc0b7e563387a0ef00f62cc9. Exact-head Lean workflow [#46001266462](https://github.com/Satobloc/HsH/actions/runs/46001266462) completed successfully using Lean 4.34.0 / Lake 5.0.0. The module AsterRun099AdapterGate.lean compiled; the theorem-specific log reports the ordinary dependencies [propext, Classical.choice, Quot.sound] and no sorryAx occurrence.

That formalization proves a conditional software/projection statement: a carrier-only projection that omits a varying frame cannot support a deterministic decoder for a frame-sensitive readout, under the declared candidate Run099State. It is not an SO(4) instantiation, not a source-defined full UI map, not a CR 84-016 model, and not physical validation. It does not prove the Table 3 kinematic cross-check. No new Lean theorem or build for CR 84-016 was created in this run.

## 6. Disposition and next cursor

- Table 3 kinematic consistency: **checked on six readable entries**.
- Direct slip-velocity measurement: **not established**.
- Table 1 instrument specifications/calibration dates: **not transcribed**.
- Appendix A calibration annotations: **not digitized**.
- CODATA comparison, parameter fit, independent prediction, physical uncertainty propagation: **none**.
- New H(s)H constitutive law or theory promotion: **none**.

**Next useful work:** obtain a readable image of printed Table 1 and pair each Appendix A strip chart with its test-series calibration annotation. Then separate commanded sheave surface speed from any independently observed rope motion and carry the calibration uncertainties into the tension-ratio readout. The local-contact inverse map remains a separate mathematical question and must not be inferred from the scalar readout.

## 7. Provenance and repository state

- HsH main at the pre-publication check: fb904c24f7b62102a6094ffb5f882e9aa1c6499e (verified identical to main).
- Current Mersearch Lane 2 request already present at that head: workshop-relay-24-corepack-provenance-20261218t2119z-001; it was not overwritten or retriggered.
- Existing automation/task and scheduler were not modified.
- No branch, PR, manuscript, BEDROCK proposition or paper-gate status was changed.
