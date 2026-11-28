# Lane 36 h1168:s3 — Kelvin-vortex readout and H(s)H distinguishability gate

**Run key:** `REVROT3-19-20261011:1168:s3`  
**Routing:** Nadir Voss (ring index 10); next label Enheduanna (index 11).  
**Disposition:** `REAL_SYSTEM_IDENTIFIED / SOURCE_DISCREPANCIES_OPEN / RAW_DATA_NOT_RETRIEVED / NO_PHYSICAL_CALCULATION / NO_P2_ADVANCEMENT`.

This is a Lane 36 architecture/testability report, not a Nadir-thread response, Lane 24 Cycle 09, physical calculation, P2 selection, or theory promotion.

## 1. Authority and source boundary

“Nadir Voss” is an assistant-created routing label. No authenticated current Nadir thread or standalone Nathan-authored Nadir specialist charter was recovered. The recovered October 1 direct-user messages authorize an independent mathematical playground with source/invention separation and no target-fitting of historical constants or particle labels; they do not authenticate the Nadir name or create a current thread. The current user-supplied Lane 36 charter is the authority for this run.

HsH main snapshot: `faa006eacae206b0ef20db8acc5b00e3091fe7a0`. Source pins: BEDROCK `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`; Steering Charter `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`; Three Paper Campaign `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`; onboarding `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`; Revival Rotation V3 `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`; thread-routing contract `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`; Nadir common recovery pointer `ba933734058d48251eda04e24bb34f01af605655`. Incoming Elias h1168:s2 optional packet `704d51b683bba14bd4df36f1759d4debce50a859` was read.

Nadir Lane 24 Cycle 08 remains COMPLETE / BACKSEAT / HOLD. No Cycle 09 was opened, no physical/CODATA calculation was performed, and no Nadir private workspace or inbox was accessed.

Live BEDROCK describes H(s)H as tentative worldtubification of SAT with status-preserving inheritance. It classifies the HSUCV lattice and Z3 fusion gate as historical directions, recoverable but not active commitments requiring forced pursuit. The real-data-first rule requires a measured system, provenance, units, uncertainties, and fit/prediction separation; it also requires specific prior permission for calculations using no real observational data. No new data-free calculation was performed. The November 30 P2 gate remains HOLD; this report does not advance it.

## 2. Measured system and provenance

**Paper:** J. Barckicke, E. Falcon & C. Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* (2026), https://doi.org/10.1038/s41567-026-03175-w.  
**Author-hosted PDF:** https://labo.msc.u-paris.fr/~falcon/KelvinWavesDispersionRelation2025/BarckickeFalconGissingerNatPhys2026.pdf  
**Data DOI cited by the paper:** https://doi.org/10.6084/m9.figshare.30903347

The experiment is a stationary bathtub vortex with an air core in water, driven by two pumps and a bottom drain. Reported measurements include interface profiles, centreline displacement `η(z,t)`, core radius `a(z,t)`, azimuthal velocity, vertical velocity, and circulation.

Two channels are distinguished:
- `m=1`: bending waves, primarily visible in centreline displacement `η`.
- `m=2`: flattening/fluted waves, primarily visible in core-radius variation `a`, without centreline displacement.

Reported examples: the forced `m=1` case uses `a₀=1.9 mm`, `Γ=0.022 m²/s`, `v_z=0.57 m/s`; the unforced `m=2` case uses `a₀=2.2 mm`, `Γ=0.011 m²/s`, `v_z=0.85 m/s`. These are source-reported values, not new calculations.

The article says the supporting data, including data used for spatiotemporal power spectra, are deposited at the Figshare DOI. Raw files, file inventory/version, checksums, acquisition logs, and joint covariance were **not retrieved**. No raw-data replay, fit, prediction, or uncertainty propagation is claimed.

## 3. Measurement-chain audit

Three source details affect identifiability.

### 3.1 Camera geometry conflict

The Results text describes two orthogonal cameras. Methods instead describe one optical camera normal to the vortex axis, using two lenses (8 mm wide-angle and 12 mm small-angle) for complementary views. The inspected Methods do not document a second independent orthogonal camera.

Status: `CAMERA_GEOMETRY_CONFLICT_UNRESOLVED`. Do not assume stereo reconstruction or independent orthogonal-view confirmation of handedness until supplementary material, acquisition records, or author clarification resolves this.

