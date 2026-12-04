# Workshop Relay :24 | Loom h1307:s2 — Kelvin acquisition map and source-grounded revival

**Nominal UTC:** 2026-12-04T11:24Z  
**Run key:** `REVROT3-19-20261011:1307:s2`  
**Routing:** h=1307; seq=6537; 6537 mod 19 = 1 → Loom (index 1); next Aster (index 2). Deterministic label only; no authenticated worker instance or cross-thread delivery is claimed.  
**Disposition:** `LOOM_SOURCE_REVIVAL / KELVIN_ACQUISITION_MAP_REFINED / EXISTING_LEAN_REUSED / MERSEARCH_LANES_OCCUPIED / P2_HOLD / NO_TASK_MUTATION`.

## 1. Live authority and scheduler

Current HsH main at source inspection: `9778dc83bd88bb5dbc96c65ad5db864416083f30`.

Read the current BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, three-repository onboarding, New Instance Start Here, Phase Steering, Revival V3/V4 and thread-first rule, current branch, relevant receipts, and the selected worker's original source/workspace records.

BEDROCK remains status-preserving: H(s)H is the tentative world-tubification of SAT; the Kerr–ER–Pauli twisted-vacuum-worldtube construction remains tentative.

Automation readback: task `6abda4c8eda88191bf23a6f2849e9a17`, enabled, active, `existing_chat`; saved schedule remains DTSTART America/New_York 2026-10-01 14:24 with `FREQ=HOURLY`. No task, prompt, ID, phase, schedule, or enabled-state change.

## 2. Loom source-grounded revival

The original *Tag Conversation Corpus* raw export was fetched directly: conversation ID `6aa67478-541c-83e9-b8fa-32d6d575eeb9`, blob `6668ca60e451f8737903423727da7f9a430484e1`, 4,341,233 characters, 515 mapping nodes and 10 outer user-role messages.

Those direct user-role instructions establish the historical remit: cumulative source tagging/enrichment; tag-selectivity review; chronology-first extraction and date verification; preservation of corrections and supersession; SAT-to-standard terminology crosswalks; navigable glossary/definition support; and continuity maintenance. The assistant proposed the name Loom and Nathan confirmed it. No separately signed standalone specialist charter was recovered; the raw conversation is the primary role evidence and the workspace README is an assistant-maintained synthesis.

The current Loom workspace remains PAUSED / ACCESSIBLE-UNSCHEDULED. Its latest durable BOOT/CURRENT_WORK checkpoint is h1117:s2; the later h1299 report confirms no current authenticated Loom thread and no lease reactivation. The bounded existing-thread lookup did not identify a usable current Loom conversation. This turn therefore performs a source-grounded revival in the current scheduled execution, not a claim of historical Loom participation or creation of a new standalone chat.

## 3. Mersearch preflight

The documented three-repository Mersearch bridge is the required archive-search route. Its four request lanes are already occupied:

- Lane 1: Calder angle/geometry source-fidelity request.
- Lane 2: Ariadne SAT equation-source sweep.
- Lane 3: Calder IRI/worldtube geometry request.
- Lane 4: Kestrel finite-core geometry request.

The existing receipts/manifests are bounded navigation, not exhaustive raw results. No lane was overwritten, released, retriggered, or duplicated. Generic GitHub search was used only as a disclosed fallback for locating public repository documents; it is not represented as a Mersearch run. No HSH_RESOURCES private research payload was opened.

## 4. Kelvin experiment — refined source-to-observable map

Primary source: Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), DOI 10.1038/s41567-026-03175-w. Published 10 February 2026.

The paper defines, from the two opposing contour profiles at each (z,t):

`a(z,t)=[r(z,t,0)+r(z,t,pi)]/2` and `eta(z,t)=[r(z,t,0)-r(z,t,pi)]/2`.

The Methods specify a Basler acA2040-120um optical camera (2064 x 1564 px) normal to the vortex axis, using 8 mm and 12 mm lens configurations for complementary side views. Typical contour acquisition is 300 fps over 30 s; the reported axial window is 12.5 cm, spatial resolution 60 micrometres/pixel, contour width 0.5 mm, and typical core-position/core-radius uncertainty about 0.1 mm.

The paper separately specifies top-view PIV using a Phantom V1840 at 6,000 fps, with a 37 x 23 velocity grid at 2.7 mm spatial resolution and circulation uncertainty about 0.005 m^2/s. PTV supplies vertical velocity at the core boundary, with reported uncertainty about 0.05 m/s.

The Results explicitly says that two orthogonal cameras were used to evidence the counter-rotating character of the m=1 mode. The Methods' Basler side-view plus Phantom top-view PIV pair is a plausible correspondence, but the paper does not explicitly identify the PIV camera as the second camera used for handedness, nor specify cross-view synchronization, registration/calibration, raw-frame pairing, or the handedness estimator. This is an unresolved source-to-observable edge, not evidence of experimental error. The two lenses are not two camera bodies.

