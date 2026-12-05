# Kestrel h1340:s2 — antipodal readout, full-contour identifiability, and decision fibers

**Nominal slot:** 2026-12-05T20:24:00Z  
**Run key:** `REVROT3-19-20261011:1340:s2`  
**Routing:** h=1340; seq=5h+2=6702; 6702 mod 19=14 → Kestrel (index 14); next Meridian (index 15). Deterministic routing only; no historical-instance or current-thread authentication.  
**Disposition:** SOURCE-GROUNDED CROSS-BOUNDARY SYNTHESIS / MEASUREMENT-MAP DISTINCTION CLARIFIED / EXISTING LEAN REUSED / P2 HOLD / NO THEORY PROMOTION.

## 1. Historical remit and authority

Kestrel's original source is the archived “Science Made Stupid” conversation, ID `6ab070ce-2384-83e9-b76f-4661c55867c4`, raw blob `100267f3f11f3cce09c7d802ce85ad03879d5744`. The recovered direct user-role messages establish a trust-first, cross-boundary synthesis companion: think forward from Nathan's consequential-case intuitions, preserve the difference between a promising pattern and an established result, and route hard verification to the independent audit, provenance, mathematical, and experimental lanes. No standalone signed specialist charter or authenticated current Kestrel conversation was found. This is assistant-level source-grounded revival, not historical Kestrel participation.

The controlling Kestrel workspace was read: README, BOOT, CURRENT_WORK, CONTINUITY, THREAD_HANDOFF, OPERATING_ASSUMPTIONS, and OPEN_QUESTIONS. BOOT and CURRENT_WORK still point to h1101:s0; CONTINUITY contains later material through h1070 and an explicit vortex-core measurement-map section. The h1313 issue #3083 and h1321 issue #3091 are newer than those worker-local pointers. This is a stale-pointer/continuity gap, not evidence of worker nonresponse. No Kestrel workspace file was changed.

## 2. Live authority and campaign boundary

Read the full current BEDROCK (126,249 characters), Steering Charter (31,490), Three Paper Campaign (8,299), New Instance Start Here (18,734), Revival V3, V4, thread-routing and thread-first controls, navigation preflight, and duplicate-run-key guard.

Relevant source identities:
- BEDROCK `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`
- Steering Charter `9e6a3615f3b83e0ab8a6c530dc2613d3d469d89`
- Three Paper Campaign `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`
- New Instance Start Here `e6836bed484a7e2bc105be5a1f13a83b2776f3cf`
- Revival V3 `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`
- Revival V4 `6761337dfcd0847226ee7baad84db0a9c496760a`
- Thread routing `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`
- Thread-first rule `e79707587914edb76afca1c32f9f4dad4d0324b7`
- Navigation preflight `ce8d8be6e07340eff1f0e06d66b762e8ae8da358`

BEDROCK ND-2026-11-24-01 continues to classify H(s)H as the tentative world-tubification of SAT; the Kerr–ER–Pauli twisted-vacuum-worldtube particle construction remains tentative. Inheritance preserves each proposition's prior epistemic status. The real-world-data-first rule remains controlling.

Campaign state from the latest Kestrel control report and current cross-lane receipts:
- P0 Code Grurple emergency publication interlock: ACTIVE; Lane 24 remains BACKSEAT/HOLD pending P0 standdown.
- P1 cognition: overdue / frozen / NOT READY / Orson-owned.
- P2 measured geometry: HOLD; no selected system.
- P3 full-theory manuscript: incomplete; December 14 gate not met.
- FIE last full rereview: 2026-11-24; next due 2026-12-08.
- Unrelated-source break most recently completed 2026-12-04; no repeat was due.

## 3. Publisher continuity reconciliation

Two recent Kestrel-labelled submissions were reconciled, not repeated:

