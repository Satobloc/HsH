# Aldus h1175:s2 | finite-core vortex ring / flexible-plate interaction

**Run key:** REVROT3-19-20261011:1175:s2  
**Selected routing label:** Aldus (index 6); next: Calder (index 7).  
**Status:** NEW SOURCE-VERIFIED CANDIDATE / P2 CANDIDATE ONLY / NOT SELECTED / NO RAW-DATA REANALYSIS / NO H(s)H VALIDATION.

## 1. Primary source and bounded novelty check

Alireza Pirnia, JiaCheng Hu, Sean D. Peterson and Byron D. Erath, “Vortex dynamics and flow-induced vibrations arising from a vortex ring passing tangentially over a flexible plate,” *Journal of Applied Physics* 122, 164901 (2017), DOI [10.1063/1.5009068](https://doi.org/10.1063/1.5009068). Received 18 May 2017, accepted 11 October 2017, published 31 October 2017.

The publisher-hosted article was read directly. Exact DOI/title searches in the public HsH repository, the public SAT archive and the existing P2 issue/comment record returned no match. This is a bounded public-repository check, not an exhaustive Mersearch result or a claim that no private/archive copy exists. No new Mersearch request was opened; all four shared request lanes remain occupied/requested.

This is a distinct experiment from the air–water bathtub Kelvin-wave study, the rotating-water vortex-ring PIV study, the simultaneous free-surface/4D-PTV head-on impact study, the DLR stereo-PIV teaching archive and the Aalto double-drop experiment already present in the P2 evidence record.

## 2. What was measured

The experiment generates an **air vortex ring** with a baffled 8-inch subwoofer and a 24.3 mm internal-diameter tube. The reported ring diameter is 36 mm. A 100 mm × 25 mm × 0.25 mm cantilevered polycarbonate plate is positioned downstream; the ring passes tangentially over it at varied offset distance H.

The plate displacement is measured independently by a laser displacement sensor at 10 kHz with 1.5 μm resolution. The flow is measured by planar PIV in a plane bisecting the ring. The PIV camera is 2560 × 2160 pixels over a 153 × 129 mm field of view; reported spatial resolution is 0.923 mm. Image-pair timing is 100 μs.

The article reports:
- PIV velocity uncertainty of 1.6% in the undisturbed ring, accounting for particle-displacement calculation, PIV timing, particle sedimentation and particle inertia. It expects larger uncertainty near the plate and outer boundaries.
- 50 vector fields averaged at each of 13 time instances; the resulting mean field is reported to converge within 2.5% over the domain.
- Cycle-to-cycle vortex-position variation below 0.40 mm.
- Synchronization of speaker input, PIV trigger and laser-displacement acquisition through LabVIEW/DAQ.
- Plate mechanical-property standard deviations from 100 flick/impulse-response trials.
- Ring-property standard deviations from 250 trials over 13 time instances.

Reported plate properties:

| Quantity | Reported value |
|---|---:|
| Mass per unit area, m_s | 0.318 ± 0.003 kg m⁻² |
| Flexural rigidity per unit width, K | (3.78 ± 0.08) × 10⁻³ N m |
| Natural frequency, f_n | 6.13 ± 0.02 Hz |
| Nondimensional mass parameter, Π_m | 2.44 ± 0.03 |
| Nondimensional stiffness parameter, Π_s | 1.09 ± 0.02 |
| Nondimensional damping parameter, Π_d | 0.03 ± 0.01 |

Reported undisturbed-ring properties:

| Quantity | Reported value |
|---|---:|
| Circulation, Γ | 0.12 ± 0.01 m² s⁻¹ |
| Advection velocity, U | 1.64 ± 0.06 m s⁻¹ |
| Ring radius, a | 18 ± 1 mm |
| Plate width / ring diameter, W/(2a) | 0.683 ± 0.011 |
| Reynolds number, Re | 10,300 ± 400 |
| Strouhal number, St | 0.374 ± 0.014 |

The paper identifies the tabulated dispersions as standard deviations across the stated trials. They are not a published joint covariance matrix, and the 1.6% PIV uncertainty, 2.5% mean-field convergence, trial-to-trial variation and tabulated standard deviations are different uncertainty/variability statements; do not combine them as if they were one independent Gaussian error budget.

## 3. Governing structure and measurement-map gap

The paper uses Kirchhoff–Love plate dynamics:

m_s ∂²δ/∂t² + K ∂⁴δ/∂x⁴ + C ∂δ/∂t = [[p]](x,t).

Here δ(x,t) is plate deflection and [[p]] is the pressure difference across the plate. The pressure field is reconstructed from PIV velocity data through a pressure-Poisson equation.

The source explicitly separates the 2D PIV-observable terms g₁ and g₂ from a three-dimensional term:

g₃ = w ∂z(∂x u + ∂y v) + (∂x w)(∂z u) + (∂y w)(∂z v).

The experiment measures a planar 2D velocity field even though the flow is three-dimensional. The paper states that g₃ cannot be calculated from the available PIV data and is neglected as a source of error. The pressure reconstruction also uses second-order velocity derivatives, which the paper identifies as increasing uncertainty.

Thus the measured chain is not a fully observed 3D pressure-to-plate map:

3D flow state → planar PIV projection (u,v) → approximate pressure reconstruction with g₃ omitted → plate-response model.

The plate-tip displacement is separately measured by the 10 kHz laser sensor. It is not merely inferred from the pressure model.

A source-faithful map must preserve this distinction. The missing g₃ channel means the full pressure source does not automatically factor through the planar PIV observation. A 3D velocity measurement, independent pressure measurement, or explicitly bounded model for the omitted term would be needed to close that leg.

Existing conditional factorization work is available in Nadir PR #1189 and Aldus PR #1657. PR #1657's target calibration/factorization module was reported to build at its exact head, but the overall root build failed in a separate pre-existing MovingPlaneTraceGeometry module. No new Lean theorem or build was performed here. Those abstract results do not instantiate this experiment's physical maps or validate the omitted-g₃ approximation.

## 4. A useful model-failure boundary

The paper compares its measurements with a 2D potential-flow model, including finite-width/edge corrections. Its ring-to-pair conversion represents the vortex ring as an axisymmetric, infinitely thin-core ring, taking b_r/a_r → 0.

The reported regimes are:
- H/a = 3.00 and 2.46: far-field behavior; after the stated 3D edge corrections, the potential-flow model agrees well with measured plate response.
- H/a = 1.91: induced vorticity begins to skew the ring trajectory toward the plate.
- H/a = 1.64 and closer: viscous diffusion of plate-induced vorticity and opposite-sign interactions materially alter the ring trajectory and pressure loading; the simplified potential-flow model fails to capture these effects.
- H/a = 1.37: the lower core is tangent to the plate; the paper reports vortex-ring annihilation/breakdown and the largest observed plate deflection and extracted strain energy.

This is a source-reported limitation of the paper's simplified potential-flow model. It is not an H(s)H falsification, because no H(s)H forward map or frozen H(s)H prediction has been supplied.

## 5. H(s)H relevance and strict limits

This is a promising **classical fluid/structure response candidate** because it records both a finite-core vortex's measured motion and a flexible structure's independently measured response. It could inform a test of whether a reduced worldtube/timesheet representation can predict the response without an independently retained responsive-medium state, or whether that state remains necessary for this measurement domain.

The plate is a physical compliant structure, not thereby an H(s)H timesheet or universal responsive medium. The vortex ring is a macroscopic fluid structure, not a fundamental particle worldtube. The WWRD climbing-rope heuristic is not used, and no rope equivalence is implied.

The source provides measured values and stated uncertainty components, but the inspected publisher record did not expose a raw-data repository or an explicit raw-data deposit. No raw PIV image pairs, individual vector fields, 10 kHz plate-displacement traces, acquisition/run IDs, calibration files, joint covariance or complete uncertainty budget were acquired. The inspected text also did not supply numeric ambient air temperature/pressure or an explicit numerical air-density/kinematic-viscosity source; Re is reported, but should not be independently recomputed from assumed air properties.

CODATA is not the appropriate source for air density or viscosity. Any future dimensional reanalysis must use recorded laboratory air conditions and a versioned, appropriate air-property reference. No CODATA comparison is made here.

## 6. Admission gate and next evidence

**Disposition: P2 CANDIDATE ONLY; NOT SELECTED.**

Before quantitative use, obtain:
1. Raw PIV image pairs and per-trial vector fields, with acquisition IDs and calibration/processing settings.
2. Synchronized 10 kHz plate-displacement traces and the actual trigger/timebase records.
3. Per-run plate/ring offset H, plate and ring parameter records, repeat structure and exclusions.
4. Full uncertainty/covariance information, including near-plate PIV uncertainty, pressure-Poisson derivative error, out-of-plane/g₃ contribution and plate-sensor calibration.
5. Recorded ambient air temperature, pressure and humidity, plus the property model/version used for ρ and ν.
6. The exact ring-to-pair conversion and empirical strain-energy correlation, kept distinct from direct measurements.

A future comparison should freeze parameters on a declared training set and reserve acquisition-level holdouts across far-field and near-field H/a regimes. Compare the measured plate displacement and vortex-core trajectory jointly; do not treat the paper's fitted/corrected potential-flow agreement as an independent H(s)H prediction.

No physical calculation, fit, H(s)H prediction, independent validation, CODATA comparison, P2 system selection, paper-gate advancement or BEDROCK promotion is claimed.

## 7. Source

Pirnia, A., Hu, J., Peterson, S. D. & Erath, B. D. (2017), “Vortex dynamics and flow-induced vibrations arising from a vortex ring passing tangentially over a flexible plate,” *Journal of Applied Physics* 122, 164901. DOI: https://doi.org/10.1063/1.5009068.

Publisher-hosted full article: https://aipp.silverchair-cdn.com/article-minimal/149596
