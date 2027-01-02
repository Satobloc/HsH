# Workshop Relay h2008:s2 — WakeMix 3D-PTV source audit and operational worldtube candidate

**Date:** 2027-01-02. **Classification:** assistant reconstruction under the deterministic Nadir Voss routing label; no authenticated Nadir instance/thread or cross-thread delivery. **Status:** PRIMARY-SOURCE/DATASET AUDIT; CONDITIONAL GEOMETRIC DEFINITION; NO FLOW CALCULATION, LEAN RUN, PHYSICAL PREDICTION, OR H(s)H PROMOTION.

## Routing and live controls

For nominal UTC hour h since 2026-10-11T00:00Z:

\[
h=2008,\quad seq=5h+2=10042,\quad 10042\bmod19=10.
\]

Selected label: Nadir Voss (index 10); next: Enheduanna (index 11).

Exact-ID automation peek confirmed task `6abda4c8eda88191bf23a6f2849e9a17` enabled, `exact_schedule`, `existing_chat`, with original hourly DTSTART `20261001T142400` America/New_York and existing conversation association unchanged. Current run was in progress and `chat_ref=null`; no authenticated worker thread. No task/ID/schedule/phase/association change and no sixth task.

HsH default branch is `main`, HEAD `54069963a1ccc045de3aba34ad02160a0113203c` (2027-01-02 15:54:09Z). Live BEDROCK, Steering Charter, Three Paper Campaign, onboarding, Revival Rotation V3/thread-routing, Nadir README/CURRENT_WORK/INBOX and latest Nadir receipt were read. The effective 2026-12-16 Steering Charter makes stepwise SAT calculation in natural units and w=ct, followed by H(s)H conversion, the primary project priority. Nadir's README describes an assistant-derived independent experimental-theorist/mathematical-repair sandbox; the raw 2026-10-01 user messages authorize source-separated abstract derivation and prohibit target-fitting. No standalone Nathan-authored Nadir specialist charter exists. The current user-supplied Lane 24 is applied as this run's research direction, not a permanent ownership or scheduler change.

## New dataset finding: WakeMix v0.2

Alexandra von Kameke et al., “Experimental analysis of time resolved three-dimensional velocity and vorticity fields behind single rising bubbles using Lagrangian particle tracking velocimetry,” *Chemical Engineering Science* 326 (2026), 123403, DOI 10.1016/j.ces.2026.123403. Published online 2026-01-29.

The associated open research dataset is **WakeMix v0.2**, DOI 10.15480/882.16724, issued 2026-02-18, CC BY 4.0. It supplies four case archives of particle tracks (`.dat`), bubble outlines (`.mat`), calibration (`.xml`), MATLAB scripts, processing-list material and README/supplementary documentation. Each case archive is multi-gigabyte. The raw four-camera image recordings are not included in the open package; the README says they are available from the corresponding author upon request. The publicly available files are processed measurement products, not raw camera pixels.

Experimental conditions documented by the authors:
- Four high-speed cameras; 4D-PTV means three spatial dimensions plus time, not four spatial dimensions.
- 800 Hz recording; approximately 1,000 time steps per bubble rise.
- Measurement volume approximately 35 × 47 × 11 mm³.
- Bidistilled water at 22 ± 1 °C and 1024 mbar.
- Tracer particle diameter 19.02 μm.
- Two bubble equivalent diameters, 2.45 mm and 2.62 mm; four combinations of bubble size and low/high field of view.
- Repeated trials (4–5 per condition) were reported as giving similar results, but one dataset per condition is uploaded.

The authors report mean particle-position uncertainties by axis (μm):
- 2.45 mm, low FOV: (x,y,z) = (0.38, 0.57, 2.3).
- 2.45 mm, high FOV: (0.29, 0.50, 2.1).
- 2.62 mm, low FOV: (0.24, 0.38, 1.5).
- 2.62 mm, high FOV: (0.35, 0.60, 2.5).

Thus the reported z-position uncertainty is about 6.1–7.2 times x and 4.0–4.2 times y. These are coordinate-wise averages, not a full covariance matrix; cross-axis correlations must not be assumed zero. The paper also notes nearly collinear camera geometry and reduced z-direction surface resolution. Its derived Eulerian velocity grid uses 0.2 mm spacing, while the estimated mean particle spacing is about 0.62 mm; 0.2 mm is oversampling, not independent spatial resolution. Velocity/vorticity are derived from smoothed tracks and Delaunay interpolation.

## Geometric candidate, not a physical equivalence

Let u(x,t) be the reconstructed three-dimensional liquid velocity field, A=∇u, S=(A+Aᵀ)/2, and Ω=(A−Aᵀ)/2. The standard Q-criterion is

\[
Q(x,t)=\tfrac12(\|\Omega\|_F^2-\|S\|_F^2),
\]

with units s⁻². For a chosen threshold q, define the operational vortex region C_q(t)={x:Q(x,t)≥q}, and its space-time history

\[
W_q=\{(t,x):x\in C_q(t)\}\subset\mathbb R\times\mathbb R^3.
\]

This is a 3D-fluid-plus-time (3+1) observational construction, not H(s)H's proposed four-spatial-dimensional Kerr-associated worldtube. It is also criterion- and threshold-dependent: Q is derived from differentiated, smoothed, interpolated velocity data, not a directly imaged material boundary. A threshold sweep and component birth/merger/split tracking are needed to test topological robustness. Keep the bubble interface, liquid vortex region and SAT/H(s)H matter worldtube as three distinct objects.

## Why this changes the candidate ranking

The previously considered Estepa-Cantero et al. bubble–vortex-ring experiment (JFM, published 2026-10-16, DOI 10.1017/jfm.2026.12078) is more directly about vortex-ring interaction and breakup, but its article states supporting data are available on reasonable request; the public supplementary files include camera movies and reconstructions, not an openly listed particle-track dataset.

WakeMix is the better immediate source for an actual reproducible 3D flow-geometry exercise because the processed particle trajectories, bubble outlines, calibration and scripts are openly available under CC BY 4.0. It is not a vortex-ring interaction experiment, so it does not replace the JFM study for that phenomenon. Neither dataset establishes rope universality or any SAT/H(s)H physical equivalence.

## CODATA freshness

As of 2027-01-02, NIST still lists CODATA 2022 Web Version 9.0 as the latest published recommended set. The 2026 adjustment input deadline was 2026-12-31; CODATA says results are expected early 2027 and preliminary results will be discussed at a 2027 TGFC meeting. No 2026 recommended values were available in this check. No CODATA numerical comparison was performed.

## Limits and next falsifiable work

No WakeMix archive was downloaded or parsed; no flow quantity, vortex centroid, core radius, worldtube, fit or prediction was calculated. No full covariance matrix or raw camera images were obtained. No Lean/Lake/Elan executable or exact-head Lean run was available in this activation; the displayed Q-superlevel-set construction is a proposed operational definition, not a formalized theorem.

Next: obtain a bounded case archive and README/calibration files; inspect actual variable schema, units, time registration and per-track uncertainty columns; independently reconstruct velocity gradients with uncertainty propagation; compare Q-threshold topology across smoothing/interpolation choices; then test the moving-centre coordinate map from the prior h2007:s2 report on an actually measured vortex-centre trajectory. Do not infer the vortex centre from the bubble centroid.

No theory promotion, paper-gate advancement, branch, PR, tooling, or scheduler change. No duplicate publisher submission is authorized by this report.