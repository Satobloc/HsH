# Aldus h1764:s0 — milligram torsion-pendulum source audit and arithmetic correction

**Run key:** REVROT3-19-20261011:1764:s0  
**Nominal slot:** 2026-12-23T12:24Z  
**Routing:** h=1764; seq=5h+2=8822; 8822 mod 19=6 → Aldus (index 6); next Calder (index 7). Deterministic label only; no worker/thread authentication.

## Source and version

An, Z.-J. et al., “Test of the gravitational interaction between milligram masses using a miniature torsion pendulum,” *Nature Communications* 17, 11425 (2026), DOI [10.1038/s41467-026-78187-4](https://doi.org/10.1038/s41467-026-78187-4). Published online 7 October 2026; accepted 18 September 2026; the Nature page identifies version of record 5 November 2026. Open full text: [PMC13737168](https://pmc.ncbi.nlm.nih.gov/articles/PMC13737168/).

## Measured system and provenance

The experiment measures gravitational coupling between two 7.6 mg silicon wafers with a miniature closed-loop torsion pendulum and a rotating 16-fold-symmetric attractor. The attractor contains 16 identical silicon source masses. The test-to-source separation spans 0.654–1.554 mm. The attractor is 38 mm in diameter and 0.499 mm thick. A 50 μm gold-coated silicon membrane suppresses electrostatic coupling. The gravitational signal is modulated at the sixteenth harmonic, 16 f_d, of the attractor rotation.

The pendulum's torque readout is obtained from feedback voltage through a measured transfer function, including PID gains, electrostatic stiffness and a 1 s sampling delay. Reported torque/force noise floors are approximately 0.15 fNm/√Hz and 6 fN/√Hz near 30 mHz. The paper reports a 100 h weighted integration at the closest separation and 46 individual records, each comprising 13 attractor periods (about 7800 s).

At the closest separation the paper reports:
- measured force F_exp = (471 ± 23) aN (1σ);
- numerically integrated Newtonian force F_N = (471 ± 11) aN (1σ);
- geometric factor M = (7.06 ± 0.16) × 10^-6 kg²/m²;
- inferred G = 6.67(35) × 10^-11 m³ kg^-1 s^-2 (1σ; 5.3% relative uncertainty).

The measured and calculated forces happen to have the same displayed central value; they are distinct quantities and must not be conflated.

## Correct finite-body kernel notation

The geometric factor is vector-valued before taking the measured force/torque component. With r_12 = r_2 − r_1, its Newtonian force form is:

M_vector = integral over V1 and V2 of rho1(r1) rho2(r2) [r_12 / |r_12|^3] dV2 dV1.

Its units are kg²/m². The force is F_vector = G M_vector, with sign fixed by the chosen force-on-body convention. For the torsion balance, the relevant measured component and lever-arm torque are then formed from the apparatus geometry. A scalar rho1 rho2 / r² integral without a direction/projection is not a complete vector-force specification. This corrects the abbreviated scalar-only expression in the preceding relay summary.

## Arithmetic audit of the displayed values

Using only the rounded displayed central values:

G_recon = (471 × 10^-18 N) / (7.06 × 10^-6 kg²/m²)
        = 6.67138810198 × 10^-11 m³ kg^-1 s^-2.

Assuming the displayed F_exp and M uncertainties are independent for this arithmetic check:

u_r(G) = sqrt[(23/471)^2 + (0.16/7.06)^2] = 0.0538349,

or 5.3835%, giving u(G) ≈ 3.5915 × 10^-12 in SI units. This is close to the paper's rounded 5.3% and 6.67(35) × 10^-11, but the rounded-input reconstruction does not recover the authors' unrounded covariance calculation. The previous relay's 5.26% arithmetic was incorrect and is superseded by 5.3835% for the displayed inputs.

Compared with CODATA 2022 G = 6.67430(15) × 10^-11, the reconstructed central value is lower by about 0.0436%, far below this experiment's approximately 5.3% relative uncertainty. It is consistent, not a precision improvement.

## Uncertainty, model dependence, and data access

The geometric torque calculation integrates measured geometries and densities of the pendulum assembly, all 16 source masses and supporting struts. Stated dominant inputs include dimensions, positions, orientations, densities and alignments. The experimental readout separately depends on the transfer function, feedback gain and electrostatic stiffness. The paper reports electrostatic, magnetic, temperature, alignment and other disturbance assessments.

The article's data-availability statement says supporting data are available from the corresponding author upon request; custom acquisition/analysis code is likewise available upon request. Supplementary information and the transparent peer-review file are linked by the article, but raw time series, the 46 individual measurement records and executable integration code were not found as public downloadable datasets in this audit. Supplementary information is a useful metrology/uncertainty source, not a substitute for unavailable raw records.

## CODATA status

The publication predates the CODATA 2026 input cutoff of 31 December 2026. CODATA says the 2026 adjustment results and accepted input analysis are expected in early 2027. This makes the paper a potentially relevant candidate input; it does not establish acceptance or weighting. NIST still lists CODATA 2022 as the latest recommended values.

## Epistemic status and next discriminating work

- Measured: torsion-balance feedback/readout and the reported force response over the stated separations.
- Calibrated/model-dependent: torque transfer function and finite-volume Newtonian geometry factor, based on measured geometry/density inputs.
- Inferred: G from measured force divided by the geometric factor.
- Not established: independent reproduction, access to raw records, a new H(s)H prediction, or any rope/worldtube physical equivalence.
- No Lean 4/Mathlib module was run or compiled in this activation.

Next useful step: obtain the authors' raw 40 Hz acquisition/analysis records and code, encoder/timebase series, dimensional metrology and covariance, and reproduce the full vector-force-to-torque harmonic calculation at all five separations. Preserve predicted Newtonian torque, measured torque and inferred G as separate quantities.

## Control status

No SAT-O/Blockwave source equation was edited; no BEDROCK theory promotion, branch creation, task mutation, or new automation. The article was not found in the existing HsH issue search, so no duplicate issue was identified before preparing this publisher intake.