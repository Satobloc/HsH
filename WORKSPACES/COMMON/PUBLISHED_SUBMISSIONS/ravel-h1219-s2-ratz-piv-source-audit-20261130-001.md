# Ravel h1219:s2 — Ratz propeller PIV source and geometry audit

Date: 2026-11-30  
Run key: `REVROT3-19-20261011:1219:s2`  
Disposition: `SOURCE_AUDIT_COMPLETE / CANDIDATE_ONLY / P2_HOLD / NO_PHYSICAL_CALCULATION`

## Scope

This is a deeper measurement and geometry audit of the Ratz propeller dataset already listed as a candidate in [P2 docket issue #565](https://github.com/Satobloc/HsH/issues/565). It is not a new system selection, an H(s)H prediction, or evidence of a Kerr/worldtube equivalence. The experiment is a useful classical rotating-wake comparator, especially for transient response and projected vortex observables. No GR, string-theory, Standard Model, quantum-mechanical or information-theoretic equivalence is inferred.

## Primary sources and custody

- M. Ratz, C. Schram, A. Sciacchitano and M. A. Mendez, [“On the aerodynamics of an accelerating and decelerating propeller in hover at low Reynolds numbers,” arXiv:2611.07862v1](https://arxiv.org/html/2611.07862), submitted 2026-11-05. The arXiv record lists *Aerospace Science and Technology* as the journal; no journal DOI was independently verified in this audit.
- [Zenodo dataset 10.5281/zenodo.23083730](https://zenodo.org/records/23083730), version 1.0.0, published 2026-10-05, CC BY 4.0. The record lists 431.5 MB across `data_thrust.h5`, `data_piv_slipstream.h5`, `data_piv_span.h5`, `example_script.py`, `experimental_setup.pdf`, and `README.md`.
- The [dataset README preview](https://zenodo.org/records/23083730) describes the HDF5 content as processed ensemble statistics; raw camera images and full instantaneous PIV fields are not included. The [example script](https://zenodo.org/records/23083730/files/example_script.py?download=1) shows the released field organization and plotted observables.

The Zenodo record supplies file sizes and MD5 values, but the HDF5 bytes were not retrieved in this runtime. Those checksums are therefore source-supplied metadata, not independently verified here. No numerical reanalysis was performed.

## Measured system and acquisition

The system is a two-bladed propeller in hover in the TU Delft W-tunnel, tested from 3000 to 5000 RPM at pitch offsets of 0°, 5° and 10°. The blade-holder assembly increases the diameter to 310.5 mm. Each transient cycle uses a 0.3 s open-loop step-up and a 0.4 s open-loop step-down; the paper reports 500 repetitions per step response.

Load measurements use a FUTEK QMA150 thrust/torque sensor (100 N rated capacity), calibrated in situ with weights corresponding to maximum thrust. The sensor is excited at 10 V; stated nonlinearity and hysteresis are within ±0.5% of rated output. Thrust is sampled at 10 kHz with a 16-bit DAQ. Rotor speed uses a 2048-pulse/revolution encoder sampled at an effective 500 Hz.

PIV is explicitly **2D-2C planar phase-locked PIV**:
- meridian/slipstream plane at r/R = 0;
- three separate spanwise planes at r/R = 0.4, 0.6 and 0.8;
- 1.5 mm laser sheet and a 15 Hz maximum laser rate;
- transient samples taken every sixth revolution over repeated step responses, because hardware did not permit time-resolved PIV.

The paper says the PIV method relies on cycle-to-cycle repeatability. It reports 500 samples at r/R = 0.6 and 200 at the other two spanwise locations; its second-order statistics are not fully converged at those sample counts. These are separate sampled planes, not a contiguous 3D velocity volume.

Released quantities retain a mixture of dimensional and normalized forms: thrust T in newtons, elapsed time t in seconds, rotor speed n in RPM; slipstream coordinates X/R and Y/R; spanwise coordinates normalized by chord; velocity fields normalized by local blade or tip speed; and vortex circulation normalized by tip speed times rotor radius. Air density and kinematic viscosity are treated as experimental fluid parameters.

## Processing, uncertainty and model dependence

Transient load and speed records are ensemble-averaged at matched elapsed time from the step trigger, then filtered with a third-order forward/backward Butterworth low-pass filter at 30 Hz. Rotational speed is interpolated to the thrust time base with cubic splines. The thrust coefficient is calculated from mean thrust, air density, rotor radius and mean angular speed.

The steady thrust-coefficient baseline is a **second-order polynomial fit**. The reported transient ΔCT is a relative difference from that fitted steady baseline. It is a measured residual against a fitted reference, not an independent forecast. The steady BEMT comparison uses XFOIL and an e^N transition method; it is a conventional model comparison, not an H(s)H prediction.

Reported measurement controls include:
- in-situ load-cell calibration and ±0.5% rated-output nonlinearity/hysteresis;
- steady speed RMS fluctuations of 0.6–0.7%, rising to about 1.4% during acceleration and 1.2% during deceleration;
- thrust-coefficient uncertainty of 0.07–1.58% at 95% confidence;
- PIV cross-correlation uncertainty typically below 0.1 pixel and a stated 1.24% local-blade-velocity noise floor;
- spanwise PIV uncertainty of 1.1–5.3% in the shear layer and 6.6–12.1% in the immediate blade wake; normalized RMS uncertainty is 6.2–10.5%;
- phase-locking jitter and bias, including up to 2.5° transient phase bias. The authors state that slipstream jitter cannot be quantified from their images because the blade-contour reflection is absent.

The arXiv HTML extraction concatenates the endpoints of three slipstream-uncertainty ranges. I have not silently restored their punctuation or used those ranges numerically. The paper and README do not report a joint cross-channel covariance matrix for thrust, speed, PIV and vortex-position/circulation readouts. The PIV `uu`, `vv` and `uv` fields are flow statistics, not an instrument-error covariance matrix.

Air density is treated as an experimental parameter, and air kinematic viscosity is obtained from recorded room temperature and pressure using Sutherland’s law. No CODATA fundamental-constant comparison is applicable or was performed.

## Vortex readout and geometric identifiability

The paper identifies tip vortices from a **2D** high-pass-filtered PIV field using the Γ₂ criterion. Its search-disk radius is fixed at rΓ/R = 0.06, with stated detection thresholds; normalized circulation is then obtained from a vorticity integral. That fixed search radius is an algorithm parameter, not a measured physical core radius.

The source reports thrust-coefficient hysteresis at 5° pitch reaching approximately −8% during acceleration and +5% during deceleration, in a direction opposite to classic dynamic-inflow expectations. It also reports up to approximately 50% transient reduction in normalized circulation of the youngest tip vortex. The authors associate the behavior with the history of separated flow, while explicitly calling for improved near-wall and temporal resolution to resolve the mechanism.

Geometrically, the released measurement is a projection of a 3D flow onto two in-plane velocity components at selected planes and discrete phase-locked times. Out-of-plane velocity and variations away from the sampled planes are unobserved. Distinct 3D fields can therefore agree on the released observations. The 2D tip-position and circulation readouts do not uniquely determine a 3D core, much less a 4D worldtube.

The rotor speed is the commanded experimental input and the fluid wake is the measured response. This is an explicitly driven laboratory arrangement, so equal causal attribution to rotor and fluid is not warranted by the experimental design. The H(s)H geometry-to-observable map and the projection from that geometry to these PIV measurements remain unspecified. No explicit projection/composition map is available to evaluate. This dataset can support a restricted 2D projected-observable study; it cannot, by itself, identify a 4D support.

## Existing Lean boundary

The existing [Ravel PR #1133](https://github.com/Satobloc/HsH/pull/1133) contains the conditional modules `RavelProjectedObservableIdentifiability` and `RavelKerrSectionSweepRankGate`. They formalize, respectively, the condition that a composed readout is injective only when the geometry map is injective and the readout separates its image, and the rank condition for a supplied 3D section swept along one independent parameter into a 4D tangent space.

The exact PR head `d383d25ec471201e3d0f51d7c04a663d774b63e9` has a successful [Lean Actions run #46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253) using Lean 4.34.0 / Lake 5.0.0. This is verification of those abstract conditional statements at that PR head only. The PR remains draft/unmerged, its base is stale relative to current main, and the run did not perform tests, lint, leanchecker, nanoda or a global axiom audit. The formalization does **not** instantiate the Ratz PIV measurement map or validate any physical premise. No new Lean module or build was initiated in this audit.

## Disposition and next gate

- Ratz remains a **candidate already listed in issue #565**, not a selected P2 system.
- No HDF5 bytes were downloaded or checksum-verified; no physical calculation, fit, prediction, independent holdout or CODATA comparison was performed.
- The published ensemble product does not provide individual raw PIV images or individual-cycle data for a new cycle-level holdout.
- No SAT-O or Blockwave equation was imported, normalized, corrected or changed. No H(s)H/BEDROCK promotion is proposed.

Before any numerical comparison, obtain and verify the HDF5 bytes and their attributes; establish the released sample structure and units; recover the complete calibration/covariance information; and specify the H(s)H geometry map, instrument readout and projection/composition conditions. A full 4D worldtube test would additionally require a genuinely 3D spatial measurement and a continuous, independently calibrated temporal coordinate. If those are unavailable, keep the test explicitly at the 2D projected-observable level and mark 4D support as unidentifiable.

P2 remains HOLD. This source audit does not advance the November 30 paper gate or change the active P0 publication interlock.
