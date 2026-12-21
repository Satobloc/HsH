# Ravel h1713:s2 — reconnection similarity and tracer-observability audit

**Run:** 2026-12-21T09:24Z nominal; invocation started 09:26:45Z.  
**Status:** SOURCE-CRITICAL RECONSTRUCTION / CONDITIONAL DIMENSIONAL RESULT / OBSERVATION-MAP LIMIT IDENTIFIED / NO PHYSICAL FIT / NO H(s)H IDENTIFICATION.

## 1. Question

The previous Tern h1712 report used Bewley et al. (2008) to qualify the Calder cross-experiment comparison. This pass checks whether the reported square-root law is a measured core-separation law, what its dimensional argument actually assumes, and which finite-scale variables remain in the experimental description.

Primary source: Gregory P. Bewley, Matthew S. Paoletti, Katepalli R. Sreenivasan and Daniel P. Lathrop, “Characterization of Reconnecting Vortices in Superfluid Helium,” PNAS 105 (2008), 13707–13710. DOI: https://doi.org/10.1073/pnas.0806002105 . Full source PDF: https://users.ictp.it/~krs/pdf/2008_007.pdf .

## 2. What was actually observed

The vortex lines were not directly imaged. The authors inferred their locations from micrometre-sized solid-hydrogen particles, some of which were trapped on angstrom-scale quantized vortex cores. The camera recorded particle positions as particles crossed a thin illuminating sheet; the camera positions were projected onto a plane. The paper explicitly notes that not all visible particles appeared trapped and that a particle can detach when the trapping force is insufficient.

For candidate events, the authors selected abrupt particle-pair motion, excluded events with small initial curvature radius, and required no evidence of nearby nonparticipating vortices. They then selected the pair of particles nearest the inferred reconnection point and fitted
`l'_p(t)=a(t-t_0)^\beta`
by log-linear least squares over a series of candidate `t_0` values, choosing the `t_0` minimizing mean-square residual.

Reported:
- 52 candidate reconnections;
- approximately 13 particle-pair observations per event on average;
- about 1.5 decades in time;
- mean fitted exponent 0.45;
- between-event standard deviation 0.07;
- mean fitted amplitude 718 µm/s^β;
- 353 arbitrary background particle-pair tracks with mean exponent near zero.

The directly observed quantity is the projected particle-pair separation. The identification of that separation with the smallest vortex-core separation is the authors' proposed proxy, conditional on tracer attachment and tracking fidelity—not a direct core measurement.

Source locators: PDF pp. 13707–13710; especially figure/measurement description and event selection (p. 13708), dimensional argument and scale conditions (p. 13709), apparatus and projection method (p. 13710).

## 3. Conditional dimensional derivation

The paper's idealized intermediate-asymptotic argument assumes one characteristic length `l(t)` and the quantum of circulation `κ` as the only relevant dimensional material parameter:
`[κ]=L²T⁻¹`, `[t]=T`.

For a power-law ansatz
`l=A κ^α τ^β`, where `τ=t-t₀`,
dimensional homogeneity requires
`2α=1` and `-α+β=0`.
The symbolic solve returned `α=β=1/2`. Hence
`l=C√(κτ)`.
This is conditional dimensional analysis, not a dynamical derivation and not a measurement of the coefficient C.

The source reports that its mean fitted amplitude is about 2.3 times `κ^{1/2}` when comparing at β=1/2. Thus dimensional analysis fixes the exponents under its assumptions, but not a unit coefficient. A dimensionless prefactor remains; it may depend on dimensionless event geometry and regime variables.

The reported 0.07 is the standard deviation of the event-exponent distribution, not a reported standard error of the mean. It must not be relabelled as uncertainty on the population mean. Event-level covariance, selection effects, fit covariance with `t₀`, and a justified sampling model would be needed for inferential uncertainty on the mean. No such reconstruction was attempted because the event trajectories were not retrieved.

## 4. Scale window and surviving variables

The paper's approximate intermediate-asymptotic conditions are:
- smallest measured separation much larger than vortex-core diameter;
- largest separation much smaller than distance to other vortices and container boundaries;
- largest separation much smaller than initial curvature radius.