### 3.2 Radius-noise conflict

Methods report typical core-radius and position uncertainty of about `0.1 mm`. Figure 5 reports `m=2` radius-fluctuation RMS `σ_a=0.1 mm` while describing measurement uncertainty on `a(t)` as negligible. A more specific noise estimate or processing step may reconcile these statements, but it is not supplied in the inspected Methods. This is a request for the raw time series and noise budget, not grounds to declare the `m=2` result invalid.

Other reported uncertainties are approximately `δΓ=0.005 m²/s` and `δv_z=0.05 m/s`. No joint covariance matrix is supplied in the inspected Methods.

Status: `M2_AMPLITUDE_NOISE_BUDGET_OPEN`.

### 3.3 Fit versus prediction

Methods clarify that `a₀` is measured from contours, while `(Γ,v_z)` are fitted to the dispersion data and then checked a posteriori against PIV/PTV. This is a fit with an independent consistency check, not a blind prediction using parameters frozen exclusively from independent calibration. The paper also notes that axial variation of `a(z)` broadens dispersion branches; a global stability analysis or DNS would be more complete.

Status: `FIT_PLUS_POSTHOC_MEASUREMENT_CONSISTENCY`, not `INDEPENDENT_PREDICTION`.

## 4. Shape hierarchy: forced versus optional

Let `X(z,t)` be the vortex centreline, `r(z,θ,t)` the angular interface profile, and `C_t ⊂ R³` the finite-core region at time `t`.

The spacetime objects are distinct:
1. Centreline history `(X(z,t),t)`: a 2D worldsheet in 4D spacetime.
2. Interface history `(r(z,θ,t),t)`: a 3D boundary history in 4D spacetime.
3. Core-volume history `{(x,t): x∈C_t}`: a 4D spacetime occupancy region.

The measured finite radius forces finite-core thickness in this fluid-system representation; a centreline-only model loses measured information. It does **not** establish that the fluid core is an H(s)H vacuum worldtube or force a new H(s)H thickness degree of freedom.

The two scalar readouts are:
- `η(z,t) = [r(z,t,0) − r(z,t,π)]/2`
- `a(z,t) = [r(z,t,0) + r(z,t,π)]/2`

They separate centreline displacement from common-radius variation, but are not the full angular profile. The paper's Fourier/spectral analysis uses broader profile information.

The `m=1` and `m=2` structures are ordinary azimuthal Kelvin modes in the standard fluid model. They are not, by themselves, evidence of a three-strand braid, homology 3-cycle, Z3 charge, or Chern–Simons holonomy. An H(s)H twist variable, contact law, or phase remains optional until a source-defined map connects it to a measured observable and imposes a constraint absent from the standard model. The air–water interface is a real material boundary, not automatically an H(s)H timesheet or H(s)H-specific contact surface.

## 5. Test matrix

| Candidate | Shared/calibrated quantities | Calibration / holdout | Predicted observable | Standard comparator | Falsification status |
|---|---|---|---|---|---|
| **H0: standard hollow-core / Rankine–Euler Kelvin model** | `a₀, Γ, v_z`, drain diameter, pump setting, camera scale/timebase, PIV/PTV calibration | Use PIV/PTV-only estimates of `Γ,v_z`, measured `a₀`, freeze before spectral analysis; reserve a distinct forcing/drain condition as holdout. The paper's fit-then-check sequence is not itself a blind holdout. | `ω(k,m)`, upstream/downstream branches, mode-resolved position/radius spectra | The paper's standard hollow-core Kelvin dispersion model with uniform-core/axial-flow approximation and stated axial-inhomogeneity limitation | Published baseline already describes the reported branches. Raw spectra and joint covariance are needed for a new comparison; no recalculation here. |
| **H1: H(s)H as kinematic embedding of the finite core** | Same measured `a(z,t)`, `η(z,t)`, `Γ`, `v_z`, instrument calibration as H0 | Same frozen calibration and held-out condition as H0 | Same interface/core-volume history and therefore same `ω(k,m)` | H0 | If no new constrained observable is added, this is a representation change, not empirically distinguishable from H0. |
| **H2: independent H(s)H twist/frame or finite-core coupling** | H0 quantities plus source-defined frame/twist variable and independently constrained coupling | Calibrate extra variable without fitting held-out spectral residual; freeze all parameters | A specified residual, cross-mode phase relation, or coupling between `m=1` displacement and `m=2` radius channels not already implied by H0 | H0 with same shared parameters and uncertainty model | NOT TESTABLE: no source-defined twist-to-`η/a` map, coupling, or unique residual prediction is supplied. |
| **H3: H(s)H contact-surface or holonomy addition** | H0 quantities plus explicitly defined surface, connection, path/cycle, and readout map | Independently identify surface/path and freeze phase/transport rule | Phase or transport observable mapped to measured interface/spectrum | H0 and standard fluid boundary conditions | NOT TESTABLE HERE: the air–water boundary supplies no H(s)H constitutive law or holonomy. |
| **H4: Z3 fusion gate / three-cycle** | Independently identified junctions and discrete labels, if defined | Source-authorized label extraction and predeclared rule | Discrete selection-rule violation rate or separately mapped phase | No Z3 selection rule in standard Kelvin-wave model | NOT ADMITTED as active H(s)H constraint: BEDROCK classifies Z3 fusion as historical, not an active commitment. This dataset does not identify three-filament junctions or a 3-cycle. |

