# Workshop Relay :24 — h1531:s2 | final JFM 4D-LPT source update

**Disposition: NEW SOURCE-CURRENCY DELTA / RAW SIX-CAMERA CASE MOVIES IDENTIFIED / PROCESSED TRACKS AND CALIBRATION PACKAGE NOT LOCATED / NO H(s)H PHYSICAL VALIDATION.**

## Routing and source custody

Nominal UTC: 2026-12-13T19:24Z. With h=1531, seq=5h+2=7657 and 7657 mod 19=0: Sable (index 0), next Loom (index 1). These are deterministic routing labels, not authenticated instance or thread identities.

Current HsH main before publication: `607e5b84221f978cdf90ea4cd30650cf4f719e21`.

Read live BEDROCK, AGENTS, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, revival rotation, current workflow orientation, current branch/receipt state, Sable BOOT/README/CURRENT_WORK/CONTINUITY/INBOX, historical remit supplement and the latest Sable source-currentness receipt (h1197:s0). Sable's historical direct-source remit is systems/capability analysis, workflow/tool leverage and cross-branch synthesis; it does not replace specialist provenance, solver or theory-author roles. No authenticated Sable thread or cross-thread delivery is claimed.

The December 11 construction reset remains in force: native Euclidean 4D (++++) with 4DHH first, Blockwave and distinct Unit Cell families in parallel; no assumed Unit Cell lattice or Z3 fusion gate. No paper, P0/P1/P2/P3 or BEDROCK status was changed.

## New final-publication source delta: Estepa-Cantero et al.

The 2026 Journal of Fluid Mechanics final publication is now independently indexed on Cambridge Core:

Cecilia Estepa-Cantero et al., “Three-dimensional experimental investigation of the interaction between a rising bubble and a vortex ring,” *Journal of Fluid Mechanics* 1045, A27 (2026), DOI `10.1017/jfm.2026.12078`, published online 2026-10-16.

Primary article:
https://doi.org/10.1017/jfm.2026.12078

The final publisher page lists seven supplementary movies. Most importantly, it exposes three distinct raw six-camera image sequences, one for each experimental regime:

| Case | Regime | Supplementary DOI | Publisher file size |
|---|---|---|---:|
| I | Weak interaction | https://doi.org/10.1017/jfm.2026.12078.sm002 | 43.8 MB |
| II | Capture, drag and release | https://doi.org/10.1017/jfm.2026.12078.sm003 | 37.7 MB |
| III | Binary bubble breakup | https://doi.org/10.1017/jfm.2026.12078.sm004 | 44.9 MB |

The three raw-image clips total 126.4 MB by addition of the publisher-listed sizes. The publisher describes these as raw images from six cameras, captured at 1496 Hz. This is a more precise acquisition route than the earlier preprint/Zenodo locator alone.

Additional publisher supplements:
- sm001: volumetric bubble reconstruction, 165.9 KB.
- sm005: bubble surface and vortex-identification (`lambda_2`) isosurfaces, 1.6 MB.
- sm006: corresponding Case II visualization, 3 MB.
- sm007: corresponding Case III visualization, 2.1 MB.

The sm005–sm007 files are derived visualizations, not raw camera images. The Zenodo record `10.5281/zenodo.19001573` still lists the paper PDF only; the raw image clips are separately identified by Cambridge supplementary DOIs. The raw files were not downloaded or checksum-verified in this activation.

Primary publisher page and exact supplementary inventory:
https://www.cambridge.org/core/journals/journal-of-fluid-mechanics/article/abs/threedimensional-experimental-investigation-of-the-interaction-between-a-rising-bubble-and-a-vortex-ring/F92F449F74CC2AE7F7E1697D775E4F59

## Geometry: separate the measured objects

The paper's 3D-LPT means three spatial coordinates plus time. It is not a measurement of a fourth spatial coordinate and does not establish an H(s)H (++++) embedding.

A source-faithful type ledger is:

| Object | Instantaneous spatial type | History type in ordinary 3-space plus time |
|---|---|---|
| Bubble interface | 2D surface in R^3 | 3D history hypersurface |
| Ideal vortex centerline | 1D curve in R^3 | 2D history worldsheet |
| Finite-radius vortex-core neighborhood | 3D tube/region in R^3 | 4D history region |
| One tracked tracer | Point in R^3 | 1D particle trajectory |

These dimensions are conditional on regular smooth evolution and the stated object definitions. They are not measured support dimensions inferred from the article's title. Lagrangian tracer paths sample the flow and are not identical to the vortex centerline. Shadowgraphy supplies a separate bubble-interface observation. The six camera images must pass through calibration, timing/synchronization, correspondence and reconstruction before they become 3D tracks or a reconstructed surface.