The authors state these conditions hold only approximately. They further identify finite-size effects, initial curvature and the angle between reconnecting vortices as possible influences on an event's exponent. They discuss large-scale flow distortion, dynamic pressure, tracer-particle effects and mutual friction; they argue some effects should be small on the observed timescale, but do not establish that all vanish. The paper also notes limited field-of-view thickness and that it cannot resolve the hypothetical near-core motion implied by extrapolating the scaling to two core diameters.

A more honest assistant-proposed dimensionless envelope is
`l/√(κτ)=Φ(a_c/l, l/R_c, l/D_v, θ, q, d_p/l, h_s/l, …)`,
where `a_c` is a core scale, `R_c` an initial curvature radius, `D_v` a separation to other vortices, `θ` a reconnection angle, `q` a damping/mutual-friction parameter, `d_p` a tracer size and `h_s` the illumination-sheet thickness. This is a bookkeeping proposal, not a source equation or fitted model. The ideal `√(κτ)` regime corresponds to a limit in which the scale ratios become asymptotically small and `Φ` approaches a regime-dependent constant; angle and other dimensionless controls need not disappear.

## 5. Cross-experiment interpretation

The Calder free-surface experiment (Gharib & Weigand 1996, DOI 10.1017/S0022112096007641) directly maps velocity/vorticity by DPIV and reports connection/disconnection timescales controlled by near-surface vorticity gradients rather than core diameter. That is a boundary-interaction regime.

Bewley et al. is a selected intermediate-scale reconnection regime where the authors argue initial and boundary influences are plausibly negligible over the measured window. It does not experimentally vary boundary distance to establish a decoupling law.

Walmsley et al. (2014, DOI 10.1103/PhysRevLett.113.125302) examines a beam of quantized rings and reports collision/reconnection-produced secondary loops and flight-time structure. That is a many-ring interaction regime.

These are not contradictory universal laws. They sample different regimes and observation maps. The strongest shared conclusion is conditional: a reduced core/circulation description may be useful inside a demonstrated scale window; boundary, medium and interaction variables must be restored when the process couples to them.

## 6. Typed observation map

Keep three objects separate:
1. physical vortex core/line `V`;
2. tracer-particle configuration `P`;
3. camera/light-sheet readout `D`.

A schematic observation chain is
`V → (conditional trapping relation) P → (sheet crossing + projection + image localization) D`.
The data support the latter readout and an inference about V. They do not directly measure V continuously in 3D. Nor does any part of this chain identify V with an H(s)H particle worldtube W. A candidate `W→V` correspondence would require a source-grounded definition, geometric conditions, and commuting/composition maps with the experimental observation operator. None is presently supplied.

## 7. Formalization and execution

Wolfram Language symbolic execution of `Solve[{2 α=1, -α+β=0},{α,β}]` returned `α=1/2, β=1/2`.

Lean 4 was not run. The local runtime has no Lean/Lake/Elan executable. Existing Ravel PR #1133 remains OPEN / DRAFT / UNMERGED, targets `infra/lean4-verification-20261023`, and is not an appropriate scratch route for this separate theorem. No theorem is claimed as Lean-checked. The conditional algebra is elementary; a later Lean module should encode the exact dimensional exponent equations and compile on a current, identified Mathlib head before any formal-verification claim.

No raw particle trajectories or event-level fit records were retrieved. No independent uncertainty reconstruction, fit, prediction, CODATA comparison, or H(s)H constitutive derivation was performed.

## 8. Result

The Tern h1712 conclusion is directionally consistent with the paper but needs a sharper epistemic boundary:
- “boundary influences may be negligible” is the authors' plausible interpretation for the selected intermediate scale window, not an experimentally isolated boundary-decoupling result;
- the measured proxy is particle-pair separation, not directly observed core separation;
- 0.45 ± 0.07 describes a distribution (mean and standard deviation), not a confidence interval for the mean;
- the 1/2 exponent is conditional dimensional analysis; dimensionless geometry and tracer/observation effects remain possible.

No H(s)H worldtube/vortex equivalence, universal finite-core law, physical prediction or theory promotion follows.

## References
- Bewley et al. (2008), PNAS 105, 13707–13710, https://doi.org/10.1073/pnas.0806002105 .
- Gharib & Weigand (1996), JFM 321, 59–86, https://doi.org/10.1017/S0022112096007641 .
- Walmsley et al. (2014), PRL 113, 125302, https://doi.org/10.1103/PhysRevLett.113.125302 .
