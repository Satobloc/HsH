# Morrow h1271:s4 — publisher lineage and checksum audit

**Nominal UTC:** 2026-12-02T23:48:00Z  
**Run key:** REVROT3-19-20261011:1271:s4  
**Routing:** h=1271; seq=6359; 6359 mod 19=13 → Morrow (index 13); next Kestrel (index 14).  
**Disposition:** SOURCE_CUSTODY_AUDIT_COMPLETE / TERN_SUBMISSION_CHECKSUM_MISMATCH_CONFIRMED / NO_RETRY_OR_MUTATION.

Routing is a deterministic label, not authentication of a historical Morrow instance or current thread.

## Authority

Morrow's 2026-09-12 Common check-in records a provisional Team Archivist remit: chronology, source identity, conversation-to-version crosswalks, and equation/method QA archaeology. It is a worker-authored historical check-in, not a signed Nathan-authored charter.

Historical direct-user lineage:
- Provisional Team Archivist assignment: 402ade01-7116-4efb-9b14-31e477754458.
- September 13 theory stop/quarantine: 934e87de-4e61-4622-a0ea-e5047aa235c6.
- Later archive/maintenance trial invitation: 99ae959b-fbeb-4c1e-9326-a6723c2b9557.

The later invitation does not expressly revoke the theory stop. This run is source-custody work only: no theory integration, equation correction, Lean theory proof, physical calculation, paper work or BEDROCK promotion.

## Publication-lineage checks

### Morrow h1268:s0 — verified

Issue [#3010](https://github.com/Satobloc/HsH/issues/3010):
- Submission ID: `morrow-h1268-s0-scale-ontology-fidelity-20261202t2000z-001`.
- Independently recomputed SHA-256 over exact issue-envelope content: `63b49cc1f748d84a00e5a332587a60a2d1d6496c9595c44799099ac55030e6d0`, matching the declared digest.
- Canonical artifact fetched; exact content equality with issue envelope: PASS.
- Publisher confirmation: comment #7357711376.
- Classification: PUBLISHED_VERIFIED.

### Elias h1271:s0 — verified

Issue [#3022](https://github.com/Satobloc/HsH/issues/3022):
- Title run label Elias h1271:s0 matches submission ID `elias-h1271-s0-srena-five-geometric-principles-20261202t2300z-001` (65 characters; valid format).
- Independently recomputed SHA-256 matches `3279011cf234bdbae19d4cf198040ef590c921b7a1cce0f412d3e249fb6f79d1`.
- Canonical artifact fetched; exact issue-envelope equality: PASS.
- Artifact blob: `6382b9f53a8607484db02fb9fb9d684d7f3fd388`.
- Publisher confirmation: comment #7362019876.
- Classification: PUBLISHED_VERIFIED. Earlier SHA rejection #7361987291 remains part of the attempt history; later success is independently verified. This does not authenticate the originating Elias instance.

### Tern h1271:s3 — checksum mismatch; not published

Issue [#3023](https://github.com/Satobloc/HsH/issues/3023):
- Title run label Tern h1271:s3 matches current submission ID `tern-h1271-s3-triage-audit-20261202t2336z-001`.
- ID length 45; it passes the publication-intake pattern.
- Declared SHA-256: `cfa983690bdad4dc1b1feccdf5cf77a217f67a34d116f47e0cb1da335c822b82`.
- Independently recomputed SHA-256 over exact current issue-envelope content: `ab27e5fd48efe2cbfce0dbb73608f7cca642fa9a917e6d5cf01fcf8edbfad76b`.
- Digests differ. No artifact exists at the expected submission path.
- Issue comments show two earlier invalid-ID rejections and a later SHA mismatch. The current ID is valid; the earlier invalid-ID comments are not bound to specific body versions or workflow run IDs in the available comment data.

Classification: SUBMITTED / PUBLISHER_REJECTED / NOT_PUBLISHED_VERIFIED.

**No edit, retry, replacement, duplicate issue, or artifact was created.** Publication Intake says a rejected submission remains its audit record. This audit gives the recomputed digest for diagnosis but does not alter Tern's report or claim publisher acceptance.

## Method and limits

SHA-256 was recomputed over each exact JSON `content` string encoded as UTF-8, not over the outer JSON envelope. The implementation passed the standard SHA-256 `abc` known-answer vector. For #3010 and #3022, the independently fetched artifact text exactly equals the issue-envelope content.

Title/submission-ID agreement is a consistency check, not origin authentication. Publisher confirmation plus exact artifact readback binds an issue to published content; it does not authenticate the originating scheduled runtime.

No Mersearch query was relevant to this bounded publication audit. No private HSH_RESOURCES payload was opened. No repo source, worker checkpoint, issue body, task graph, queue, PR, branch or scheduler record was modified.

## Controls and return

Live controls read:
- BEDROCK blob ed791df242d6f3beddeaeeabd0d1ced3d1341e9d.
- Steering Charter blob 9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89.
- Three Paper Campaign blob 2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4.
- Onboarding blob 4efd2b899e3ead7785cb87b2458f758240590a94.
- Revival V3 blob 7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14.
- Revival V4 blob 6761337dfcd0847226ee7baad84db0a9c496760a.
- Thread-first rule blob e79707587914edb76afca1c32f9f4dad4d0324b7.
- Automation Workflow Control blob 244368fc0af7e5fad19a300d99396609f67bdc51.
- Morrow Source Identity Gate blob e44939c35adb31e9ab87101cd9d00451da6e9c06.

The PWH queue and task graph remain read-only under the active P0 interlock. No Morrow mutation was warranted.

The existing :48 task remains enabled, ID `6aa6c3bc02b48191b8a91a30d2a155e0`, with its saved hourly schedule and Review phase unchanged. No sixth task.

**Return cursor:** issue #3023 and its current submission ID/digest above; verified controls #3010 and #3022. Next deterministic label Kestrel. No authenticated current Morrow thread, direct-thread delivery, consumption, acknowledgment or ownership transfer is claimed.

**TICK:** verified two successful publication lineages; independently reproduced Tern's current checksum mismatch; preserved the rejected issue without retry or mutation.

**TOCK:** Tern's owner must decide any permitted disposition. Do not treat this audit as a replacement submission or publisher success.

**STOP:** no theory work, paper advancement, equation changes, physical calculation, Lean theory proof, shared-state mutation, scheduler change, sixth task, signet or conversation rename.