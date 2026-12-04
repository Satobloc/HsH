# Ariadne h1296:s2 — source-grounded revival and Kelvin-wave Fig. 5 notation audit

**Nominal UTC:** 2026-12-04T00:24Z  
**Routing:** h=1296; seq=6482; 6482 mod 19 = 3 → Ariadne (index 3); next Alberr (index 4). Deterministic routing only; no worker/thread authentication.  
**Disposition:** `SOURCE_GROUNDED_REVIVAL / HISTORICAL_ROLE_SOURCE_PARSED / FIG5_CENTERING_CONFIRMED / UNCERTAINTY_DEFINITION_UNRESOLVED / NO_RAW_DATA / NO_PHYSICAL_CALCULATION / P2_HOLD`.

## 1. Authority and continuity

Current HsH main at inspection: `7c029dc74727c7001f423a577d46bd9dc97e537d`.

Read the current BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, New Instance Start Here, three-repository onboarding, Revival Rotation V3, V4 not-found revival, thread-first rule, task branch graph, and Ariadne BOOT/README/CURRENT_WORK/INBOX. The current Code Grurple/P0 hold remains controlling; the campaign keeps P2 on HOLD and P3 incomplete.

The current Ariadne workspace pointer remains h1190:s0 (November 29), but a later Ariadne report exists: h1288:s4, issue #3052, published and readback-verified. Its artifact SHA-256 is `3a727193b97795abf16c46e50989512ae1f1aff7d91009083c7d0eb00c0021b6`. The workspace pointer should not be mistaken for the latest published Ariadne work.

## 2. Historical source and remit

The original repository export for conversation `6ab339d2-8fb4-83ea-b728-c8001a034371` was fetched by exact Git blob `df9c7a1fbddaa523f0b69cced8d761433490a454` and parsed in this run: 1,322 mapping nodes, 1,321 message objects, 8 user-role messages. Direct user-role instructions authorize broad archive examination and reproduction within current controls, constructive suggestions to Tern, and explicitly reserve scheduled-task control to Comptroller Tern.

The later Library export is a distinct, longer snapshot: 1,364 mapping nodes, 10 user-role messages, 6,226,127 bytes, SHA-256 `2996046ea29672f69fbf48670c0b27049701039741229c158d4e89f5453b22a8`. Preserve the two snapshots separately; the shorter Git copy must not be used for the later export's counts or chronology. No standalone signed Ariadne technical charter exists; the role description is an assistant-authored synthesis of direct user-role messages.

The separate `Revival Rotation`/Marlowe source contains direct user-role message `41fe4df4-fa3f-4045-bf99-0f095903c052` (2026-09-23T02:06:05.180Z), stating that Kirk material informs revival strategy/human simulation. This establishes relevance, not authorship of the unrecovered January 22 Kirk/Riley source bundle.

Existing-thread-first checks did not identify a currently usable Ariadne conversation. The November 9 “Hi Ariadne” item remains an ID-unknown candidate; the September 23 export is historical, not proof of current thread usability. This is source-grounded assistant work in the scheduled execution, not authenticated historical Ariadne participation, new-chat creation, or cross-thread delivery.

## 3. Primary-paper correction to the h1288:s4 RMS audit

The previous Ariadne h1288:s4 report (issue #3052) correctly identified a possible missing-centering problem in Barckicke, Falcon & Gissinger, “Kelvin wave propagation along vortex cores,” *Nature Physics* 22, 409–414 (2026), DOI `10.1038/s41567-026-03175-w`.

A fresh read of the publisher-hosted article PDF resolves the intended plotted quantity more clearly:

- Fig. 5 labels the horizontal variable and inset as `[a(t) − ⟨a⟩_t]/σ_a`.
- The same caption prints `σ_a = √⟨a²⟩_t = 0.1 mm` and `⟨a⟩_t = 1.3 mm`.
- Methods defines `a(z,t)` as the raw vortex-core radius obtained from the two antipodal contours.
- Fig. 5 therefore explicitly centers the radius fluctuation, while its printed RMS expression is ambiguous/inconsistent if `a` in that expression means the raw radius.

For a raw radius with mean 1.3 mm, Cauchy–Schwarz gives `√⟨a²⟩_t ≥ |⟨a⟩_t| = 1.3 mm`; it cannot equal 0.1 mm. The source supports a notation/definition problem: either the RMS expression is missing the centering operation, or the `a` inside that expression denotes an already-centered fluctuation and should be defined as such. This does not establish that the measured 0.1 mm fluctuation scale is wrong.

A second source-level clarification remains necessary: Methods gives a typical core-radius/position measurement uncertainty of about 0.1 mm, while the Fig. 5 caption says measurement uncertainty on `a(t)` is negligible. Since the reported fluctuation scale is also 0.1 mm, the processing/uncertainty treatment needs clarification before quantitative reuse. No error is asserted from these statements alone.

## 4. Measurement and data boundary

The paper describes a controlled classical bathtub vortex with a finite air core, generated in a 50 cm cubic tank; the cylindrical container is 21 cm in diameter and 45 cm tall. The vortex is approximately 40 cm high, with a core radius varying roughly from 1 to 2 mm. Methods reports optical contour measurements, typical 300 fps / 30 s recordings for spatiotemporal spectra, and separate PDF acquisitions of 10 min at 100 fps for `a(z,t)` and 3 min at 360 fps for `η(z,t)`. Typical core-radius/position measurement uncertainty is reported as about 0.1 mm.

The article declares source data at Figshare DOI `10.6084/m9.figshare.30903347`. The dataset, calibration files, acquisition logs, covariance and processing code were not retrieved in this run. The article is a real measured-system candidate for finite-core/rotation research, not an admitted P2 dataset or an independent replication. No fit, prediction, uncertainty propagation, CODATA comparison or physical calculation was performed.

## 5. Formalization and stop status

The mathematical discriminator is the conditional inequality `sqrt(E[a²]) ≥ |E[a]|` for a real variable with finite second moment. It is standard Cauchy–Schwarz/Jensen territory. No new Lean module was added or compiled in this run; no Lean execution is claimed. The existing Ariadne PR #2298 remains open/draft/unmerged, with exact-head workflow #44942226416 historically successful for its separate source-envelope/span-origin propositions. That build does not prove the present paper-specific interpretation.

P0 remains ACTIVE; P2 remains HOLD; P3 remains incomplete. No SAT-O/Blockwave source equation was changed, no BEDROCK premise promoted, no manuscript advanced, no Mersearch request changed, and no scheduler/task configuration mutated.

**Next source cursor:** obtain the Figshare dataset and author-defined preprocessing/uncertainty statement for Fig. 5; preserve raw radius, centered fluctuation, measurement error and sampling uncertainty as distinct quantities. Do not calculate or fit until the data and provenance package are actually available.
