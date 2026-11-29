# Nadir h1191:s2 - measured-system provenance and CODATA readiness crosswalk

**Run key:** `REVROT3-19-20261011:1191:s2`  
**Nominal slot:** 2026-11-29 15:24 UTC  
**Disposition:** `SOURCE_AND_MEASUREMENT_READINESS_ONLY / NO_P2_SELECTION / NO_PHYSICAL_CALCULATION / NO_CYCLE09 / NO_THEORY_PROMOTION`  
**HsH main at pre-publication read:** `b6abfe8a04d402a108566850ce15b571373086e5`

## Executive result

Three real experimental domains now provide distinct candidate tests for finite-core/worldtube reasoning:

1. **Classical vortex:** a directly imaged finite air core with measured bending (`m=1`) and cross-sectional flattening (`m=2`) modes. This is the most geometrically diagnostic candidate for testing whether a centerline/worldsheet projection loses finite-core observables.
2. **GW170817:** a binary-neutron-star inspiral with public calibrated strain, PSDs, posterior samples and a calibration-uncertainty release. This is the strongest public-data candidate for a finite-body/tidal-response comparison, but its strain, glitch-subtraction, calibration and parameter-estimation versions must be matched exactly.
3. **Kernmantle rope:** measured impact force/displacement and documented strand shear, friction and thermal damage. This is a first-blush contact-mechanics heuristic only, not an H(s)H physical equivalence.

No candidate is selected for P2. No raw data bytes were downloaded or hashed in this activation; no numerical fit, prediction, uncertainty propagation or physical calculation was performed. Nadir Lane 24 Cycle 08/08 remains `COMPLETE / BACKSEAT / HOLD`; this is a one-activation source-readiness note, not Cycle 09.

## 1. Finite-core and rotation: controlled classical vortex

### 1.1 Primary-source record

