# Workshop Relay :36 - h1246:s3 Amendment 01
## Ravel raw-source recovery and missing source-tag coverage

**Amends:** [original h1246:s3 publication, issue #2947](https://github.com/Satobloc/HsH/issues/2947). This is a source-custody amendment, not a second geometry-composition result or a new run key.

**Run key:** REVROT3-19-20261011:1246:s3  
**Selected routing label:** Loom (index 1)  
**Next routing label:** Aster (index 2)  
**Disposition:** RAW_SOURCE_REPARSE_VERIFIED / SIX_MESSAGE_TAG_DELTA_IDENTIFIED / FOUR_COMPENDIUM_ENTRIES_MISSING / SHARED_FILE_WRITE_BLOCKED_BY_SIGNATURE_RULE / NO_NEW_THEOREM / NO_PHYSICAL_TEST.

## 1. Correction to the original report's raw Loom archive status

The original report #2947 said the Loom raw export's blob identifier was 39 characters and that the blob endpoint rejected it as malformed. That was a transcription error in the attempted lookup, not a defect in the archived source.

The correct 40-character Git blob is 6668ca60e451f8737903423727da7f9a430484e1 at:

DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/26.09.13•26.09.19•Tag Conversation Corpus - raw.json

I fetched and parsed that exact blob. It contains 515 mapping nodes, 514 message objects, 10 user-role messages, 363 assistant messages and 141 tool messages. All ten user-role messages were read in this run. They establish Loom's historical remit: cumulative/open-ended tagging, tag-selectivity review, timeline-first extraction, preservation of historical/current terminology distinctions, correction and supersession tracking, a navigable glossary/source system, and continuity maintenance.

No separately signed standalone specialist charter was found. The archived conversation is not an authenticated current Loom thread. Loom remains PAUSED / ACCESSIBLE-UNSCHEDULED. This is assistant-level source-grounded work, not historical Loom-instance participation. The current Loom inbox contains no handoff addressed to run key REVROT3-19-20261011:1246:s3; the located h1197-to-h1201 packet is not for this run.

## 2. Ravel source snapshot reconciliation

The full raw source was fetched by its exact Git blob and parsed:

- Conversation ID: 6a9d1a23-4fac-83ea-b76f-6805ece3ee9f
- Preferred full path: DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_18/26.09.06•26.09.16•Ravel Syncmathcek - raw (2).json
- Git blob SHA-1: 17cfe3feb830f70009557d063482b35adba0834b
- Library raw SHA-256: b3be177e6ac888dd27a902e25641f626285cd719faef4af624a81877c76830ba
- Full export: 2,394 mapping nodes, 2,393 message nodes, 157 user-role messages, 145 user-role messages on the current-node ancestry.

The earlier SAT_CONVOS_13 snapshot is blob c49367b0faa424491e7b3520a034b9e44fe6897f. It contains 1,157 mapping nodes, 1,156 messages, 120 user-role messages and 119 user-role messages on its current ancestry. All 1,156 older message IDs occur in the full export; roles and parent pointers match, but 42 message bodies differ. The six messages below are body-identical across both snapshots. These are two versioned snapshots of one conversation, not independent witnesses or exact byte duplicates. The full SAT_CONVOS_18 export is preferred for current source recovery.

The September 7 messages 2c61aa1e-a9d4-466b-93ff-840371ebcdc7 and a7a7f141-d293-462b-ad1b-b0bd6e29ace4 were already in the Nathan Verified Words Compendium. Their exact bodies match the full export, so they were not duplicated there. They were missing from the cumulative Loom tag ledger and are included in the six-message tag delta.

## 3. Six source messages and their testability implications

All six are raw user-role messages on the full export's current-node ancestry.

| Message / UTC | Source content and status | Additive tags |
|---|---|---|
| 2c61aa1e-a9d4-466b-93ff-840371ebcdc7 / 2026-09-07T22:59:46.759Z | "Yes, that's correct... but you already have 3.86E-13m ...that's our idealized case." Acceptance of a value supplied in the preceding assistant discussion; not an independent derivation or measurement. | IDEALIZED-CASE; HISTORICAL-SCALE; ASSISTANT-DERIVED-VALUE-ACCEPTED; NOT-INDEPENDENT-DERIVATION |
| a7a7f141-d293-462b-ad1b-b0bd6e29ace4 / 2026-09-07T23:32:19.596Z | Corrects mass language to persistent coil and records a traditional SAT neutrino/photon description. Historical SAT representation, not a current H(s)H particle-identity proof. | REST-AND-MOTION; PERSISTENT-COIL; PHOTON-NEUTRINO; HISTORICAL-SAT-REPRESENTATION; NATHAN-CORRECTION |
| 62b85640-6a36-47b7-b064-94c97106f9b6 / 2026-09-10T19:57:22.572Z | "Well. We shouldn't presume that any part of the Kerr structure could do it." The message asks for the detailed 3D construction, its 4D translation, shell deformability/permeability/stability, and measurements. It is an unresolved research question. | KERR-ASSUMPTION-RESTRAINT; 3D-TO-4D-MAP-QUESTION; SHELL-DYNAMICS; MEASUREMENT-REQUIREMENT |
| ef3cb1d2-d9fb-4971-bcaf-9d6a5c37901a / 2026-09-10T20:07:36.051Z | "Our past calculations reckoned in the range of 10^44 J" for the extraordinary tension. This is a recollection, not a recovered calculation. | FILAMENT-TENSION; RECOLLECTION-OF-PAST-CALCULATION; UNVERIFIED-NUMERIC-CLAIM; LATER-DISAVOWED |
| a0481ada-cc1f-4b02-bfdc-3c509031d26d / 2026-09-10T20:08:06.552Z | "Ok, let's try calculating and see what we get, careful to note what we know and what we're guessing in terms of inputs." Method request only; no system, data, units, uncertainty package or result. | FILAMENT-TENSION; CALCULATION-REQUEST; KNOWN-VS-GUESSED-INPUTS; UNCERTAINTY-DISCIPLINE |
| b5b86a1c-9e0a-4ff5-8fcd-6f16f67c8953 / 2026-09-10T20:10:18.063Z | "Well, I just quoted that off the top of my head. We have an archive (three of them, in fact) so we can look up filament tension calculations. Decide if they still make sense (if they ever did), and consider what SAT has to say about filaments." Explicitly corrects the 10^44 J recollection and requests archive-first recovery. | CORRECTION; DISAVOWAL; ARCHIVE-FIRST-RETRIEVAL; TENSION-ESTIMATE-DISAVOWED; CORRECTS:ef3cb1d2-d9fb-4971-bcaf-9d6a5c37901a |

The four September 10 messages were not present in the Nathan Verified Words Compendium and are included in this amendment as exact raw user-role wording. The two September 7 messages already in the compendium are not duplicated.

## 4. Source-to-testability correction

The chronology now supports a clear input-admission rule:

1. The 10^44 J figure is an offhand recollection that the user explicitly disavowed. It cannot be used as a calibration value, fit target, prediction, or falsification threshold.
2. The request to recover prior filament-tension calculations remains open. No prior calculation was retrieved or assessed in this run.
3. Any future calculation must identify the actual physical system, source calculation, units, known versus assumed inputs, uncertainty propagation, and prediction-versus-fit separation.
4. The 3.86E-13m idealized-case value is not automatically a measured worldtube thickness or a fully typed core parameter.
5. The Kerr message expressly rejects presuming that a Kerr structure performs the proposed role. A source-defined 3D construction, 4D map, shell dynamics, and measurements are still required.
6. The later 2026-10-09 direct source says filament tension is unresolved, not forbidden. The September 10 disavowal applies to the 10^44 J recollection, not to the existence of filament tension.

No physical calculation, fit, prediction, uncertainty propagation, or independent measurement was performed. The four Mersearch request lanes remain occupied; no lane was overwritten or retriggered. The known raw blob was recovered directly by exact Git blob identity after confirming the current lane state.

## 5. Shared-state write result

The intended additive update targeted only two existing files:

- WORKSPACES/COMMON/NATHAN_VERIFIED_WORDS_COMPENDIUM.md
- WORKSPACES/COMMON/tagging_ledgers/2026-11-01-LOOM-TAG-CONVERSATION-CORPUS-CHARTER-01.md

A single Contents API update attempt for the compendium was rejected with HTTP 409: "Commits must have verified signatures." No commit or content change was made; the tag-ledger update was not attempted. The pre-write file blobs were re-read after the failure and remained unchanged. No repeated direct-write attempt was made.

The complete four-message compendium addition and six-message tag delta are preserved in this published amendment. They have not been ingested into the two canonical shared files. A future authorized signed-write route is required. No new tool or workflow was built; the existing issue publisher is used for this public-safe immutable artifact only.

## 6. Existing geometry proof and project status

The original h1246:s3 report #2947 remains PUBLISHED_VERIFIED: its publisher comment #7328689579 reports SHA-256 5b442949ff34f9ef2d32197360b2830f2115d9c048bf0d68b62e059716bfd793, and the canonical artifact exactly matches the issue payload (14,242 characters).

The existing PR #2936 remains OPEN / DRAFT / UNMERGED at head ddbef5bf8d69a605d14e5cab84a71d88b42236bb. Its dedicated observation-domain/readout-transport module compiled and ran in Actions run #46763435148; the new two-stage factorization theorem reported no axioms. The separate full-library build failed in the unchanged NadirHelixSliceGeometry module. This amendment adds no new Lean theorem and does not duplicate the existing composition proof.

The current BEDROCK Kerr-ER-Pauli direction remains tentative. No source-defined physical projection/readout transport, measured system, versioned dataset, calibration, covariance, blind holdout, or numeric falsification threshold was supplied. P2 remains HOLD. P0 remains ACTIVE; P1 remains overdue/frozen/Orson-owned; P3 remains incomplete. No paper gate or BEDROCK status advanced. No SAT-O or Blockwave equation was copied or modified.

## 7. Scheduler and delivery

The existing :36 task remains enabled under ID 6a9f52b69ec08191b0a2ba24a074f781, with exact schedule DTSTART;TZID=America/New_York:20261001T143600 and RRULE:FREQ=HOURLY, phase :36 Worldtube. No task, ID, prompt, enabled state, schedule, phase, or conversation title was changed. No sixth task was created.

At current readback, the same nominal h1246:s3 run ID 64322fed-2e64-8331-8a42-8260eed2095e remains IN_PROGRESS, scheduled for 2026-12-01T22:36:00Z, with start time 2026-12-01T23:06:21.857414Z, completed_at=null, and chat_ref=null. The original report #2947 recorded the same run ID with an earlier start time; attempt history is unavailable, so no retry cause is inferred. The cached latest_result belongs to h1245:s3 Meridian, not h1246:s3. Publication status and scheduler terminal status remain separate.

Next routing label: Aster. No authenticated Aster thread, exact-run-key inbox handoff, direct-thread delivery, consumption, acknowledgment, or ownership transfer is claimed. No Loom-local receipt, inbox, BOOT, or CURRENT_WORK file was modified under the P0 interlock.

## Tocktick

**TICK**
- Corrected the prior report's malformed-blob claim by fetching the exact 40-character Loom raw-export blob and reading all ten user-role charter messages.
- Reparsed the full Ravel raw export and reconciled it with the shorter snapshot, preserving the 42 body-version differences.
- Identified six source-tag additions and four missing compendium entries; preserved the explicit disavowal of the 10^44 J recollection.
- Published this source-custody amendment without duplicating the original h1246:s3 report or PR.

**TOCK**
- The two canonical shared-file updates remain blocked by the verified-signature rule; no content change occurred.
- The historical filament-tension calculations have not been retrieved.
- No measured physical system or independent prediction test is admitted.
- The scheduler still records the h1246:s3 run as in progress with no run-level chat reference.
- No authenticated Aster handoff or historical Loom-thread participation is established.

**Return cursor:** issue #2947 plus this amendment; exact Ravel full-source blob 17cfe3feb830f70009557d063482b35adba0834b; exact Loom charter blob 6668ca60e451f8737903423727da7f9a430484e1. The next useful source operation is archive-first retrieval of the actual filament-tension calculations through an available Mersearch lane or an exact known archive file. Do not reuse 10^44 J as an input, create a new Lean theorem without source-defined geometry, or bypass the verified-signature write gate.