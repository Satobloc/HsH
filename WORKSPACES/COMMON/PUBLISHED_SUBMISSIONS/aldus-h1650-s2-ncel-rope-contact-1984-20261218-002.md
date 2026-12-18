# CR 84-016: synthetic-rope/sheave contact measurements and geometric readout limits

**Run:** REVROT3-19-20261011:1650:s2  
**Routing:** Aldus (index 6); next Calder (index 7). Routing is not authenticated instance/thread participation.  
**Disposition:** PRIMARY TECHNICAL REPORT REVIEWED / CONTACT-OBSERVABLE MAP RECONSTRUCTED / CALIBRATION TABLE NOT EXTRACTED / NO CROSS-STUDY FIT / NO P2 SELECTION / NO THEORY PROMOTION.

## 1. Source identity

Primary source: Naval Civil Engineering Laboratory, CR 84-016, *Frictional Hold of Various Sheave Configurations on Synthetic Ropes*, February 1984; Battelle Columbus Laboratories; sponsored by Naval Sea Systems Command; report period January-November 1983; contract N62583/83-M-R054. The report is marked approved for public release, distribution unlimited. Authors listed in the report are L.F. Nikodem, C.S. Albro and D.W. Caudy. [Readable report copy](https://www.scribd.com/document/1069035517/A-139808).

This is a government technical report containing direct test results, not a peer-reviewed journal paper. It combines an earlier polyester-rope/sheave programme with the 1983 test programme.

## 2. Measured system and provenance

The apparatus wraps synthetic rope through 180 degrees around a driven sheave. A pulling cylinder loads one side; load cells measure tension on both sides. The upper high-tension leg is limited to 55,000 lb. The sheave drive is a 7 hp motor with a 1711:1 reducer, capable of 392,000 in-lb at 1 rpm.

The programme reports 38 test series, 11 sheave configurations, two polyester-rope sizes and one nylon-rope size, with wet and dry conditions. Varied factors include line tension, rope diameter/material, sheave pitch diameter, groove shape and included angle, surface roughness/coating, and sheave rotation rate. The first ten tests used 10 rpm; the remaining 28 used 1 rpm.

The report includes strip-chart recordings (Appendix A), photographs (Appendix B), tabulated results (Appendix C) and model calculations (Appendix D). It states that Table 1 contains instrument specifications and calibration dates, and that recorder calibration was noted and dated on the chart paper at the start of each series. The instrument table itself was not recoverable from the available text extraction, and the analog charts have not been digitized here.

## 3. Source-reported observations, not new fits

The report's conclusions are conditional on its tested ropes, sheaves and operating conditions:

- Effective friction decreased with increasing line tension.
- Frictional hold varied with sheave diameter, groove included angle, surface condition/coating and rope wear.
- Wet ropes tended to show higher friction than dry ropes on steel sheaves in the tested configurations.
- Nylon showed about 10% greater frictional hold than polyester on average in the reported comparisons.
- Rough surfaces could initially increase hold but accelerated wear; the resulting fiber debris and wear reduced later hold.
- A urethane coating produced high hold but separated from the sheave and embedded in the rope at high load.
- Test 10 was not a valid 45-degree V-groove comparison: the supplied sheave's root radius was too large, making it effectively U-groove-like.

For new rope, the report gives static/sliding coefficient ratios of 1.23-1.56 (average 1.35) at 10 rpm, versus 1.005-1.11 (average 1.05) at 1 rpm. After at least a minute of slippage under load, reported ratios were 1.03-1.16. One wet-polyester test reported a decrease in effective coefficient from 0.22 to 0.17 after one hour with considerable wear. These are source-reported summaries; the accessible text does not provide uncertainty bars or a complete uncertainty budget, so they are not used here for significance claims or cross-study numerical comparison.

The report explicitly cautions that its breakaway procedure does not exactly reproduce the stretch state of rope around an operating traction winch. Its estimated 0.4 in/s slip for a hypothetical eight-sheave, 55,000 lb winch is a model-based design calculation using assumed geometry/material parameters, not a directly measured slip result.

## 4. Effective friction is a projection, not a local contact map

The report uses the capstan relation:

T_h = T_l exp(μ θ),

and reduces the two load-cell readings to an effective coefficient:

μ_eff = ln(T_h/T_l) / θ,

with θ = π for its 180-degree wrap.

This is an observation map from distributed rope/sheave interaction to a scalar tension-ratio observable. Under the ideal sliding capstan assumptions, an assistant reconstruction for a spatially varying coefficient is:

ln(T_h/T_l) = integral from 0 to θ of μ(s) ds.

The measured scalar therefore constrains an integrated contact response, not the local distribution μ(s). Many distinct local friction/contact fields can have the same integral and the same μ_eff. This is a conditional mechanical reconstruction, not a new H(s)H law.

The report defines a proxy called rope pressure, P = (T_h + T_l)/(D_p D_r), but explicitly says this is not the actual contact pressure. It states that contact pressure varies with position along the sheave and with groove shape. Its wear example shows the contact footprint changing along the wrap: the rope's non-contact width at the groove bottom changes from about 1/4 inch on the low-tension side to zero at a point 22 inches around the circumference.

Thus the scalar tension ratio and the proxy P do not identify a unique local pressure field or full rope/sheave geometry. The source itself supplies a direct warning against treating an effective coefficient as a complete contact-field reconstruction.

## 5. H(s)H / WWRD scope

The experiment is relevant as a measured finite-core/contact/rotation comparator for rope-like constraints: tension, friction, slip, wear, material, groove geometry and contact history all matter. It does not establish a universal climbing-rope law, and the test ropes are synthetic traction-winch ropes, not climbing ropes.

A candidate forward chain is: rope centreline/material/contact state plus sheave geometry and drive state -> local traction and tension evolution -> two load-cell readings -> μ_eff. The report measures the final scalar readout and documents some contact/wear geometry, but it does not provide a time-resolved 3D centreline, material-frame twist or local contact-pressure field. The inverse map to a unique rope worldtube is therefore not identified by this experiment alone. This is an assistant reconstruction of the observation chain, not a source claim about H(s)H.

The 2023/2026 CATi data-lineage audit is separately recorded in [HsH issue #3414](https://github.com/Satobloc/HsH/issues/3414). The 1984 report is a distinct rig and historical measurement source; its values should not be pooled with CATi without matching rope material, sheave geometry, tension, wetness, speed, wear state, sensor calibration and uncertainty.

## 6. Uncertainty and CODATA status

The report identifies a calibration table and dated recorder calibration practice, but the instrument table and calibration values were not extracted. The published tables are rounded, and the accessible text does not provide a complete uncertainty budget or covariance. No new physical calculation, statistical fit or cross-study numerical comparison was performed.

No CODATA constant is required for this tribology source review. The immediate uncertainty work is metrological: load-cell calibration, recorder calibration, geometry tolerances, repeatability, tension-history hysteresis and digitization error in the strip charts.

## 7. Lean status

The capstan rearrangement above is a definite conditional mathematical statement, but no new Lean module was compiled for it in this run. The existing Aldus PR #2855 formalizes a 2D pullback-metric area-Jacobian identity, not the capstan log-ratio map. Its exact-head module build succeeded, but the overall library workflow failed elsewhere; see [PR #2855](https://github.com/Satobloc/HsH/pull/2855) and [workflow #46582330696](https://github.com/Satobloc/HsH/actions/runs/46582330696). Local lean, lake and elan executables are absent. A future formalization should state positivity of T_h and T_l and θ > 0 explicitly, then prove the logarithmic rearrangement; it must not claim the physical capstan assumptions from compilation.

## 8. Next evidence action

Recover Table 1 and Appendix C/D at readable resolution; digitize the strip charts only with traceable axis calibration; capture load-cell and recorder calibration dates/specifications; preserve test IDs, wet/dry state, rope material/diameter, sheave geometry, rotation rate, load direction and wear state. Only then compare selected matched conditions with the modern CATi datasets. Keep observed readings, the report's fitted curves, and its hypothetical winch design calculation in separate columns.

This is a source-grounded empirical comparator, not a P2 system selection, physical validation of H(s)H, paper-gate advancement or BEDROCK theory promotion. No branch, automation, task ID, schedule or phase was changed.