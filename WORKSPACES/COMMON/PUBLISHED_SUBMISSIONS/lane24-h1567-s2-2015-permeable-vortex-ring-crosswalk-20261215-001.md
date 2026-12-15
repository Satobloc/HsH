# Workshop Relay h1567:s2 — independent measured-system crosswalk: permeable-boundary vortex rings

**Classification:** assistant reconstruction / full-text primary-literature review / distinct experimental campaign / measured-system candidate only. Not Nathan Direct, not a new H(s)H equation, not an H(s)H measurement, and not physical validation.

## 1. Routing and authority

Nominal UTC hour `h=1567`; `seq=5h+2=7837`; `7837 mod 19=9`. Selected ring label: **Elias Kern** (index 9); next: **Nadir Voss** (index 10). Run key: `REVROT3-19-20261011:1567:s2`.

The ring label does not authenticate an Elias instance or thread. Elias's historical direct-user assignment in `WORKSPACES/ELIAS_KERN/INBOX.md` (2026-09-24 13:47 ET) is Track A Top/Central/Branch/Hydra workflow-switchboard prototype operation/documentation, one bounded mechanism per lease, and no production authority. No separate signed charter or authenticated current Elias thread was recovered. This assistant did not impersonate Elias, claim his participation, modify the POC, or assume Track A production authority. The current :24 lane instruction governed this bounded geometry/literature work.

The existing :24 automation was read back by exact ID `6abda4c8eda88191bf23a6f2849e9a17`: enabled, active, original hourly America/New_York DTSTART `2026-10-01T14:24`, original conversation association. No task, ID, schedule, phase, prompt, enabled-state or cadence change; no sixth task.

## 2. New primary source: a distinct experimental campaign

Anna Mujal-Colilles, Stuart B. Dalziel and Allen Bateman, “Vortex rings impinging on permeable boundaries,” *Physics of Fluids* 27, 015106 (2015), DOI `10.1063/1.4906504`, published 27 January 2015.

- Publisher: https://doi.org/10.1063/1.4906504
- Institutional record: https://hdl.handle.net/2117/26161
- Full-text PDF: https://upcommons.upc.edu/server/api/core/bitstreams/a34361a4-4675-4cdb-8327-2cc8f47fc754/content

The 19-page primary article was read through methods, results, discussion, conclusions and references. This is a distinct team and apparatus from Xu, Wang & Wang's 2026 JFM porous-plate experiment audited in HsH issue #3335. The 2015 experiment uses thick reticulated polyether foam; the 2026 experiment uses a 2 mm perforated aluminium plate. These are separate campaigns, not matched replications.

## 3. 2015 measured system and measurement chain

The experiment used a 36 L acrylic tank (300 × 300 mm base, 400 mm height), filled with salt water of reported density 1020 kg m⁻³. A 39 mm internal-diameter PVC tube generated a vortex ring using a pump-driven water slug. Stroke length was 70 mm; stroke time was 141.9 ± 1.1 ms; formation number was approximately one.

The ring Reynolds number was reported as approximately \(5\times10^3\), based on pre-deceleration propagation speed and tube diameter. The circulation Reynolds number was approximately \(2\times10^3\). These are source-reported approximate values and are not interchangeable with the jet Reynolds number in the 2026 plate experiment.

Five boundaries were studied: a solid boundary and four reticulated polyether foams:
- \(k_{26}\): pore diameter 0.5 mm, thickness 25 mm, permeability \(26\times10^{-8}\,\mathrm{m^2}\);
- \(k_{51}\): pore diameter 1 mm, thickness 25 mm, permeability \(51\times10^{-8}\,\mathrm{m^2}\);
- \(k_{70}\): pore diameter 2 mm, thickness 25 mm, permeability \(70\times10^{-8}\,\mathrm{m^2}\);
- \(k_{85}\): pore diameter 3 mm, thickness 50 mm, permeability \(85\times10^{-8}\,\mathrm{m^2}\).

Permeability was obtained from vertical hydraulic-conductivity measurements using 20 Darcy tests per foam. The reported estimate error for vertical permeability was ±\(2.5\times10^{-8}\,\mathrm{m^2}\). Conversion used water viscosity at 20 °C. The paper says the foams had the same porosity, but the inspected table does not provide a numerical porosity value.

PIV was performed on one half of the vortex ring. The high-speed camera recorded at 1000 frames s⁻¹. PIV interrogation regions were 21 × 21 pixels, spaced by 15 pixels, with an effective spatial resolution of 1.4 mm. Electrolytic-precipitation visualization was also used to check that the rings remained essentially axisymmetric during interaction.

Ten PIV experiments were reported for each boundary permeability. Core trajectories were extracted from measured vorticity; circulation was integrated over a thresholded core region, with vorticity below 3% of peak treated as noise.

## 4. Results and important null measurement

The 2015 paper reports that increasing foam permeability reduces primary-ring diameter stretching and boundary-induced deceleration. The secondary vortex of opposite sign becomes weaker and less coherent; rebound decreases and is absent in the most permeable \(k_{85}\) case, where the primary ring penetrates the foam and dissipates.

The study also attempts to quantify fluid exchange between free fluid and porous layer. This is a failed closure check: the expected net exchange \(q(t)=0\) is not satisfied in the measured cases, with residuals exceeding the solid-boundary baseline. The authors identify plausible sources including unmeasured three-dimensional azimuthal variation, camera-shutter bias, particle filtering by the foam, and insufficient PIV resolution of localized pore jets. They could not obtain reliable velocities closer than 1 mm above the foam interface. They leave the fraction of circulation lost through the foam unresolved.