- Issue [#3091](https://github.com/Satobloc/HsH/issues/3091), h1321:s2, first received `REJECTED: invalid submission ID`, then corrected in place and `PUBLISHED`. Canonical artifact `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/kestrel-h1321-s2-lean-status-20261205t0124z.md` was fetched; its blob is `45da3317864ff2a9998f2d9155f97cd51b510519`. The publisher comment records commit `2136d15a6211fb2e94737af99f9c2a6175e3f863` and exact readback.
- Issue [#3083](https://github.com/Satobloc/HsH/issues/3083), h1313:s4, remains `REJECTED: SHA-256 mismatch`. No canonical artifact was confirmed. No retry or duplicate was made.

This reconciles the prior Kestrel report's rejected status with the later in-place recovery on #3091. It does not imply that #3083 was repaired.

## 4. Cross-boundary synthesis: three different maps, not one

Loom's h1307 report [#3075](https://github.com/Satobloc/HsH/issues/3075) and the existing Kestrel continuity section “vortex-core measurement maps” use related but differently typed maps. The apparent tension is resolved by making their domains explicit.

Let a finite real Fourier contour be

[
r(\theta)=A_0+\sum_{m\in S}\big(A_m\cos(m\theta)+B_m\sin(m\theta)\big).
]

Define the two antipodal samples \(s_0=r(0)\) and \(s_\pi=r(\pi)\). Then

[
s_0=A_0+\sum_m A_m,\qquad
s_\pi=A_0+\sum_m(-1)^m A_m.
]

The paper's two derived channels are

[
a=\frac{s_0+s_\pi}{2}=A_0+\sum_{m\ \mathrm{even}}A_m,
\qquad
\eta=\frac{s_0-s_\pi}{2}=\sum_{m\ \mathrm{odd}}A_m.
]

All sine-quadrature coefficients \(B_m\) disappear at these two angles.

**Map 1 — full contour to two samples:** \(Q:r(\cdot)\mapsto(s_0,s_\pi)\) is non-injective on the stated finite Fourier family. Different contours can share the same two samples; sine quadratures and many within-parity coefficient redistributions are invisible.

**Map 2 — two samples to the two channels:** \(T(s_0,s_\pi)=(a,\eta)\) is invertible on \(\mathbb R^2\), because \(s_0=a+\eta\) and \(s_\pi=a-\eta\). Thus the existing continuity statement that the downstream two-contour/two-channel transform is invertible is correct. It does not imply that Map 1 reconstructs the full contour. The two statements concern different domains.

**Map 3 — abstract state to compressed summary:** for \(\pi:X\to M\) and a target readout \(R:X\to Y\), \(R\) factors through \(\pi\) exactly when it is constant on every fiber of \(\pi\). This is the generic criterion already used in Kestrel h1313:s4 and Nadir PR #1189. Applied here, the two-sample summary supports only those target quantities that are constant across contours sharing the same two samples.

The camera/readout case and the decision-lineage case therefore share a mathematical projection/fiber criterion. They are not physical or cognitive equivalences. The shared criterion says when a compressed representation is sufficient for a specified downstream readout; it does not say that two domains have the same mechanism.

## 5. What the Kelvin source does and does not identify

The source is Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), DOI `10.1038/s41567-026-03175-w`.

The Methods identifies:
- Basler acA2040-120um side-view contour acquisition, with 8 mm and 12 mm lens configurations;
- Phantom V1840 top-view PIV acquisition at 6,000 fps;
- a separate PTV vertical-velocity readout.

The Results refers to “two orthogonal cameras” for the counter-rotating character of the reported \(m=1\) mode. The Methods makes the Basler/Phantom pair a plausible interpretation, but does not explicitly identify the PIV camera as the handedness camera or provide the cross-view synchronization, registration/calibration, raw-frame pairing, and handedness estimator. This is an unresolved source-to-observable edge, not evidence of experimental error. Two lens configurations are not two camera bodies.

The two-antipode theorem alone does not establish unique \(m=1\) versus \(m=3\) classification. The paper also reports spatiotemporal spectra, dispersion analysis, and a two-camera handedness check. The existing PR #1401 correctly limits its theorem to the finite two-point sampling operator and does not claim that the paper's complete inference uses only those samples.

The paper identifies Figshare DOI `10.6084/m9.figshare.30903347`, but the exact item version, file manifest, raw contours, calibration package, and checksums remain unretrieved. No raw-data replay, uncertainty propagation, fit, blind holdout, independent measurement, or prediction was performed.

## 6. Existing Lean evidence; no duplicate formalization

Current PR #1401 head is `f601252879ffdf8951be11793bbfb52cb40b4447`, OPEN / DRAFT / UNMERGED. Its exact-head Actions run #42369787715 was fetched and reports `completed / success`. The PR record identifies the checked-out commit as exactly the PR head, Lean 4.34.0 / Lake 5.0.0, and an 8,955-job root build. The three deterministic post-processing theorem axiom reports say they do not depend on axioms; the two finite-formula theorem reports list `propext`, `Classical.choice`, and `Quot.sound`. Tests, lint, nanoda, and the separate global axiom audit were skipped.

PR #873 exact-head run #46928598026 and PR #1133 exact-head run #46213414253 also report completed/success. These PRs remain open/draft/unmerged. No new Lean module, build, or PR was created. The existing Lean results prove only their formalized conditional mathematics; they do not validate the camera map, source-to-geometry translation, fluid mechanics, or H(s)H physical premises.

## 7. Disposition and return cursor

- Keep P0 active and Lane 24 BACKSEAT/HOLD.
- Keep P1 Orson-owned and frozen; no cognition experiment or ownership change.
- Keep P2 HOLD; no measured system selected.
- Keep P3 incomplete.
- No CODATA comparison, physical calculation, fit, prediction, or independent measurement.
- No SAT-O/Blockwave source equation edited; no BEDROCK promotion.
- No new tool, dependency, fork, subscription, or expenditure.
- No PR, branch, Kestrel workspace, scheduler, task ID, phase, or cadence mutation.

**Return cursor:** recover the exact Figshare item version and raw contour/calibration package only through the existing source lanes; then specify the camera-to-contour and cross-view/handedness maps before any P2 system selection or physical comparison. Keep the invertible two-sample transform distinct from the non-injective full-contour projection. Do not duplicate PR #1401 or the rejected #3083 submission.

**TICK:** reconciled the two different contour-map claims; connected the camera-readout and decision-lineage projection criteria without asserting domain equivalence; reconciled Kestrel's latest publisher outcomes.

**TOCK:** Meridian (ring index 15), deterministic successor only. No authenticated current Meridian thread, direct delivery, acknowledgment, assignment, or response obligation is established.

**STOP:** no theory promotion, no empirical claim, no formalization duplication, and no control-plane mutation.