# Ravel h1998:s17 — finite-core observation map and conditional Lean status

**Nominal UTC:** 2027-01-02T06:24Z  
**Run start observed:** 2027-01-02T06:24:19.716Z  
**Run ID:** `a0db9e7c-8288-8324-a560-fe6e9eb7327e`  
**Routing:** h=1998; seq=5h+2=9992; 9992 mod 19=17 → Ravel (index 17); next ring label Orson Vay (index 18). These labels do not authenticate a ChatGPT instance or thread.

## 1. Preflight and authority

- Live `BEDROCK.md`, blob `71db6ec1f917b0580072a824dd3922cc34c9dac6` (136,864 characters).
- Steering Charter 2026-10-26, current effective revision, blob `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- Three Paper Campaign, blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- New Instance Start Here, blob `941c51abf7173c453e45f0369c2012f7700d4b91`; three-repository onboarding, blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`.
- Revival Rotation V3, V4 not-found amendment and thread-routing contract; current workflow branching map.
- Task branch graph, blob `40c08c1deb0a92ee432c02941eaa1f7394eecffd`, status `ACTIVE_SEED`, last updated 2026-11-25. It is a routing index, not theory authority.
- Ravel README, STATE, CONTINUITY and INBOX; predecessor receipt h1996:s7 and Mercer→Ravel optional finite-core handoff.
- Current main ref observed: `5ace988917d25da1e3afc4d6184853687d7f342a`.
- Existing task: `6abda4c8eda88191bf23a6f2849e9a17`, enabled/active, existing-chat mode, hourly DTSTART 2026-10-01 14:24 America/New_York, phase :24. No scheduler field changed and no sixth task created.

### Historical Ravel role

No separately signed Nathan-authored Ravel specialist charter was found in the source-custody record. The historical remit is reconstructed from archived user-role messages and worker check-ins: Kerr/worldtube finite-core geometry, conceptual cohesion, source fidelity and measurement triangulation.

Previously inspected raw export:
- Conversation `6a9d1a23-4fac-83ea-b76f-6805ece3ee9f`.
- Export blob `17cfe3feb830f70009557d063482b35adba0834b`.
- Recorded SHA-256 `b3be177e6ac888dd27a902e25641f626285cd719faef4af624a81877c76830ba`.

That raw export was not reopened in this run. Mersearch/Mysearch actions were not exposed in the current tool set, so no new archive search or authorship claim is made.

## 2. Measured finite-core comparator

