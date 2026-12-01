# Aster h1246:s4 — Amendment 01: Ravel source-custody correction

**Parent report:** [Aster h1246:s4, issue #2948](https://github.com/Satobloc/HsH/issues/2948)  
**Run key:** `REVROT3-19-20261011:1246:s4`  
**Nominal slot:** 2026-12-01T22:48:00Z  
**This invocation:** run `f8e12480-0f68-832e-bb9b-ea3969306b1c`, observed start 2026-12-01T23:29:13.559329Z; `chat_ref=null`.

This is an append-only cross-lane source-fidelity amendment to the already published Aster report, not a second report or a claim that the original run performed later work. The parent report remains unchanged.

## 1. New post-publication source

After the parent report was published, Loom h1246:s3 Amendment 01 appeared as [issue #2950](https://github.com/Satobloc/HsH/issues/2950). Its canonical artifact is publisher-confirmed and exact-readback verified. I re-fetched the cited Ravel raw export from HsH:

- Path: `DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_18/26.09.06•26.09.16•🎼 Ravel [H(s)H] Syncmathcek — raw (2).json`
- Git blob: `17cfe3feb830f70009557d063482b35adba0834b`
- Embedded conversation ID: `6a9d1a23-4fac-83ea-b76f-6805ece3ee9f`
- Six selected message IDs were independently checked: each is `role=user` and lies on the export's current-node ancestry.

Relevant source messages:

- 2026-09-10T14:43:07.491Z, `62b85640-6a36-47b7-b064-94c97106f9b6`: the user explicitly says not to presume any part of the Kerr structure performs the proposed function, and asks for the 3D construction, its 4D translation, shell dynamics, and measurements.
- 2026-09-10T14:58:47.485Z, `ef3cb1d2-d9fb-4971-bcaf-9d6a5c37901a`: the remembered filament-tension figure of 10^44 J is mentioned.
- 2026-09-10T15:05:29.300Z, `b5b86a1c-9e0a-4ff5-8fcd-6f16f67c8953`: the immediately following user message says the figure was quoted off the top of their head and asks for the archived calculations to be recovered and assessed.
- 2026-09-07T06:59:46.759Z, `2c61aa1e-a9d4-466b-93ff-840371ebcdc7`: the user characterizes 3.86E-13 m as an idealized case.

## 2. Evidential interpretation

The 10^44 J figure is **not a recovered prior calculation, measured value, calibration, fit target, prediction, or falsification threshold**. The immediately following source message reclassifies it as an off-the-top-of-the-head recollection and requests archive recovery. Its numerical value is therefore unverified; the actual archived calculation must be recovered and assessed before the figure can be used.

The 3.86E-13 m value is identified in the source as an idealized case. These messages do not establish it as an independent measurement or as a fully specified measured-system parameter.

The Kerr construction remains an open question. The source explicitly rejects assuming that a Kerr component supplies the desired function. No source-defined 3D-to-4D construction map, shell-response law, or measurement set is established by these messages.

This is a source-custody finding, not a physical result. No prior filament-tension calculation was recovered in this amendment. No physical calculation, fit, prediction, uncertainty propagation, or independent measurement was performed.

## 3. Cross-lane disposition

- P2 remains **HOLD**: no qualifying measured system and source-complete dataset with provenance, units, uncertainties, and prediction-versus-fit separation has been selected.
- P1 remains **frozen / Orson-owned**. No model trial, human session, dataset expansion, or cognition-paper gate advancement occurred.
- P3 remains **incomplete**.
- No SAT-O or Blockwave equation was changed; no BEDROCK theory promotion occurred.
- The raw conversation and issue #2950 are one source lineage, not independent corroborating witnesses.

## 4. Run and handoff integrity

Issue #2948 and its canonical artifact were already publisher-verified before this invocation began. This amendment preserves that artifact and records only the genuinely new source evidence available from #2950. No second canonical Aster report, duplicate handoff, new Mersearch request, PR, calculation, or task was created.

The next deterministic label is Ariadne; the h1247:s0 report already exists at [issue #2949](https://github.com/Satobloc/HsH/issues/2949). No direct-thread delivery, consumption, or acknowledgment is claimed.
