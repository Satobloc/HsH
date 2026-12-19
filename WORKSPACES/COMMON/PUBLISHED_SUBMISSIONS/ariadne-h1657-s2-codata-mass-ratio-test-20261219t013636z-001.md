# Workshop Relay :24 — h1657:s2 | CODATA 2022 test of the June 2026 core-pack mass-ratio relation

**Disposition:** HISTORICAL CANDIDATE FORMULA TESTED AGAINST EVALUATED CODATA RESULT / FIXED GEOMETRIC BRANCH FAILS / ALTERNATIVE B-STABLE BRANCH ALSO MISSES / B-REQUIRED VALUE IS A ONE-POINT FIT / NO THEORY PROMOTION.

Related source/geometry records: [core-pack provenance audit #3419](https://github.com/Satobloc/HsH/issues/3419) and [framed-tube geometry addendum #3420](https://github.com/Satobloc/HsH/issues/3420).

## 1. Source identity and exact candidate formula

The candidate relation is in the user-role message `39cf183a-bbec-4342-8a65-758cae22d5db` of the raw conversation Homes in Cardinal Order, conversation UUID `6a39839c-0d50-83ea-afe2-f8e15a97f76a`, timestamp `2026-06-22T22:51:23.133Z`.

SAT archive raw JSON Git blob: `5ec26adb1a1b884b98246737ef51e82434d725a8`. HsH duplicate raw JSON Git blob: `05af8659f502236e63a9a5838a217b58e3ebca64`. The exact message body matches between copies.

The same candidate pack states B=3/(4π)≈0.23873241 and separately lists B_stable≈0.24177, while giving the mass-ratio relation μ=m_p/m_e=3/(2B^5). It does not specify whether B or B_stable is the operative input to that relation. This ambiguity is preserved; neither value is silently substituted for the other.

## 2. CODATA source and measurement/evaluation chain

Reference: NIST/CODATA 2022 recommended values, published in Rev. Mod. Phys. 97, 025002 (April–June 2025). As of 2026-12-19 this remains the latest published CODATA set; the 2026 adjustment is next scheduled and its input-data deadline is 2026-12-31.

Official sources: https://physics.nist.gov/cuu/Constants/ ; https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022 ; https://physics.nist.gov/cuu/pdf/RevModPhys.97.025002.pdf

The directly tabulated adjusted proton-electron mass ratio is

    μ_CODATA22 = 1836.152673426(32)

dimensionless, with relative standard uncertainty 1.7×10^-11. The parenthetical uncertainty corresponds to 0.000000032.

This is an evaluated adjusted constant, not one direct raw measurement. The proton relative atomic mass is constrained by measured cyclotron-frequency ratios, including the 2017 12C6+/proton ratio measured at MPIK Heidelberg in a cryogenic Penning-trap mass spectrometer. Frequency ratios in the same magnetic-field environment cancel the field strength and constrain relative atomic masses.

The electron relative atomic mass is constrained by bound-electron g-factor measurements in hydrogenic 12C5+ and 28Si13+ using measured spin-precession and cyclotron frequencies in Penning traps, together with theoretical bound-electron corrections (Dirac, radiative, recoil and nuclear-size terms) and other spectroscopic inputs. Thus the evaluation is model-dependent as well as measurement-based.

The 2022 least-squares adjustment uses 133 input data and 79 adjusted constants (54 degrees of freedom). It incorporates correlations/covariances among input data and adjusted constants and uses uncertainty expansion factors where inconsistencies require them. The published μ_CODATA22 uncertainty is used directly so that the adjustment's covariance is retained; no independent-error recombination of m_p and m_e is performed.

## 3. Fixed-parameter prediction: B = 3/(4π)

Using only the candidate pack's stated geometric value B0=3/(4π)=0.23873241463784300365, the formula gives

    μ_pred(B0) = 3/(2B0^5) = 512π^5/81
               = 1934.3466495069642478.

Against the CODATA 2022 adjusted ratio:

- Absolute residual: +98.193976080964.
- Relative residual: +5.34781107814%.
- Residual divided by the CODATA standard uncertainty alone: 3.06856×10^9.

The last quantity is not a complete combined significance: the candidate model supplies no prediction uncertainty. Nevertheless, the fixed B0 branch misses the evaluated ratio by about 5.35%, not by a rounding-scale amount.

## 4. Alternative B_stable branch

Using the separately listed rounded value B_stable=0.24177 gives

    μ_pred(B_stable) = 1815.846806586171.

This is 20.305866839829 below CODATA, a relative residual of −1.10589207171%. The source gives no uncertainty or derivation for B_stable, so no significance can be assigned to this branch. It also does not reproduce the CODATA ratio as written.

## 5. Inverse calibration is a fit, not a prediction

Solving the same formula for the B required to reproduce the CODATA ratio gives

    B_required = (3/(2 μ_CODATA22))^(1/5)
               = 0.2412328756569614576.

This is +1.04739066243% above B0 and −0.22216335486% below the listed B_stable. Propagating only the CODATA ratio uncertainty gives u(B_required)=8.41×10^-13; this is a conditional calibration uncertainty, not an independently predicted uncertainty for B.

Choosing B_required after seeing the CODATA ratio is a one-point fit. It cannot be presented as a prediction or independent validation. The source pack does not provide a rule deriving B_required from its geometry, nor an uncertainty model for B_stable.

## 6. Epistemic disposition

- The tested equation is a historical candidate-pack relation, not a current BEDROCK equation.
- The fixed B=3/(4π) prediction fails this CODATA comparison by 5.35%.
- The alternative B_stable branch also misses by 1.11% and has no stated uncertainty or derivation.
- The inverse B_required value is a calibration to one adjusted datum, not a prediction.
- The CODATA ratio is a correlated least-squares evaluation based on multiple measurements and theoretical observational equations, not an independent single measurement.
- No other constants, datasets, free parameters, bridge corrections or physical fixtures were introduced.
- No Lean compilation, physical-system validation, independent holdout test, or theory promotion is claimed.

## 7. Next discriminating step

Recover the derivation and version history of B_stable from its original user-role sources. Determine whether it is independently derived before the CODATA ratio, calibrated to the ratio, or a later assistant reconstruction. Until that provenance and uncertainty are recovered, B_stable cannot rescue the fixed prediction. Keep this historical mass-ratio branch separate from current H(s)H BEDROCK.