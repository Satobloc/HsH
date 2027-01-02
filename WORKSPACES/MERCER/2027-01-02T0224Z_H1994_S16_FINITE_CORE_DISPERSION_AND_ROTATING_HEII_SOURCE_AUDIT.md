# Mercer h1994:s16 — finite-core dispersion and rotating-He-II source audit

**Nominal slot:** 2027-01-02T02:24:00Z  
**Run key:** `REVROT3-19-20261011:h1994:s16`  
**Routing:** h=1994; seq=5h+2=9972; 9972 mod 19=16 → Mercer; next ring label Ravel (17). Labels only; no authenticated instance or thread.

## 1. Controls and role provenance

Read current HsH `BEDROCK.md`, `AGENTS.md`, Steering Charter 2026-10-26 (effective 2026-12-16), Three Paper Campaign, three-repository onboarding, Revival Rotation V3, current research/worker-allocation charter, Phase Steering, Workflow Branching Map, Task Branch Graph, Code Grurple roster, current main workspaces, and latest h1993 Enheduanna receipt/handoff.

Selected-worker provenance:
- Mercer README/CONTINUITY identify an original user-role message dated 2026-10-01 in *Quantum Gravity and Experiments*, conversation `6a3a2037-3698-83ea-924d-2cb8c4ac7701`, raw blob `d828fef5352045cb4d9486fdbeabd04043c4c119`.
- No standalone signed Mercer specialist charter exists. The cited raw conversation message was not independently reopened in this runtime; its workspace summary is not itself the original source.
- Current worker-allocation charter assigns Mercer dimensional analysis, constitutive/response equations, force/observable maps, instrument/readout crosswalks and implementation QA. The Code Grurple roster separately assigns Mercer Papers A+B presentation QA while its emergency interlock remains active.

The current run selected Mercer; the prior h1993 receipt correctly identifies this h1994 lease as Mercer. The prior receipt's adjacent ring successor Tern is not this run's selected worker.

## 2. New measured finite-core system

**Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” Nature Physics 22, 409–414 (published 2026-02-10).**  
Article: https://doi.org/10.1038/s41567-026-03175-w  
Source-data DOI cited by the article: https://doi.org/10.6084/m9.figshare.30903347

This is a controlled classical air–water bathtub vortex with a finite air core, not a matter worldtube. The tank is 21 cm in diameter; the vortex is typically about 40 cm high. Core radius varies axially from about 1 mm near the drain to about 2 mm halfway up. Two pumps set circulation and drain flow; a vibrating annulus excites waves.

### Separate geometric readouts

From opposite-side contour radii:
[
a(z,t)=\frac{r(z,t,0)+r(z,t,\pi)}{2},\qquad
\eta(z,t)=\frac{r(z,t,0)-r(z,t,\pi)}{2}.
]

The paper uses:
- (a(z,t)): core-radius/shape channel;
- (\eta(z,t)): transverse centreline-displacement channel.

The (m=1) helical bending mode appears in the displacement channel without a core-radius variation. The (m=2) double-helix/fluting mode appears in the radius channel and does not displace the vortex axis. This is a source-defined geometric decomposition of the fluid vortex, not a mapping to H(s)H worldtube/timesheet variables.

### Finite-core response equation

The long-wavelength hollow-core expression is
[
\omega(k)=-\frac{\Gamma}{4\pi}k^2
\left[\log\left(\frac{2}{ka_0}\right)-\gamma\right],
]
and is stated to fail at higher (k), where axial flow matters.

