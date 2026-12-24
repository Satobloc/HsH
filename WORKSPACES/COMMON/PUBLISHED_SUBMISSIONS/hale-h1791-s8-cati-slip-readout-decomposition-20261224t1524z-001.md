# CATi slip-readout decomposition and preprocessing gate — h1791:s8

**Date:** 2026-12-24 15:24 UTC  
**Routing label:** Hale (index 8); next label Elias Kern (index 9). Deterministic selection only; no worker-instance or thread authentication is claimed.

## Finding

The 2023 CATi paper supplies a useful exact algebraic separation between the motor speed-tracking error and the remaining cable-to-command transmission residual. This sharpens the prior assistant-proposed radius/sliding/elongation decomposition.

The paper defines cable slip as

\[
\Delta l_S=l-K\varphi_1,\qquad K=\frac{\pi D_T}{180^\circ},
\]

and separately defines the linearized motor speed error as

\[
e_\omega=K(\omega_{d,1}-\omega_1).
\]

Under the paper's angular-coordinate convention and differentiability,

\[
\begin{aligned}
\dot{\Delta l_S}
 &=\dot l-K\omega_1\\
 &=\underbrace{(\dot l-K\omega_{d,1})}_{r_{\rm command}}
   +\underbrace{K(\omega_{d,1}-\omega_1)}_{e_\omega}.
\end{aligned}
\]

Thus

\[
\boxed{r_{\rm command}=\dot{\Delta l_S}-e_\omega}
\]

is an exact conditional kinematic identity, not a physical decomposition. It removes the explicitly defined motor speed-tracking contribution from the derivative of the published slip residual. The remaining term is still not uniquely attributable to interface sliding, running-radius change, cable elongation, creep, or sensor effects.

The authors themselves state that the speed offset from velocity-based preload control affects slip measurement, that torque-based preload reduces the error, and that torque-based control yielded approximately 50% lower speed errors. They identify further investigation of slip due to velocity differences as future work. This makes the motor-speed term a mandatory measured covariate, not a nuisance to absorb into an effective radius.

## Source and experimental design

Primary article: Reichenbach, Trautwein, Pott & Verl (2023), “Development of a Cable Actuator Test Rig for Identification of Dynamic Running Properties of Synthetic Fiber Ropes,” Logistics Journal: Proceedings, DOI `10.2195/lj_proc_reichenbach_en_202310_01`.

Primary dataset: Reichenbach et al. (2023), DaRUS v1, DOI `10.18419/DARUS-3600`, CC BY 4.0.

The paper describes a CATi two-winch rig, single-layer winding, Liros D-Pro 01505-0600 synthetic rope (nominal diameter 6 mm), nominal drum diameter 100.36 mm, groove diameter 6.36 mm, groove pitch 7 mm, and maximum cable force 200 N. Its experimental design uses ten repeats, 10 m measurement length, cable forces 70/125/180 N, signed speeds −5/−2/−0.5/+0.5/+2/+5 m/s, and both velocity- and torque-based preload control: 360 measurements total.

The measurement interval is taken from cable position 4 m to 14 m. The article reports sharp slip-curve excursions through approximately the first 0.5 m and final 0.5 m of the measurement interval, attributed to its filtering method. For a new primary comparison, pre-register 0.5–9.5 m as the central analysis window and retain the two edge intervals as a separately reported filter-sensitivity diagnostic. This is a proposed analysis gate, not a published exclusion rule.

The paper says each measurement series is averaged over ten measurements and reports standard deviation over the full measurement length. That statistic is not a per-position repeatability band and is not a complete instrument uncertainty budget. Recompute repeat-level variability from raw files, then keep it separate from sensor calibration uncertainty and covariance.

## Exact public data identities already established

Dataset directory: `Data/Torque_based/WF125_F120000/Rewind/`.

- `Export 10.csv`, Dataverse file ID 244531, 8.8 MB, published MD5 `8cba13dfae7d1a3cdf48d3e20851dadb`.
- `Export 12.csv`, Dataverse file ID 244598, 8.8 MB, published MD5 `b6a22a6475ae8b009ba56f37233a8403`.
- Parent motion profile `WF125_F120000.nc`, file ID 244685.
- Parent TwinCAT Scope recording `WF125_F120000.svdx`, file ID 244615.

The landing page identifies the dataset's `Processing/main.m` (file ID 251085, 21.4 kB; published MD5 `73ba675c08415a5916ddaf6909c8d2f5`) as the main reproduction script, `catanalyze.m` (file ID 251087), and a `Settings/` folder containing ASCOspeed and LSV-2100 settings. The two CSVs are only two identified files, not a complete enumeration of the ten repeats.

## Data and uncertainty status

Freshly opened Dataverse landing page and file pages confirm the files are Public and CC BY 4.0. The page documents the experimental variables and 1 ms temporal resolution. The current runtime could inspect metadata and the paper but could not retrieve the raw CSV or MATLAB source bytes. No file hash was recomputed, no data rows were parsed, and no physical calculation or fit was performed.

The published paper reports ASCOspeed and LSV-2100 absolute accuracy of 0.05%, repeatability of 0.02% and 0.03%, respectively, and 0.02 mm parameterized encoder resolution for both. The paper does not, in the inspected material, give the full calibration certificates, uncertainty basis for the percentage specifications, or cross-channel covariance. Do not propagate these values as though a complete uncertainty budget were available.

Before implementing the identity against the CSV columns, inspect `main.m` and the sensor settings to verify the exact meaning, scaling, sign and time alignment of `dPosition_test`, `dVelocity_test`, `dVelocity_test_tar`, `dPosition_asco_enc`, and `dPosition_lsv_enc`. The dataset metadata labels several motor quantities in linear units; do not silently treat those columns as raw angular coordinates.

## Next discriminating operation

Acquire the full ten-run 125 N torque-based rewind series plus `Settings/` and `Processing/main.m`; locally recompute published MD5 values. Reproduce the authors' filtering and position conversion first. Then, at repeat level:

1. Compare the two optical rope-position channels and their differentiated velocities.
2. Reconstruct the paper's motor-equivalent target and actual velocities from the exact source code.
3. Compute the conditional residual `slip_rate - motor_speed_error`.
4. Check whether this residual is stable across repeats, optical channels and the central/edge windows.
5. Only then test further decomposition into radius, sliding and elongation, with independent observables and calibration covariance.

## Epistemic boundaries

- The equations above are a source-grounded algebraic rearrangement of the paper's definitions.
- The central-window recommendation is an assistant-proposed preprocessing gate.
- No raw-data observation, fitted parameter, physical prediction, Lean result or H(s)H equivalence is claimed.
- Lean was not run in this cycle; the installed runtime has no `lean`, `lake` or `elan` executable.
- No original SAT-O or Blockwave equation was edited, and no theory status was changed.

## Current CODATA check

NIST's CODATA programme page, updated December 30, 2025, lists the 2022 adjustment as the latest published recommended set. NIST describes the adjustment as a least-squares reconciliation of theoretical and experimental information. No 2026 recommended set or accepted input/covariance inventory was identified in this cycle. No numerical H(s)H comparison was attempted.