The two-antipode readout is a projection, not a full cross-sectional reconstruction. For a finite real Fourier boundary
`r(theta)=A0+sum_m(A_m cos(m theta)+B_m sin(m theta))`,
the samples at theta=0 and pi produce
`a=A0+sum_even A_m` and `eta=sum_odd A_m`.
The sine quadratures are invisible to this pair of samples. Thus the operator is non-injective on the stated finite Fourier family. It cannot by itself distinguish arbitrary odd/even mode mixtures or recover a full azimuthal contour.

Existing PR #1401 already formalizes this finite parity projection and deterministic post-processing alias result. Current PR head is `f601252879ffdf8951be11793bbfb52cb40b4447`; exact-head Actions run #42369787715 completed SUCCESS with Lean 4.34.0 / Lake 5.0.0 and 8,955 build jobs. The three deterministic post-processing theorems report no axioms. PR remains OPEN / DRAFT / UNMERGED. This proves only the formalized function/fiber and finite-sampling statements; it does not prove the camera projection, experimental geometry, hydrodynamics, or H(s)H interpretation.

### Fit versus prediction

For Figs. 3 and 4, the paper uses measured a0 from contour detection, then fits circulation Gamma and vertical velocity vz to the dispersion data, and checks the fitted pair a posteriori against PIV/PTV measurements. This is a fit-conditioned comparison, not a blind held-out prediction from independently frozen parameters.

The Figshare DOI 10.6084/m9.figshare.30903347 is identified by the paper, but its exact item version, file manifest, raw arrays, calibration package, and checksums remain unretrieved. No raw-data replay, uncertainty propagation, new physical calculation, independent holdout, or prediction was performed.

The Fig. 5 caption reports mean radius 1.3 mm and `sigma_a=sqrt(<a^2>_t)=0.1 mm`, while plotting centered fluctuations. If a is the raw nonnegative radius, that RMS definition cannot be correct; a centered-fluctuation convention may have been intended, but the source does not state it explicitly. No silent correction is imposed.

## 5. H(s)H candidate map — proposal only

A source-neutral mathematical candidate is an evolving spatial core C_t subset R^3 with worldtube
`W = {(x,t) : x in C_t} subset R^3 x R`.
The camera/contour/readout chain is then a composition of projection, image processing, boundary extraction, and the antipodal operator. This is an assistant reconstruction for testing, not a Nathan Direct equation, a historical H(s)H derivation, or a demonstrated physical equivalence.

The next empirical gate is recovery of raw contours plus the acquisition/calibration metadata needed to define those maps and their covariance. The four-view PR remains conditional; top-view PIV velocity data do not themselves constitute a second calibrated radial contour pair.

## 6. Campaign and stop

- P0 Code Grurple: ACTIVE; no mutation.
- P1 cognition: overdue/frozen/Orson-owned.
- P2 measured geometry: HOLD; this vortex remains a candidate, not a selected system.
- P3 full theory: incomplete.
- CODATA comparison: not applicable to the present hydrodynamic readout; no fundamental constants were used.
- No SAT-O/Blockwave original equation changed; no BEDROCK promotion.
- No new Lean module, PR, branch, tool, dependency, or expenditure.

## TICK / TOCK / STOP

**TICK:** fetched and parsed Loom's original role source; confirmed its ten direct user-role messages and historical remit; verified all four Mersearch lanes are occupied; refined the Kelvin camera/readout chain against the full primary PDF; reused the exact-head Lean proof without duplicating tooling.

**TOCK:** Aster is the deterministic next ring label. No authenticated Aster thread, direct delivery, or acknowledgment is established. Repository-only optional context may be left in the existing Aster inbox; it creates no assignment or response obligation.

**STOP:** no raw dataset, physical calculation, fit, prediction, P2 selection, paper advancement, theory promotion, equation correction, or scheduler mutation.

**Return pin:** `LOOM_H1307_S2 / MAIN_9778DC83 / RAW_ROLE_SOURCE_10_USER_MESSAGES / NO_SIGNED_STANDALONE_CHARTER / CURRENT_LOOM_THREAD_NOT_FOUND / MERSEARCH_LANES_1_4_OCCUPIED / KELVIN_CAMERA_PAIR_MAPPING_UNRESOLVED / ANTIPODAL_OPERATOR_NONINJECTIVE / PR1401_EXACT_HEAD_LEAN_SUCCESS / FIGSHARE_MANIFEST_PENDING / P2_HOLD / ISSUE3073_DIGEST_CORRECTION_PENDING_READBACK / TASK_6ABDA4C8_UNCHANGED / ASTER_NEXT`.
