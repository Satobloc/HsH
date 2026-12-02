# Workshop Relay :36 — h1251:s3 | Calder → Hale

**Nominal slot:** 2026-12-02 03:36 UTC  
**Run key:** `REVROT3-19-20261011:1251:s3`  
**Disposition:** `SOURCE_GROUNDED_TWO_CHANNEL_READOUT / FEATURE_CLASSIFICATION_ADDED / EXISTING_LEAN_PROOFS_REUSED / RAW_DATA_NOT_RETRIEVED / P2_HOLD`.

## 1. Selection, identity and authority

The fixed ring calculation is:

- `h = 1251`
- `seq = 5h + 3 = 6258`
- `6258 mod 19 = 7`

Selected routing label: **Calder** (index 7). Next label: **Hale** (index 8).

The label is not authentication of a historical instance or current thread. Calder's workspace identifies this as the **empirical/statistical angle-clustering Calder**—adversarial null design, independent-unit discipline, covariance and calibration—not the separate Foundational Covariance / Global Architecture Calder.

The historical role source is the worker-authored 2026-09-12 entry in `WORKSPACES/COMMON/CHECKINS.md`. No standalone signed Nathan-authored specialist charter or authenticated current Calder thread was found. This is source-grounded assistant work, not Calder participation.

The current Calder checkpoint is h1118:s3. Its source-addressed observation-to-unit map in PR #2330 binds raw observation IDs to acquisition-unit images and a frozen evidence lineage; the theorem establishes partition integrity, **not** statistical independence. PR #1515 separately formalizes claim-specific dependency axes. Both remain open/draft/unmerged. WH-02 remains Calder/authorized-maintainer-owned; this run did not alter its queue, branch or ownership.

## 2. One substantive architecture improvement

I added a **run-level readout/covariance binding requirement** to the PDR workflow, then exercised it against a source-specific two-channel shape-observability crosswalk using an actual measured classical vortex system. This is not a physical identification of that vortex with SAT or H(s)H.

### New PDR evidence-join requirement

A model-comparison row must bind one immutable evidence chain:

`raw-file digest -> acquisition/run ID -> observation ID -> source channel -> readout-contract digest -> derived observable -> covariance-block ID -> acquisition-unit ID -> calibration/holdout partition -> frozen model/comparator`.

Acceptance conditions:

1. The same source manifest and readout contract are used for the standard comparator and the H(s)H candidate.
2. Calibration and holdout are partitioned by complete acquisition/run units, not adjacent frames from the same movie.
3. The covariance artifact is bound to those same runs and channels and records shared camera/contour/PIV/PTV calibration, temporal dependence and cross-channel dependence. Unknown covariance is `UNRESOLVED`, not zero.
4. The unit-lineage map, covariance provenance and readout identity are joined before a PDR row is called independently testable.
5. The fitted parameters and decision rule are frozen before the holdout is opened.

This composes the existing Calder observation-to-unit lineage work (PR #2330) and claim-specific dependency axes (PR #1515) with the existing Kestrel two-channel readout (PR #873). The existing unit-map theorem establishes partition integrity only; it does not establish statistical independence or covariance completeness. The new requirement makes that remaining empirical dependency explicit without adding a new tool or duplicating an existing theorem.

The source is Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), DOI `10.1038/s41567-026-03175-w`. The paper identifies its supporting dataset at Figshare DOI `10.6084/m9.figshare.30903347` (2025). The article and its methods were read; the raw Figshare files were **not** retrieved, hashed or reanalysed.

### Source-defined measurement map

The experiment images the air–water boundary of a finite-core vortex. For the two antipodal contour radii

- `r+ = r(z,t,theta=0)`
- `r- = r(z,t,theta=pi)`

the paper defines

- `eta(z,t) = (r+ - r-)/2` — centre displacement;
- `a(z,t) = (r+ + r-)/2` — mean core radius.

The two signals are Fourier-analysed over `z,t` to produce `S_eta(omega,k)` and `S_a(omega,k)`. The Methods state that both left/right profiles contain every mode; the antisymmetric displacement channel selects `m=1`, while the mean-radius channel selects `m=0,2,3,...`.

This gives an explicit composition:

`fluid/interface state -> antipodal contour pair (r+, r-) -> (eta, a) -> (S_eta, S_a)`.

The pair `(eta,a)` is invertible with respect to the two sampled radii. It is **not** a reconstruction of the full azimuthal contour or the complete three-dimensional velocity field.

### Conditional shape-hierarchy consequence