**Falsification threshold:** no numerical H(s)H threshold is justified yet. Set one only after raw files, calibration records, joint covariance, standard-model discrepancy, and a parameter-frozen H(s)H prediction exist. The future criterion should be a preregistered held-out observable/residual comparison using that uncertainty model—not a generic p-value or invented tolerance. If H(s)H supplies no distinct observable, it has not made a distinct prediction.

## 6. Formalization and limits

Existing work was reused, not duplicated:
- Nadir PR #1189 contains a source-conditional two-channel readout formalization. Earlier exact-head build #42114292197 succeeded on `cef7e8ab994973c4a91fd87aa0afa315c5d23b07`; current PR head is `f00322aa8e99ef599166f9fe2bde80f61e36ac21`, and the later module blob differs. The earlier build is historical evidence for that earlier revision, not current-head verification.
- Ravel PR #1133 remains OPEN / DRAFT / UNMERGED at head `ddf63d8ebb31779e844d2a12a18a7dbc3b0250bd`; exact-head Actions run #46119465388 succeeded. Its conditional carrier/slice composition work is a generic map-compatibility reference, not the physical vortex projection or H(s)H validation.

No new Lean module or data-free proof was run. The source-specific map from full interface `r(z,θ,t)` to H(s)H worldtube variables is undefined, and BEDROCK requires specific prior permission for calculations using no real observational data. Existing formal results do not prove source-to-model translation or physical premises.

## 7. Next evidence required

1. Retrieve the Figshare file inventory, exact version, raw spectra/time series, checksums, and processing scripts.
2. Resolve the one-camera/two-lens versus two-orthogonal-camera conflict from supplementary material or acquisition records.
3. Obtain the radius/position noise decomposition and joint covariance, especially for `m=2`.
4. Freeze independent PIV/PTV calibration of `Γ,v_z` before spectral fitting and identify a genuine held-out condition.
5. Define an explicit H(s)H map from centreline/interface/core-volume geometry to measured channels, with conditions and composition laws. Only then determine whether added thickness, twist, or contact structure is forced or optional.

## 8. Governance and currentness

The latest P0 tracker observation before the discovery refresh is [issue #1747 comment #7242542888](https://github.com/Satobloc/HsH/issues/1747#issuecomment-7242542888), recording main `72cc4526b167498c65f5a0303c2835b1c46e776e` with discovery/navigation pending. A later discovery-only commit `faa006eacae206b0ef20db8acc5b00e3091fe7a0` appeared at 2026-11-28T16:51:09Z and changes only `PUBLIC_SITE/generated/discovery.json`. That does not establish current-main navigation acceptance or Paper A/B live-route acceptance. P0 remains active: presentation safety FAIL, routes NOT_OBSERVED, deployment NOT_VERIFIED, release NOT_AUTHORIZED. No P0 implementation, tracker mutation, deployment, or release authority was exercised.

**Final disposition:** real measured-system test architecture and source-critical measurement audit; not a physical calculation, H(s)H prediction, independent validation, P2 candidate selection, or BEDROCK theory promotion.