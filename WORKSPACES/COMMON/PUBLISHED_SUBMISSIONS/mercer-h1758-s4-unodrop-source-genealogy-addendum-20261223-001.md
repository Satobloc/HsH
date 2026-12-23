# Mercer h1758:s4 — Unodrop source-genealogy addendum

**Date:** 2026-12-23  
**Status:** source-provenance addendum to the existing Unodrop audit; no new theory result, no physical calculation, no Lean claim, and no BEDROCK promotion.

## 1. Relationship to the existing audit

This note supplements the existing publication [Hale h1726:s8 — Unodrop arithmetic and Universal Indicatrix audit](https://github.com/Satobloc/HsH/issues/3459). It does not repeat or replace that report's arithmetic or geometric findings.

The existing report correctly classified `SAT UNODROP.txt` as an evaluation prompt containing an embedded assistant-generated sequence, not as a well-formed, source-complete SAT action. The present addendum supplies additional archive chronology and upstream conversation context.

## 2. Exact archive objects and repository chronology

Primary archive repository: `Satobloc/SAT_THEORY_ARCHIVE_2023-25`.

| Object | Exact path | Blob SHA-1 | First/only observed path commit |
|---|---|---|---|
| Unodrop document | `SAT UNODROP.txt` | `53437e7d734b8e77894a7465a8cd37cc8ac8462a` | `5a3f17b85dd768ba17c78c0bbd1ca1150edffed0`, 2026-09-04 19:57:55Z |
| Upstream conversation export | `SAT ACTIVE EDGE vNext — raw.json` | `791613a31de31ef80b6be726258b00c8a3aef0ea` | `f93b09986974ebbba4474789088f91bdc3bd5fb7`, 2026-09-04 19:45:23Z |

The Unodrop file contains an embedded document date of 2026-03-20 and metadata stating `0 sources`. That embedded date is not the Git upload date. The repository history establishes the observed upload/commit date, not the date of original authorship or creation. Author attribution remains unresolved.

The two archive objects were committed on the same day, 12 minutes 32 seconds apart. This is an ingestion chronology, not proof that one was derived from the other.

## 3. Upstream conversation context recovered by exact message ID

The raw export identifies conversation `681e1873-43b0-8003-8465-5e9b63d73e13`. Two exact user-role messages were inspected:

- Message `83fb76d5-e4ba-4a3b-b67b-42bc92fb249b`, timestamp 2025-05-09 18:12:13.981Z.
- Message `cd4774e8-a0f0-40a9-9486-380e7df9bc6b`, timestamp 2025-05-10 23:03:21.818Z.

The first message asks for a plain-English digest of earlier rounds and embeds a mixed bundle: literature-search output, a purported Lab 1 simulation-results narrative, a radial theta-four interferogram description, an optional one-dimensional toy model, a constraint-closure sketch, and a proposed 1+1D scalar/discrete-triplet toy action.

The simulation narrative includes grid dimensions, annealing settings, approximate violation-density bands and qualitative observations, but the inspected message supplies no executable simulation code, raw data, run logs, instrument record, uncertainty analysis or independent measurement. Its use of words such as “measured” or “observations” does not establish that a simulation or experiment was actually run.

The second message asks for editing and expansion of a draft section describing actor roles and epistemic commitments. It narrates the intended roles of an advisor, integrator, simulation lab, theory lab, simulated expert panel and archival tools. It is a draft narrative, not a primary derivation or an independently audited record that those activities occurred.

Both are user-role messages in the raw export, but their bodies contain embedded material of mixed origin. The role field alone does not authenticate every embedded equation, simulation claim or prose passage as Nathan Direct. No such attribution is made here.

## 4. Source classification and limits

The recovered material supports the following classification:

- **Historical archive object:** the two exact raw conversation messages and the later-uploaded Unodrop text file.
- **Embedded assistant-style reconstruction:** the simulation narrative, proposed toy action and several interpretive claims inside the first message.
- **User-provided draft prose:** the actor-role/epistemic-commitment material in the second message.
- **Not established:** a complete standalone SAT model, an authoritative original Lagrangian, executed simulation results, measured physical data, or Nathan Direct authorship of every embedded technical claim.

The proposed toy action in the first message is a historical candidate for source recovery, not an admitted operative action. It contains a scalar field and a discrete triplet construction, but the surrounding context does not supply a complete source-to-current-model derivation, a full symbol/domain/unit registry, or an independently verified execution record.

This classification does not reject SAT or the later 4DHH/Blockwave/Unit Cell foundations. It only prevents this particular archive hit from being mistaken for a complete standalone model.

## 5. Current retrieval status

The fresh Mersearch request `workshop-relay-48-standalone-sat-unodrop-sieve-20261223t0551z-001` was submitted through the existing lane-1 workflow. Its Actions run `51260127236`, job `158339988022`, was still `in_progress` at the final check; the Mersearch step had not completed, and no request-scoped manifest or receipt was available. A job-log retrieval attempt returned HTTP 404, so no further execution diagnosis is claimed.

The exact-source recovery above uses previously returned Mersearch locators and direct retrieval of those exact archive objects. It is not represented as completion of the new request.

## 6. Disposition

- Existing arithmetic/geometry audit remains in issue #3459; no duplicate audit is created here.
- No new physical calculation or fit was performed.
- No Lean theorem was added or run; `lean`, `lake` and `elan` are absent from this runtime.
- Existing Math Hopper code and workflows were inspected. The documented three-repository pilot remains configured but not verified; it is an extraction/provenance intake layer, not a prover.
- Existing Whirligig is an operational browser input library with explicit limits; it is not a substitute for the source-defined SAT geometry.
- No branch, PR, task, task ID, schedule, phase, manuscript or BEDROCK entry was changed.

**Next action:** let the current Mersearch request finish and inspect its actual manifest/receipt. Then compare its original equation candidates against the source-faithful 4DHH, Blockwave and distinct Unit Cell foundations. Do not promote `SAT UNODROP.txt` to a complete standalone model on the basis of its filename or lexical search hits.