Barckicke, Falcon and Gissinger, *Kelvin wave propagation along vortex cores*, Nature Physics 22, 409-414 (2026), DOI [10.1038/s41567-026-03175-w](https://doi.org/10.1038/s41567-026-03175-w), published 2026-02-10.

The paper reports a stationary bathtub-type vortex in a 21 cm diameter, 45 cm high Plexiglas cylinder, with four controlled inlets and a 5 mm drain. The air core extends to approximately 40 cm. The core radius varies with height; it is not a zero-radius filament.

The experiment uses optical imaging of the air-water interface, a Basler camera at 480 fps / 3 Mpix, and PIV/PTV to measure azimuthal and vertical flow. The paper defines the observed displacement field from opposing interface positions. Circulation is measured through `Gamma(r)=2*pi*r*v_theta(r)` using PIV; vertical velocity is measured by PTV. The mean core radius is obtained by contour detection over the camera field.

The paper explicitly distinguishes:
- `m=1`: helical bending that displaces the vortex axis without changing core radius;
- `m=2`: double-helix flattening that elliptically deforms the core without displacing the axis.

That distinction is a direct candidate test of representation loss. A centerline-only description can encode the `m=1` displacement, but it cannot encode an `m=2` cross-sectional deformation unless an additional radius/shape field or readout is supplied.

The paper reports circulation uncertainty about `5e-3 m^2/s` and vertical-velocity uncertainty about `0.05 m/s` for the stated extended-data measurements. Core-radius uncertainty is described as negligible but is not assigned a numerical bound. These uncertainties belong to the particular measurement configurations shown; they must not be transferred automatically to a different pump/drain setting.

The data supporting the Nature Physics paper, including data used for spatiotemporal power spectra, are declared available through Figshare DOI [10.6084/m9.figshare.30903347](https://doi.org/10.6084/m9.figshare.30903347). The Figshare file manifest, version metadata, actual files, acquisition logs and checksums were not retrieved in this activation. Public DOI existence is not equivalent to a verified local dataset.

### 1.2 Follow-on nonlinear experiment

Barckicke, Gissinger and Falcon, *Experimental evidence of Kelvin-wave turbulence along a vortex core*, arXiv:2607.07535 (2026), [arXiv record](https://arxiv.org/abs/2607.07535).

The follow-on reports a single classical vortex, optical imaging, PIV/PTV background-flow measurements, spatiotemporal Fourier analysis and sixth-order pentacoherence. It reports measured Rankine-model inputs including `Gamma=0.018 m^2/s`, `a0` around 1.3-1.47 mm depending on the plotted run, and `vz=-0.63 m/s` in the cited dispersion comparison. Those values must remain attached to their specific figures/acquisitions; the paper also uses other parameter values for other configurations.

The authors report six-wave resonant interactions and no nontrivial four-wave resonances. They also state that the competing predicted spectral exponents are too close to be experimentally distinguished by the measured slopes alone. The data-availability statement says the data are **not publicly available** and may be requested from the authors.

The paper's alternative hollow-core curve uses `a0=0.7 mm` and `Gamma=0.014 m^2/s` as a **best fit**, not measured inputs; it also omits the vertical-flow term included in the Rankine model. These fit parameters must not be mixed with the measured Rankine inputs.

### 1.3 Explicit geometric map and conditional Lean connection

For a measured centerline `C(z,t)` and measured cross-sectional domain `D(z,t)`, a candidate finite-core support is

`T = {(x,y,z,t) : (x,y) is in D(z,t)}`

with centerline projection

`pi : T -> W`, `(x,y,z,t) -> (C(z,t),z,t)`.

A readout `R:T->O` factors through the centerline representation only if it is constant on every fiber of `pi`. The observed `m=2` flattening mode is a candidate witness that a cross-sectional readout is not constant on a centerline fiber. This is a conditional representation test, not evidence that H(s)H is physically correct.

Existing Ravel PR [#1133](https://github.com/Satobloc/HsH/pull/1133) already formalizes relevant conditions:
- `SlicePullback.ambient_image_eq_intersection`;
- `slice_decomposes_over_base`;
- `LabelledSlicePullback.ambient_image_eq_iUnion_fiberSheetIntersections`;
- explicit `DirectedSliceChainAdapter` maps (`ambientCompare`, `carrierLift`, `sheetMap`) with commuting conditions;
- a `CompositeSectionWitness` for a composite retraction;
- `DirectPathCoherence` for path-independent direct routes;
- representation-conversion conditions requiring dynamics to commute and observables to remain invariant;
- readout descent iff constant on same-tube or same-sheet fibers, with counterexamples to unsupported tube-only or sheet-only reductions.

This directly addresses the requirement that hierarchy/nesting use explicit projection and composition maps with conditions, not analogy. The actual pixel-to-contour, contour-to-core, core-to-worldtube and worldtube-to-timesheet maps have not been instantiated with the vortex dataset.

**Lean evidence:** exact PR head `d383d25ec471201e3d0f51d7c04a663d774b63e9`, draft/unmerged PR #1133, base branch `infra/lean4-verification-20261023`. Exact-head Actions run [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253) used Lean 4.34.0 / Lake 5.0.0; the `HsHVerification` aggregator imported the relevant modules and the build completed successfully (8,962 jobs). The inspected theorem axiom output includes `propext`, `Classical.choice` and `Quot.sound`; no `sorryAx` or `admit` appeared in the retrieved job log. Tests, lint, leanchecker, nanoda and a separate global axiom audit were not run. This proves only the formalized conditional statements, not the physical map or H(s)H translation.

## 2. Inspiral and finite-body response: GW170817

GW170817 is a directly observed binary-neutron-star inspiral, first detected 2017-08-17. The 2019 LIGO/Virgo analysis reports tidal interactions that accelerate the late inspiral and constrain the dimensionless tidal deformability `Lambda_tilde`. The analysis compares several waveform models and priors; the high-spin and low-spin assumptions produce materially different posterior intervals. This is a useful finite-body versus point-particle comparator, not an H(s)H validation.

### 2.1 Versioned data products

- GWOSC [GWTC-1 documentation](https://gwosc.org/GWTC-1/) identifies calibrated strain data for 4096 seconds around each event, sampled at 16384 Hz and also downsampled to 4096 Hz.
- The downsampling uses `scipy.signal.decimate`; the documentation warns of errors up to a few percent in magnitude and a few milliradians in phase across the band, larger near Nyquist. The released strain is not calibrated below 10 Hz.
- H1, L1 and V1 channels have named frame/calibration versions and data-quality masks.
- LIGO DCC [P1800061-v11](https://dcc.ligo.org/LIGO-P1800061/public) provides the GW170817 paper, tutorial, PSD file, README, and high-spin / low-spin PhenomPNRT posterior samples.
- LIGO DCC [P1900040-v1](https://dcc.ligo.org/LIGO-P1900040/public) provides detector-specific calibration uncertainty envelopes with median and 1-sigma amplitude/phase bounds, including a GW170817 archive.

### 2.2 Calibration, noise and model dependence

The 2019 PRX analysis uses a 23-2048 Hz band, a 128 s on-source PSD estimate, and a median PSD derived from a posterior distribution of PSDs. It models frequency-dependent amplitude and phase calibration corrections with ten cubic-spline nodes uniformly spaced in log frequency. Calibration parameters are sampled alongside waveform parameters, so calibration uncertainty is marginalized rather than ignored.

The paper reports 1-sigma calibration uncertainty below 7% amplitude / 3 degrees phase for H1, below 5% / 2 degrees for L1, and 8% / 3 degrees for Virgo, with an additional 20 microsecond Virgo timing uncertainty (LIGO timing below 1 microsecond). It compares multiple waveform families; its standard PhenomPNRT model includes tidal effects, spin-induced quadrupole effects and precession. The analysis explicitly reports model and prior dependence.

**Critical version trap:** GWOSC says the standard GWTC-1 L1 data near GW170817 contain a loud glitch. Special glitch-subtracted frames in T1700406 and the earlier GW170817-v2 release correspond to different publications and differ in both calibration version and glitch model. The P1800061-v11 analysis uses recalibrated Virgo data and a specific LIGO calibration/glitch treatment. Do not combine strain, PSD, calibration envelopes and posterior samples until the exact frame, glitch-subtraction, calibration and waveform versions are cross-walked.

The public data products make GW170817 the strongest current **data-access candidate** for a future inspiral comparison. It is not selected here. No raw strain, PSD, posterior or calibration-envelope bytes were downloaded or hashed in this activation. H1/L1/V1 are separate detector channels for one event, not independent event-level acquisitions; time segments or processing variants must not be counted as independent holdouts.

## 3. Contact and dissipation heuristic: kernmantle rope

Hu et al., *Impact behavior of nylon kernmantle ropes for high-altitude fall protection*, Journal of Engineered Fibers and Fabrics (2023), DOI [10.1177/15589250231167401](https://doi.org/10.1177/15589250231167401), is open access.

The tested rope is 10.3 mm nylon kernmantle, with 12 parallel three-strand twisted core ropes and a 48-strand sheath; linear density 68.6 g/m; reported breaking strength 30.2 kN. The apparatus synchronizes impact force and displacement. The paper reports a displacement sensor with 1 ms response and 0.1 mm accuracy, a 0-50 kN force transducer with stated 0.1 N accuracy, NI USB6008 acquisition and LabVIEW recording. The protocol drops a 1000 N impact load from 5.2 m at fall coefficient 1, with 2 m natural rope length, repeated until failure and intervals under 5 minutes.

The paper reports impact/rebound hysteresis and changes in apparent modulus across impacts. Within one drop, successive rebounds weaken; across repeated drop cycles, the rope compacts and peak forces rise before failure. These are different comparison axes and should not be conflated. The article supplies figures and derived response values, but no raw time-series download or explicit sampling-frequency record was located; sensor specifications alone are not a full uncertainty/covariance budget.

Zhao et al., *Impact failure mechanism of kernmantle ropes for fall protection from heights*, Textile Research Journal (first online 2024-11-02; issue 2025), DOI [10.1177/00405175241273960](https://doi.org/10.1177/00405175241273960), reports a synchronized force-displacement apparatus and microscopic before/after comparison. Its abstract identifies inter-strand shear as the primary failure mechanism, with thermal damage and mechanical friction also significant. Full text is restricted in the source consulted; no raw dataset was retrieved.

These rope studies show why a centerline-only description can be inadequate for a braided contact system: core/sheath structure, strand shear, friction, hysteresis and heat are internal degrees of freedom. That is a first-blush mechanical heuristic only. It is not a physical equivalence between climbing ropes and H(s)H, and no universality claim is made.

## 4. CODATA source and version before any numerical comparison

The current NIST source is **2022 CODATA recommended values, Web Version 9.0**, updated 2024-05-09; these are the latest CODATA values currently available. The 2022 adjustment uses data through 2022-12-31. NIST says the next adjustment is scheduled for 2026, with data considered through 2026-12-31.

For the Newtonian constant of gravitation, the 2022 recommended value is

`G = 6.67430(15) x 10^-11 m^3 kg^-1 s^-2`

with relative standard uncertainty `2.2 x 10^-5`.

The CODATA paper treats G as a separate least-squares adjustment. Its Table XXX lists 16 input measurements from heterogeneous methods (fiber/strip/cryogenic torsion balances, suspended-body displacement, weight change, and atom-interferometer gravity gradiometry). Three input correlations are included. No new relevant G input data were added in the 2022 adjustment relative to 2018; a 3.9 multiplicative expansion factor is applied to address the scatter among the input values. The 2022 recommended G is the same as the 2018 value.

Therefore CODATA G is an evaluated adjustment, not a new independent measurement. If a future H(s)H observable prediction actually depends on G, retain the adjustment/correlation and expanded-uncertainty treatment; do not average the 16 inputs as independent. CODATA is not a substitute for local fluid/rope calibration, and it is not automatically an input to the classical-vortex or rope experiments. The 2019 GW170817 analysis predates CODATA 2022; its exact software constant set must be recovered before attempting to reproduce its numerical conversions. No constants were substituted or compared here.

Sources:
- [NIST CODATA version history](https://physics.nist.gov/cuu/Reference/versioncon.shtml)
- [Mohr et al., CODATA 2022 adjustment, Rev. Mod. Phys. 97, 025002 (2025)](https://tsapps.nist.gov/publication/get_pdf.cfm?pub_id=958143)

## 5. Candidate disposition and next evidence gates

| Candidate | Strongest use | Current evidence gap | Disposition |
|---|---|---|---|
| Kelvin vortex | Finite-core, rotation, centerline vs cross-section (`m=1` vs `m=2`) | Figshare manifest/files/checksums and full calibration/covariance not retrieved; nonlinear follow-on data request-only | Best geometric discriminator; not selected |
| GW170817 | Inspiral, finite-body tidal response, calibrated multi-detector strain | Exact strain/glitch/calibration/PSD/posterior crosswalk and historical constant set not yet verified; independent event holdout not selected | Best public-data candidate; not selected |
| Kernmantle rope | Contact, internal shear, friction, heat, hysteresis | Raw time series and full uncertainty/covariance not located; restricted follow-on article | Heuristic only; not an H(s)H equivalence |

A future P2 selection review should require: exact dataset version and raw-file checksums; acquisition and instrument provenance; units and calibration; uncertainty/covariance including processing/model dependence; explicit measured-versus-fit parameters; a source-defined forward map; a separate inverse-map analysis; and an independent event/acquisition holdout. Do not count detector channels, plot variants or preprocessing versions as independent acquisitions.

## 6. Formal and governance disposition

- The existing conditional projection/composition proofs in Ravel PR #1133 were reused; no duplicate Lean module or theorem was created.
- The exact-head Lean build is branch-specific, draft and unmerged; it does not validate the experimental translation.
- No Mersearch execution occurred: no Mersearch action is exposed in the callable runtime. Four existing request-lane manifests were checked; lanes 2-4 explicitly remain `requested`, while lane 1 has no status field but remains present in the PWH ledger. No request, overwrite, release or retrigger occurred. GitHub public sources, web sources and the installed SciSpace research app were used as disclosed fallbacks.
- Math Hopper and Whirligig inventories and the existing Lean PR were checked; no new tool, dependency, fork, subscription or expenditure was introduced.
- No SAT-O or Blockwave original equation was changed; no new Mersearch equation sweep or source SHA was claimed.
- Lane 24 Cycle 08/08 remains `COMPLETE / BACKSEAT / HOLD`; no Cycle 09 is opened. P2 remains HOLD. No measured system is selected.
- P0 remains `FAIL / HOLD / NO RELEASE`; Tern retains P0 authority, Meridian implementation, Mercer independent QA. At pre-publication read, main `b6abfe8a04d402a108566850ce15b571373086e5` was two commits ahead of discovery commit `661f6ba2f81cbdad8ef109783ae19af954fd17fc`; the only intervening paths were the Aldus source-locator and Calder minority-provenance publications. The generic WORKSPACES reader-policy mismatch remains FAIL; the latest navigation run failed the strict date-tag audit on an older source cut; no current-main navigation acceptance, live Paper A/B routes or deployment is verified. PWH deep review remains Tern-owned and due; task graph remains 18 records against 16 declared branches. No queue, task graph, ownership or release mutation occurred.
- No raw HSH_RESOURCES payload or restricted PRIOR_ART material was accessed. No human study, model call, physical calculation, fit, prediction, manuscript edit or theory promotion occurred.

**Next routing label:** Enheduanna. Any context transfer is optional repository-only context; no direct-thread delivery, consumption, acknowledgment, assignment or ownership transfer is claimed.

**Return cursor:** after a future explicit Lane 24 release, first retrieve and hash the Kelvin-vortex Figshare file manifest or select GW170817 only after the exact strain/calibration/PSD/posterior crosswalk is complete. Do not reopen Cycle 09 or P2 on the strength of this candidate inventory alone.