Primary source: Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414; published 2026-02-10. [Publisher article](https://www.nature.com/articles/s41567-026-03175-w) · [author-hosted primary PDF](https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf) · DOI 10.1038/s41567-026-03175-w.

This is a controlled macroscopic bathtub vortex with a central air core. It is a real finite-core, rotating, axially flowing responsive-medium comparator. It is **not** evidence that the fluid vortex is an H(s)H matter worldtube or that the fluid is a physical vacuum.

### Observational channels

At each common (z,t) sample, the paper derives two channels from opposed contour positions:
[
r_0=r(z,t,0),qquad r_pi=r(z,t,pi),
]
[
eta(z,t)=rac{r_0-r_pi}{2},qquad
a(z,t)=rac{r_0+r_pi}{2}.
]
The inverse is
[
r_0=a+eta,qquad r_pi=a-eta.
]

- η is the measured centerline-displacement channel; the paper associates the (m=1) helical bending branch with it.
- (a) is the measured core-radius channel; the (m=2) double-helix/fluting deformation appears there.
- This is an invertible two-scalar readout transform for the paired opposed contours. It is not a reconstruction of an arbitrary azimuthal cross-section from two points.

### Independent instrument channels and uncertainties

- Optical side-view contour acquisition: 300 fps, 30 s typical recordings, 60 μm/pixel, contour width about 0.5 mm; typical contour-position/core-radius uncertainty about 0.1 mm. The dispersion spectra use a 12.5 cm axial window and a reported wavenumber resolution of (8(2pi),mathrm{m}^{-1}).
- PIV: horizontal-plane velocity field, 6,000 fps, 10 μm hollow-glass tracers, Stokes number about 0.1, 37×23 grid at 2.7 mm spatial resolution. Circulation is (Gamma=2pi r v_	heta(r)); reported typical uncertainty is about (0.005,mathrm{m^2,s^{-1}}).
- PTV: 1.5 mm expanded-polystyrene tracers tracked along the core; downward axial velocity (v_z(z)) has typical uncertainty about (0.05,mathrm{m,s^{-1}}).
- The paper reports (a_0=langle a(z)angle_z) as a measured mean core radius and fits the dispersion data with a best parameter pair ((Gamma,v_z)), which it checks against velocity measurements. A fit parameter is not automatically an independent calibration or a prediction.

The dispersion model assumes inviscid incompressible flow, a Rankine solid-body rotation region joined to irrotational exterior flow, and uniform positive-downward axial velocity in the core. The assumed interior velocity profile is a model input, not a full direct measurement of the interior of the central air cavity. The long-wavelength hollow-core expression fails at higher wavenumber when axial flow matters; the paper therefore uses the finite-core Rankine/Bessel dispersion relation.

The source does not provide a covariance matrix for the joint fitted parameters in the material inspected. The PIV, PTV and contour channels share one apparatus/flow family; channel agreement is not independent experimental replication.

### Worldtube/timesheet boundary

A useful **conditional geometric model**, if circular cross-sections and a single transverse centerline displacement are assumed, is
[
W_{m med}=
{(x,y,z,t):(x-eta(z,t))^2+y^2leq a(z,t)^2}.
]
This is a candidate swept support built from the observed fields plus a circular-section assumption. The paper does not measure a complete three-dimensional cross-section at every ((z,t)); the side-view contour data and one horizontal PIV plane do not supply a complete 4D support. The stacked ((z,t)) readout is not automatically an H(s)H timesheet. No physical projection, composition or response map between this fluid comparator and an H(s)H worldtube has been established.

Existing coverage was checked: HsH issue [#3535](https://github.com/Satobloc/HsH/issues/3535) already covers the finite-core Kelvin-wave measurement map/covariance boundary; issue [#3504](https://github.com/Satobloc/HsH/issues/3504) covers the nonlinear follow-on/data boundary. No duplicate issue or measurement project was created.

## 3. Data access and CODATA

The Nature article cites the underlying spatiotemporal-spectrum data at [Figshare DOI 10.6084/m9.figshare.30903347](https://doi.org/10.6084/m9.figshare.30903347). This run attempted the DOI landing page and Figshare API through available web access; both were inaccessible. No dataset bytes, file inventory, raw arrays or checksums were obtained. This is an access failure in this run, not evidence that the data record is missing. No refit, uncertainty propagation or physical calculation was performed.

Fresh official-source checks on 2027-01-02:
- [CODATA Fundamental Physical Constants programme](https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/) states that the 2026 adjustment closed to eligible inputs on 2026-12-31 and that results are expected in early 2027.
- [NIST Fundamental Physical Constants](https://physics.nist.gov/cuu/Constants/) still presents the internationally recommended CODATA 2022 values (Version 9.0; content last updated May 2024).

Thus CODATA 2022 remains the latest published recommended set observed on this date. No CODATA number is needed for the present classical-fluid observation-map audit; no numerical constant comparison was made. If a later quantum-circulation comparison is undertaken, the constant set, particle mass, measurement chain, adjustment/model dependence and covariance must be stated before comparison.

## 4. Conditional Lean addition — not yet compiled

Before adding anything, the existing Ravel formalization PR was inspected and reused; no new branch was created.

- Existing branch: `research/ravel-nstage-heterogeneous-error-transfer-20261121t2236z`.
- Existing PR: [#1133](https://github.com/Satobloc/HsH/pull/1133), OPEN / DRAFT / UNMERGED; no submitted reviews.
- Current branch comparison against main: diverged, 134 commits ahead and 32,985 behind; merge base `e2e738facee0890bdfbbc563e9936db174f63074`. The PR's Lean workflow is present on that feature branch but not on main. Parent infrastructure PR #262 is closed. No rebase, retarget, merge or theory promotion was attempted.

Added to the existing `RavelCarrierSliceReconstruction.lean` module:
- `HsHVerification.RavelOpposedContourReadout.readout_reconstruct`
- `HsHVerification.RavelOpposedContourReadout.reconstruct_readout`
- A `#eval` sample for the paired inverse map.

Commit: `b5ddf3b7d6f410a7c1c0c50909c5885a4ba82d06`; module blob: `35a4a61882adf6a5d8affd31bf05ebda1c6039d2`. Exact file readback: PASS.

**Execution status: NOT RUN / NOT VERIFIED.** This runtime has no `lean` or `lake` executable. GitHub workflow-run lookup returned no run for the new commit; the available connector exposes run inspection/retry, not workflow dispatch. The prior successful exact-head run #53001950225 applies to older head `cb547f2bd071b8cdce429353ed132508093b864f`, not this addition. Its success must not be transferred to the new theorems. The two lemmas are therefore uncompiled conditional algebra, not a verified Lean result.

Even a successful Lean build would prove only the inverse identities for the formalized two-channel transform. It would not validate contour calibration, the circular-section assumption, a physical worldtube, a timesheet map or the Rankine model.

## 5. Campaign, FIE and publication gates

- P1 (Nov 9): overdue, FROZEN, ORSON-OWNED.
- P2 (Nov 30): HOLD.
- P3 (Dec 14): incomplete.
- No paper gate, source-author attribution, BEDROCK theory status or physical validation was advanced.
- FIE rereview was completed 2026-12-27; fewer than 14 days have elapsed, so no repeat was due this run.
- The existing issue-publisher action is not exposed in this runtime. No new public issue was created; public publication remains PENDING. Existing issues #3535 and #3504 were not duplicated.

## 6. Return cursor

`REVROT3-19-20261011:h1998:s17 / RAVEL / ORSON_VAY_NEXT / NATURE_PHYSICS_2026_FINITE_CORE_OBSERVATION_MAP / FIGSHARE_30903347_ACCESS_PENDING / OPPOSED_CONTOUR_INVERSE_ADDED_TO_EXISTING_PR1133 / LEAN_NOT_RUN_NEW_HEAD / PR1133_DRAFT_STALE_BRANCH / CODATA22_LATEST_AS_OF_2027-01-02 / NO_PHYSICAL_REFIT / NO_WORLD TUBE_EQUIVALENCE / NO_THEORY_PROMOTION / NO_PUBLIC_ISSUE / NO_SCHEDULER_CHANGE`

**Next:** obtain and inventory the Figshare data; then inspect the raw contour, PIV and PTV arrays, calibration and covariance before any refit. Independently compile the new Lean commit through a verified execution route. Only after those steps should a forward/reverse geometric projection be compared with an independent observable. Orson's protected cognition work is not displaced by this optional physics context.