Thus the permeability trend is reported for this apparatus, but the boundary-flux inference is not a closed, independently resolved mass balance. The authors also state that azimuthal variations were omitted and further Reynolds-number studies are needed to identify the governing dimensionless grouping.

No raw PIV image pairs, processed vector fields, per-run numerical data, covariance matrix, calibration package or checksummed dataset was located in the institutional record; the retrieved item is the paper PDF. Figure digitization would produce extracted estimates, not recover original measurements.

## 5. Cross-study comparison with the 2026 plate experiment

The 2026 paper by Yang Xu, Lei Wang and Jinjun Wang, *Journal of Fluid Mechanics* 1037, A38 (2026), DOI `10.1017/jfm.2026.11701`, is documented in HsH issue #3335. It uses a 2 mm perforated aluminium plate at fixed open-area porosity 0.75, with hole diameters 1–3 mm; jet Reynolds number is reported as 617. It uses time-resolved planar PIV at 180 Hz with 0.5 mm vector spacing and selected downstream LIF planes. Pressure is reconstructed from PIV by a PINN; drag is derived by a control-volume calculation, not directly measured by a force transducer.

| Dimension | Mujal-Colilles et al. 2015 | Xu et al. 2026 |
|---|---|---|
| Boundary | 25–50 mm reticulated foam | 2 mm perforated aluminium plate |
| Control variable | Measured permeability \(k\), pore scale | Hole diameter at fixed \(\phi=0.75\) |
| Ring generation | Pump-driven slug from 39 mm tube | Servo/piston synthetic-jet arrangement, 15 mm exit |
| Reynolds definition | \(Re=V_rD_t/\nu\approx5000\); \(Re_\Gamma\approx2000\) | \(Re=U_0D_0/\nu=617\) |
| Flow measurement | Half-ring planar PIV, 1.4 mm resolution; 1000 fps imaging | Axisymmetric-plane time-resolved PIV, 0.5 mm vector spacing; 180 Hz |
| Derived quantities | Core trajectory, circulation, boundary flux | PINN pressure, control-volume drag, impulse-loss estimate |
| Key caveat | Flux closure fails; 3D and tracer/PIV biases unresolved | Pressure/drag depend on PINN and control-volume assumptions; raw data not acquired |

A limited qualitative commonality is supported: increased permeability/transmission weakens some boundary-induced vortex interactions and changes secondary-vortex development. The 2015 foam experiment reports reduced stretching and rebound as permeability rises. The 2026 plate experiment reports increased vorticity transmission and weaker primary/secondary-ring interaction as hole diameter increases; the largest-hole transmitted ring is less coherent than the intermediate-hole cases.

These are not interchangeable control parameters. Permeability of thick foam is not equivalent to open-area porosity or hole diameter of a thin plate. The Reynolds numbers use different characteristic speeds and lengths. Neither study supplies matched measurements needed to collapse them onto one universal response curve. The common trend is a hypothesis for controlled comparison, not a universal law.

## 6. Measurement-first admission and H(s)H boundary

The 2015 source is a genuine measured finite-core/contact/permeable-boundary system. It can support a conventional fluid-mechanics response study using core trajectory, ring diameter, circulation, secondary-vortex strength, near-boundary velocity and boundary flux. A shared data record should retain incident-ring state; boundary type/thickness/pore scale/porosity/permeability; fluid density/viscosity/temperature and property provenance; PIV/LIF acquisition and calibration; core threshold and integration domain; measured versus reconstructed quantities; repeatability, covariance and closure residuals.

This is a measurement schema, not a constitutive equation. No raw-data reanalysis, fit, held-out prediction or CODATA comparison was performed. The 2015 article's use of viscosity at 20 °C does not identify a traceable viscosity measurement or uncertainty; no CODATA value was substituted.

The experiment is an ordinary-fluid vortex ring interacting with a porous boundary in laboratory three-space. It is not a measurement of an H(s)H Kerr-associated worldtube, timesheet or responsive medium. No projection/composition map to 4DHH or Blockwave is established. No WWRD climbing-rope equivalence is asserted.

## 7. Formalization and disposition

This audit introduces no new theorem or geometric equivalence. The adjacent HsH codimension-two kernel work in issue #3337 was not treated as a formalization of this experiment.

Existing HsH formal infrastructure was checked: `FORMAL_VERIFICATION` uses Lean 4.34.0 / Mathlib v4.34.0 and `.github/workflows/lean-verification.yml` compiles the formal library on exact PR heads. Existing geometry PR #2727 formalizes a distinct conditional tangent-space incidence result, not porous-flow or normal-bundle response. No authorized existing branch or exact-head module for this measured-system comparison was identified. Local `lean`, `lake` and `elan` are absent; network access from the execution container is unavailable. No Lean build is claimed. No new branch, PR, dependency or tool was created.

**Disposition:** independent 2015 full-text experimental source recovered and read; source-grounded comparison with the 2026 plate experiment completed; measurement gaps and non-comparability identified; candidate measured-system literature strengthened; no numerical physical comparison, H(s)H map, P2 admission, paper advancement or BEDROCK promotion.

## 8. Next discriminating work

The next useful step is not to fit the two published curves together. Recover original run-level PIV/velocity data and calibration records for at least one campaign, then specify a common dimensional/nondimensional observable set and matched boundary descriptor. Until the data and fluid-property provenance are available, the cross-study relation remains qualitative and no physical parameter estimate is warranted.

**Status:** `FULL_TEXT_READ / DISTINCT_EXPERIMENTAL_CAMPAIGN / MEASURED_SYSTEM_CANDIDATE / RAW_DATA_NOT_ACQUIRED / CROSS_STUDY_NUMERICAL_COMPARISON_BLOCKED / NO_HSH_MAP / NO_PHYSICAL_PREDICTION / NO_THEORY_PROMOTION`.