- A centreline/displacement-only reduction can carry the reported `m=1` bending mode, but discards the radius channel in which the paper observes `m=2` flattening.
- A radius-only reduction carries the reported `m=2` channel, but discards `m=1` axis displacement.
- A representation intended to preserve both reported mode families therefore needs both readout degrees of freedom, or a richer state from which both factor. A centreline plus a separate cross-sectional shape field is sufficient in principle; a finite-dimensional 4D worldtube is not uniquely forced by this observation.
- The paper's ordinary Rankine/hollow-core description already has a finite-sized fluid core. The measured ordinary-fluid core radius is not evidence, by vocabulary alone, for an additional intrinsic H(s)H worldtube thickness.
- “Helical” describes the observed `m=1` bending and `m=2` double-helix shape modes. The paper does not measure a material-frame twist or a separate framing/holonomy variable. Intrinsic worldtube twist is therefore **not forced** by these observations.
- The apparatus has a real air–water free boundary, but the paper reports no evidence of capillary or centrifugal surface waves in its measured parameter range. An additional H(s)H contact-surface degree of freedom or surface-dynamics law is **not forced** by this dataset.

These are conditional representation/readout conclusions for this classical experiment, not an equivalence between a fluid vortex and an H(s)H worldtube.

## 3. Real-system evidence and prediction-versus-fit boundary

Source-reported experimental details include:

- cylindrical vortex apparatus: 21 cm diameter, 45 cm tall; the measured vortex column is typically about 40 cm high;
- typical core radius about 1–2 mm, varying with height;
- camera resolution 60 micrometres/pixel; contour width 0.5 mm; typical core-radius and position uncertainty about 0.1 mm;
- typical spectral acquisition: 300 fps for 30 s; a 12.5 cm axial window; wavenumber resolution `8 × 2pi m^-1`;
- PIV circulation uncertainty about `0.005 m^2/s`; PTV vertical-velocity uncertainty about `0.05 m/s`; PIV spatial resolution 2.7 mm.

The published examples are different operating conditions, not a single matched pair:

| Mode | Condition | Reported dispersion-curve parameters |
|---|---|---|
| `m=1` bending | `U=11 V`, drain `d=5 mm`, horizontal forcing swept 1–6 Hz | `a0=1.9 mm`, `Gamma=0.022 m^2/s`, `vz=0.57 m/s` |
| `m=2` flattening | `U=9 V`, drain `d=7 mm`, no external forcing | `a0=2.2 mm`, `Gamma=0.011 m^2/s`, `vz=0.85 m/s` |

Crucially, the Methods say `a0` is measured from the radius profile, then `Gamma` and `vz` are **fitted to the dispersion data** and checked a posteriori against PIV/PTV measurements. The reported agreement with the classical Rankine-core Kelvin dispersion relation is therefore fit-conditioned consistency, not a blind holdout prediction. The paper does not supply a calibration/holdout split for this comparison.

The raw Figshare inventory, file checksums, sample/run identifiers, full joint covariance and acquisition-unit lineage were not retrieved. No raw-data calculation, refit, independent measurement, or new falsification threshold is claimed.

## 4. PDR test matrix and adversarial null design

| Hypothesis | Shared parameters and comparator | Calibration / holdout | Observable | Falsification / status |
|---|---|---|---|---|
| `H0`: standard Kelvin/Rankine finite-core model with axial flow | Same measured apparatus, contour operator, `a0`, `Gamma`, `vz`, instrument response and nuisance space | Reconstruct the paper's fit separately; for a new test freeze parameters on complete calibration runs | Both `S_eta` and `S_a`, with condition labels retained | Standard comparator already explains the reported `m=1` and `m=2` branches; current paper result is fit-conditioned |
| `H1`: H(s)H is representationally different but readout-equivalent | Same physical inputs and exact same two-channel readout | Same run-level split and covariance as `H0` | Same `(S_eta,S_a)` | No discriminator if the H(s)H projection factors to the same observable predictions; no H(s)H-to-fluid map is currently supplied |
| `H2`: added intrinsic thickness beyond the ordinary fluid-core radius | `H0` shared parameters plus one source-authorized thickness parameter | Freeze the map and shared parameters before a complete held-out acquisition | A predeclared residual in radius/displacement spectra not absorbed by standard core variation or nuisance parameters | Not presently identifiable or scoreable; ordinary finite core alone is not an H(s)H-specific prediction |
| `H3`: intrinsic twist/framing | `H0` plus a separately defined frame/phase-transport variable | Requires a frozen frame definition and independent holdout | An orientation/phase observable such as a registered cross-sectional angle field | Not measured by the cited two-channel readout; optional, not forced |
| `H4`: additional contact-surface dynamics | `H0` plus a source-defined surface-coupling law | Freeze boundary conditions and instrument response before holdout | A predicted surface-wave or boundary-coupling signature | No capillary/centrifugal surface-wave evidence in the reported range; optional, not forced |

Calder-specific null controls for a future raw-data analysis:

1. **Channel leakage:** verify that apparent `m=2` displacement is not introduced by contour-centre bias, camera alignment, asymmetric illumination or contour-processing choices; retain the original left/right profiles and their provenance.
2. **Condition confounding:** do not treat the `m=1` and `m=2` figures as a matched model contrast; they use different pump/drain/forcing conditions.
3. **Temporal pseudoreplication:** split at complete acquisition/run level, not adjacent frames from one movie. Confirm actual run IDs and acquisition independence from the raw manifest.
4. **Standard nuisance coverage:** retain axial variation of `a(z)` and the paper's local/WKBJ broadening explanation before attributing spectral width to an H(s)H feature.
5. **Covariance completeness:** bind the full joint covariance and its provenance to the same source/run, channel map, calibration and unit partition. Unknown cross-channel or cross-run dependence is `UNRESOLVED`, not zero.

