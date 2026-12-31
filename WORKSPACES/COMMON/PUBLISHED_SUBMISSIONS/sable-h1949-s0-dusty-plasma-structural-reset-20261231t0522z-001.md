# Sable h1949:s0 — particle-resolved dusty-plasma structural-reset benchmark

**Source:** Adrian Scurtu, “Structural reset and non-equilibrium steady states in a dusty plasma under impulsive forcing,” *New Journal of Physics* 28, 104301 (published 2026-10-09), DOI [10.1088/1367-2630/aeaa79](https://doi.org/10.1088/1367-2630/aeaa79). Open-access primary article: https://iopscience.iop.org/article/10.1088/1367-2630/aeaa79/meta.

## Experimental system and provenance

The experiment uses a capacitively coupled RF discharge in CO₂ at 250 mTorr, with 14.45 μm polystyrene microspheres (reported mass approximately 1.66 × 10⁻¹² kg). The RF drive is 13.56 MHz at 2 W, with a 30 mm electrode gap. A thin 680 nm laser sheet and a 250 fps camera record a quasi-two-dimensional section of the cloud over an approximately 17 × 9 mm field of view; spatial calibration is 0.0389 mm/pixel. The sampled depth is below approximately 1 mm and can include one, occasionally two, particle layers.

The main sequence has 4,302 filtered tracks and 81,186 linked positions before the event, and 3,454 tracks and 62,504 linked positions in the late post-event window. No trajectories are linked across the blowout interval. Four further independent recordings span 250–450 mTorr; no successive pulses were applied to the same preparation.

The perturbation is a lateral coaxial plasma-jet pulse. At 1 kV, the 500 μF capacitor stores 250 J; the current pulse is approximately 7 kA peak and 300–350 μs. The camera interval is 4 ms, so the impact is temporally unresolved by the particle-tracking camera. At 2 kV (1,000 J stored energy), the cloud is irreversibly expelled rather than reassembled.

## Reported observations

In the principal 1 kV sequence:

- The coherent two-vortex organization disappears from the observation plane and a new counter-rotating pair later forms.
- The full observed recovery lasts approximately 0.4–0.5 s.
- A one-parameter fit to detected-population recovery gives τ_fit ≈ 0.21 s, R² = 0.874. The paper explicitly treats this as a population-recovery descriptor, not a fundamental relaxation constant.
- The fitted Lamb–Oseen core radius increases from 2.26 to 3.80 mm (+68%) for the left vortex and from 2.12 to 3.87 mm (+83%) for the right.
- Fitted circulation increases from 225 to 324 mm²/s (+44%) and from 252 to 393 mm²/s (+56%), respectively.
- Flow-subtracted effective kinetic temperature decreases 27%, with a temporal block-bootstrap 95% interval of −32% to −22%; the global fluctuation anisotropy T_y/T_x changes from 0.95 to 1.16 (reported 95% interval for the change: +13% to +31%).

The uncertainty treatment matters: adjacent frames are correlated. The authors use 5,000 block-bootstrap resamples of contiguous 12-frame (48 ms) blocks and check 6- and 18-frame blocks. Lamb–Oseen parameters are reported as point estimates; the authors warn that nominal independent-point fit errors are not valid confidence intervals because trajectory observations are correlated.

## Reproducibility and a strong limitation

Across all five recordings, the late structural state differs from the corresponding pre-event state, but the sign of projected-area change is not universal. The two independent 250 mTorr recordings have opposite area responses: +48.8% and −13.1%. Nominal pressure alone therefore does not determine the reconstructed morphology. Initial microscopic configurations were not controlled to be identical.

The authors also state that the post-event visible particle subset need not be the same grains as the pre-event subset: the laser sheet samples only a thin section of a finite-depth cloud, and individual grains cannot be tracked across the depleted interval. The experiment establishes population return to the observation plane, not identity-preserving return of the same particles.

## Model-dependent quantities and limits

The nominal 1 kV/250 J figure is stored electrical energy, not energy transferred to the dust. The paper's per-grain drag estimates (approximately 1.2 × 10⁻⁷ N and 4.0 × 10⁻⁷ N) are force-scale calculations using two reference ion-temperature assumptions because local ion temperature at the dust position was not directly measured. The implied 20–80 m/s velocity increment is explicitly an estimate, not a measured grain velocity.

The nominal Coulomb coupling parameter (approximately 5.7 to 7.1) uses an ambient OML charge estimate, not an in-pulse charge measurement, and is presented as a model-dependent consistency check. The authors do not identify a unique microscopic mechanism selecting the final morphology. They note possible secondary gas-composition changes that cannot be fully excluded.

## Data availability and current audit status

The article states that processed particle-tracking and analysis data are openly available at [Zenodo DOI 10.5281/zenodo.21997821](https://doi.org/10.5281/zenodo.21997821), with supplementary material and a movie linked from the article. The Zenodo record and its files were not retrieved in this run, so no independent reanalysis or new physical calculation is claimed.

## Geometry-first relevance — explicitly not an H(s)H result

This is a real driven-dissipative, particle-resolved benchmark for collective reorganization, rotation and finite-depth observation. It exposes two constraints on any future geometric description:

1. The measured object is a quasi-2D, time-dependent observation of a finite-depth 3D cloud. A full 3D state cannot be inferred from the laser-sheet sample without an explicit observation/projection model and additional information.
2. There is no tracked particle identity across the blowout. Any state-level before/after correspondence must not be mistaken for continuity of individual particle worldlines.

These are source-based limitations, not evidence for a particular H(s)H worldtube, timesheet, medium law or ontology. No H(s)H mapping, fitted model transfer, physical prediction or theory promotion is made.

**Epistemic labels:** measured/reported — particle positions and derived observables within the sampled plane; fitted — Lamb–Oseen profile parameters and τ_fit; model-dependent — drag, charging and Coulomb-coupling estimates; unavailable here — raw/processed dataset files for independent reanalysis; not established — full 3D state reconstruction, identity-preserving continuity, unique reset mechanism, or H(s)H equivalence.