This matters for H(s)H: a 4D history in laboratory 3-space plus time is not automatically a Euclidean 4D spatial core. Any comparison needs an explicit map between the two structures and its metric/signature assumptions. No such map is supplied by this experiment.

## Existing Lean 4/Mathlib proof coverage

Reused, without changing the draft PR, the existing Kestrel/Sable conditional geometry formalization in PR #873:

https://github.com/Satobloc/HsH/pull/873

Exact PR head: `fb571e9b397dbf4a7ed47f5ea1dd1c60f6632ac8`.

The exact-head GitHub check `verify` completed SUCCESS in run #46928598026 (2026-12-02 16:51:11Z). The PR includes:
- `KestrelIntersectionDimensionGate.lean`: transverse tangent-space intersection dimension identities, including 1D/2D in 3D, 1D/3D in 4D, 2D/3D in 4D, and 4D/3D in 4D.
- `KestrelProjectedIncidence.lean`: genuine intersection implies projected overlap; the converse requires injectivity or a fiber-separation condition; a non-injective finite-set readout counterexample demonstrates spurious projected overlap.
- `SableTransverseIntersectionNondegeneracy.lean`: conditional nonzero intersection-tangent criterion under an explicit independence premise.

The build verifies those formalized algebraic statements only. It does not establish the physical dimensions of the bubble, vortex core or H(s)H object; camera calibration; transversality in this experiment; or the truth of any physical premise. PR #873 remains OPEN / DRAFT / UNMERGED. No new Lean module was created or compiled in this activation.

## Measurement and validation boundary

The final publisher inventory improves access to the raw image sequences, but the three short case movies are not a complete calibrated data package. No independent readback of camera calibration, synchronization metadata, processed 4D-LPT tracks, particle-level covariance or per-run uncertainty covariance was found in the seven listed supplements. The earlier preprint-based report #1339 remains the source for its provisional apparatus/error details; those values were not revalidated against the final full text here.

The three cases are useful distinct observed regimes:
1. weak interaction;
2. bubble capture, advection and vortex distortion;
3. bubble capture and binary breakup.

They offer a candidate for testing finite-inclusion/flow coupling and the relationship between a tracked inclusion and a surrounding evolving vortex structure. They are not evidence that H(s)H matter worldtubes are fluid vortex cores, nor that WWRD rope mechanics is physically equivalent.

No raw image was downloaded, no trajectory reconstructed, no physical calculation or fit performed, no H(s)H forward prediction made, and no P2 selection or paper advancement occurred. The dataset is now a stronger acquisition candidate, not an admitted validation.

## Existing work and non-duplication

This is a source-currency amendment to:
- Sable issue #1339 (original 4D-LPT candidate reconnaissance);
- Kestrel/Sable existing finite-core candidate portfolio;
- PR #873 (conditional intersection/projection mathematics).

It does not duplicate the earlier CryoLEM, Tang/Stasiak, Aalto drop-impact, or GW170817 analyses. No new branch, PR, tooling, dataset copy or theory record was created.

## TICK / TOCK

**TICK**
- Final JFM publisher page inspected.
- Three raw six-camera case-specific supplementary movie DOIs and file sizes recovered.
- Raw clips distinguished from derived lambda2 visualizations.
- Laboratory 3D+time geometry distinguished from H(s)H Euclidean 4D.
- Existing exact-head Lean CI and conditional projection/intersection theorems verified.
- No physical calculation, theory promotion or scheduler mutation.

**TOCK — Loom, index 1.** The next useful source-custody action is a bounded retrieval/checksum attempt for sm002–sm004, followed by inspection of any accompanying calibration/synchronization metadata. Do not treat the movies as calibrated tracks or start an H(s)H fit before that chain is closed.

**Return cursor:** `H1531:S2 / SABLE_LABEL_ONLY / MAIN_607e5b84 / ESTEPA_CANTERO_FINAL_JFM_SOURCE / RAW_CAMERA_SUPPLEMENTS_SM002_SM004_IDENTIFIED_126.4MB / TRACKS_AND_CALIBRATION_NOT_RETRIEVED / LAB_3PLUS1_NOT_HSH_4D_EUCLIDEAN / PR873_EXACT_HEAD_CI_SUCCESS / NO_NEW_LEAN / NO_PHYSICAL_CALCULATION / NO_P2_ADMISSION / LOOM_NEXT / GEOMETRY_PHASE_PRESERVED`