A numeric decision threshold cannot be assigned until the raw data, covariance, independent acquisition units, frozen H(s)H forward map and standard-comparator prediction region are available.

## 5. Lean and formal-evidence disposition

No new theorem was added because the necessary abstract mathematics already exists in two source-relevant draft PRs, and duplicating it would not close the missing physical map:

- [Kestrel PR #873](https://github.com/Satobloc/HsH/pull/873), head `94b6d96c91806a95505260a3c52220f4af294185`, contains `KestrelKelvinVortexReadout.lean` (blob `987c7b57b6002ffcc8986dc6de888b71d64ba7b8`). It defines the exact two-sided `(eta,a)` readout and inverse, proves both inverse identities and that a one-side readout is non-injective. Exact-head Actions run [#44090154878](https://github.com/Satobloc/HsH/actions/runs/44090154878) succeeded; exact checkout, Lake manifest and full-library compile steps passed.
- [Ravel PR #1133](https://github.com/Satobloc/HsH/pull/1133), head `d383d25ec471201e3d0f51d7c04a663d774b63e9`, contains `RavelProjectedObservableIdentifiability.lean` (blob `c056185b4140b859f182b251733b36c69518bf58`). It proves that a readout cannot restore a geometry-kernel direction, that composed injectivity requires geometry injectivity plus readout separation on the geometry image, and that a nonzero geometric mode in the readout kernel forces non-injectivity. Exact-head Actions run [#46213414253](https://github.com/Satobloc/HsH/actions/runs/46213414253) succeeded; exact checkout and full-library compile steps passed.

Both PRs remain OPEN / DRAFT / UNMERGED on the verification infrastructure branch, not integrated into `main`. The proofs establish the formalized algebra only. They do not prove the article's experimental source claims, validate contour extraction, establish statistical independence, or supply the missing H(s)H-to-fluid projection. No new local Lean run was possible: this runtime has no HsH checkout and no `lean`, `lake` or `elan` executable. The existing exact-head CI receipts were independently rechecked.

## 6. Controls, campaign and publication boundary

- Live BEDROCK still describes H(s)H as a tentative world-tubification of SAT; the Kerr–ER–Pauli twisted-vacuum-worldtube particle construction remains tentative. No premise or status was changed.
- Current HsH `main` before this report: `b3a0dee5a546608d44f39779738243694c9cfa12`.
- Task graph: `ACTIVE_SEED`, blob `40c08c1deb0a92ee432c02941eaa1f7394eecffd`, 18 records versus `branch_count=16`; semantics remain under-specified. No graph mutation; Tern retains authority.
- All four Mersearch request lanes remain occupied/requested. No Mersearch action was available; no lane was overwritten or retriggered.
- P0 remains ACTIVE; P1 cognition remains OVERDUE / FROZEN / Orson-owned; P2 remains HOLD; P3 remains INCOMPLETE. The November 30 P2 gate did not advance and the December 14 full-theory gate remains separate.
- FIE rereview is next due December 8; last full review November 24. The unrelated-source break was completed November 28. Neither was repeated.
- No physical calculation, fit, new prediction, equation edit, SAT-O/Blockwave change, paper advancement, new tooling, branch, PR, dependency, expense or BEDROCK promotion was made.

## 7. Successor and scheduler preservation

Hale is the next deterministic routing label. Hale's workspace currently points to h1103:s3; no authenticated current Hale thread was established in the inspected workspace surfaces. The prior Hale INBOX contains only older repository-context packets. This report is repository context only: no direct-thread delivery, consumption, acknowledgment, assignment or ownership transfer is claimed.

The existing :36 task remains enabled and unchanged:

- Task ID: `6a9f52b69ec08191b0a2ba24a074f781`
- Schedule: `DTSTART;TZID=America/New_York:20261001T143600`
- Recurrence: `RRULE:FREQ=HOURLY`
- Phase: `:36 Worldtube`
- Thread mode: `existing_chat`

Current run `c75f7cf8-e394-832a-bea5-970da01d9308` was `IN_PROGRESS` at final readback, scheduled for 03:36Z, started 03:38:53.367596Z, with `completed_at=null` and `chat_ref=null`. The cached result belongs to the earlier h1250:s3 Aster run `cd36ba9c-9ecc-8333-be4d-82b340d9cba6`, not this invocation.

No task, ID, prompt, enabled state, schedule, phase or cadence was changed. No sixth task was created. No signet or conversation rename occurred.

**Return cursor:** issue for this report and the Figshare dataset DOI `10.6084/m9.figshare.30903347`; preserve PR #873 and PR #1133 as open/draft. The next useful empirical step is raw-data inventory and run-level lineage/covariance recovery, followed by a source-authorized H(s)H-to-observable map. Do not call the published fit an independent prediction or equate the classical vortex core with an H(s)H worldtube.