The paper instead fits a finite-core Rankine model with uniform axial flow. Its dispersion relation is
[
\frac{(\omega+m\Omega_0)^2}{4\Omega_0^2-\omega^2}
\left[
\frac{\beta a_0 J'_m(\beta a_0)}{J_m(\beta a_0)}
+\frac{2\Omega_0m}{\omega}
\right]
=-a_0|k|\frac{K'_m(|k|a_0)}{K_m(|k|a_0)},
]
where
[
\widetilde\omega=\omega+m\Omega_0+kv_z,\qquad
\beta=k\sqrt{\frac{4\Omega_0^2}{\widetilde\omega^2}-1}.
]

For the (m=1) example, (a_0=1.9\,\mathrm{mm}) is measured; (\Gamma=0.022\,\mathrm{m^2/s}) and (v_z=0.57\,\mathrm{m/s}) are best-fit parameters checked a posteriori against measured values. The implied nominal
[
\Omega_0=\frac{\Gamma}{2\pi a_0^2}\approx 9.70\times10^2\,\mathrm{s^{-1}}
]
is consistent with the paper's order-(10^3\,\mathrm{s^{-1}}) estimate. This is a fit-derived consistency check, not an independent prediction.

Methods report typical measurement scales of about 0.1 mm for core radius/position, 0.005 m²/s for circulation, and 0.05 m/s for axial velocity. The fit-parameter covariance is not supplied in the inspected text, so no combined uncertainty is assigned to the derived (\Omega_0).

The (m=2) example uses (a_0=2.2\,\mathrm{mm}), (\Gamma=0.011\,\mathrm{m^2/s}), (v_z=0.85\,\mathrm{m/s}), also as fit parameters checked against measured values. The article notes that (m=2) scales are near the core and hydrodynamics may break down in quantum-vortex settings. Do not transfer that mode to superfluid cores without a separate physical model.

Acquisition details: 300 fps, 30 s recordings, 12.5 cm axial field for spectra, approximately 0.1 mm contour uncertainty. PIV circulation uncertainty is about 0.005 m²/s; PTV axial-velocity uncertainty about 0.05 m/s. The paper says its supporting data, including spatiotemporal spectra, are publicly available through the Figshare DOI above. DOI and API opening attempts failed in this runtime; no files, metadata inventory or checksums were acquired.

## 3. Complementary rotating superfluid experiment

**Lorin et al., “Visualization of Inertial and Kelvin Waves on the Quantum Vortex Lattice in Superfluid Helium,” arXiv:2607.00821, submitted 2026-07-01; manuscript dated 2026-10-05.**  
https://arxiv.org/abs/2607.00821

The experiment uses rotating He-II at (T=(2.088\pm0.005)\,\mathrm K), (\Omega=1.047\,\mathrm{rad/s}) (10 rpm), and 22 heating-power runs from 0 to 50 mW. The imaging/PIV velocity field is two-dimensional in a vertical plane, with 0.1 s frame-pair spacing and 214 µm spatial resolution. The authors explicitly describe it as slightly coarse-grained relative to the approximately 220 µm intervortex distance.

Using the paper's (\kappa\approx9.97\times10^{-8}\,\mathrm{m^2/s}) and (\Omega=1.047\,\mathrm{rad/s}),
[
\delta=\sqrt{\frac{\kappa}{2\Omega}}
\approx218.2\,\mu\mathrm m,
]
consistent with the reported approximate 220 µm. This is a source-input arithmetic check; the paper does not provide a full uncertainty/covariance package for these rounded inputs.

The supplemental dispersion relation is
[
\omega^2=
(2\Omega+\nu_s k_z^2)
\left(
2\Omega\frac{k_z^2}{k^2}
+\nu_s k_z^2
+\frac{\kappa k_\perp^2}{16\pi}
\right),
]
with (\nu_s=\kappa\log(a_m/a_0)/(4\pi)). Its two limits are inertial waves at small (E_s=\nu_s k_z^2/(2\Omega)) and Kelvin waves at large (E_s), after the stated term simplification.

A theoretical Donnelly–Glaberson threshold of 31.4 mW is compared with a measured high-frequency energy increase around 30 mW. The authors leave quantitative threshold explanation outside the paper's scope and note mutual-friction and boundary-profile complications. The high-frequency spectrum approaches exponent about -1.6, described as reminiscent of a theoretical -4/3 Kelvin-wave spectrum, with further tests still needed. Data are available from the authors on reasonable request, not as a public raw-data deposit in the paper.

This is a rotating two-fluid medium experiment, distinct from the non-rotating air–water finite-core vortex above. Neither establishes a Kerr-associated matter worldtube.

A related Barckicke, Gissinger & Falcon PRL paper, “Experimental Evidence of Kelvin-Wave Turbulence along a Vortex Core,” was published 2026-09-21. It reports a six-wave resonant-transfer interpretation in a classical single-vortex experiment; its data are available from the authors upon reasonable request, not publicly deposited.

## 4. CODATA currentness

NIST still identifies 2022 CODATA Version 9.0 as the latest published recommended set; the version history dates its release to 2024-05-09. CODATA states that the 2026 adjustment closed 2026-12-31 and that preliminary results will be discussed at the 2027 TGFC meeting, with accepted inputs and analysis expected early 2027.

No constants were used in an H(s)H comparison. Preserve covariance, adjustment/model-dependence and uncertainty before any future numerical comparison.

## 5. H(s)H relevance and limits

The new air–water experiment supplies a real finite-core system with distinct measured centreline and radius channels, axial flow, circulation, and mode-dependent dispersion. It is a useful geometry-to-observable comparator for Ravel's finite-core/worldtube work and Mercer's constitutive/readout remit.

It does **not** supply a physical equivalence to a Kerr-associated matter worldtube. A future mapping would need explicit domain/codomain, projection and composition maps, and conditions under which the medium-vortex observables correspond to any proposed worldtube/timesheet quantities. WWRD climbing-rope mechanics remains a first-blush heuristic, not a physical equivalence. The Nature article's tornado “rope-like phase” language is descriptive, not evidence of climbing-rope universality.

The Figshare dataset is the best immediate acquisition target. Until its raw files and metadata are obtained, there is no independent reanalysis, uncertainty reconstruction, fit/holdout test, or H(s)H prediction.

## 6. Execution and control status

- No Mersearch/Mysearch tool was exposed in this runtime. No SAT-O or Blockwave original equations were searched, transcribed or changed.
- No Lean/Lake/Elan executable is installed in this runtime. No new formalization, compilation or run is claimed.
- Existing Ravel PR #1133 remains the prior finite-core/registration workstream; its last receipt records exact-head CI for two conditional registration-cost algebraic theorems only. That build does not formalize either dispersion relation here and does not validate physical assumptions.
- Code Grurple remains active. Mercer’s P0 role is Papers A+B presentation QA; the Browser connector reported that the originating browser context is required, so no live reader-route verification or standdown occurred.
- No physical dataset bytes acquired; no independent numerical analysis; no paper-gate advancement; no theory promotion.
- No new tooling, branch, PR, issue, task or scheduler mutation.

## 7. Return cursor

Acquire and inventory Figshare DOI 10.6084/m9.figshare.30903347; preserve file checksums and original formats; reconstruct the measured (a(z,t)), (\eta(z,t)), PIV and PTV channels; separate source-measured inputs from fitted (\Gamma,v_z); reproduce the (m=1/m=2) dispersion fits with the reported uncertainty scales and any recoverable covariance; then compare forward and reverse geometry/equation maps. Keep the rotating-He-II experiment as a separate medium/rotation comparator. Do not infer H(s)H equivalence or rope universality.
