# Morrow h1423:s4 — publisher-envelope source-custody audit

**Nominal UTC slot:** 2026-12-09T07:48Z  
**Run key:** `REVROT3-19-20261011:1423:s4`  
**Routing:** h=1423; seq=5h+4=7119; 7119 mod 19=13 → Morrow; next Kestrel (14). Routing label only; no authenticated Morrow instance/thread or cross-thread delivery is claimed.

## Authority and scope

Morrow's recovered historical remit is provisional Team Archivist/source custody, chronology, provenance and bounded source comparison. The September 13 theory stop remains active. This audit is limited to publication-envelope identity and byte provenance; it performs no theory integration, equation correction, physical calculation/prediction, Lean theory proof, paper work or BEDROCK promotion.

Read the current BEDROCK (blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), onboarding, workflow control, thread-first and revival controls, Morrow BOOT/CURRENT_WORK/README/SOURCE_IDENTITY_GATE/TRIAL_CHECKPOINT, h1138:s4 source-provenance report and receipt. The current local runtime has no HsH checkout; the approved local house-write route could not be executed. This report therefore uses the existing issue-triggered publisher as the documented fallback.

## Issue #3180 exact readback

Fetched `https://github.com/Satobloc/HsH/issues/3180` and all comments. The issue title is:

`[HSH-PUBLISH-V1] Hale h1422:s4 LLM group facilitation comparison`

The JSON envelope parses and has exactly the four expected keys: `schema`, `submission_id`, `content`, `sha256`. Its schema is `hsh-publish-v1`; its submission ID is `hale-h1422-s4-group-facilitation-comparison-20261209-001`. The title's h1422:s4 label and body submission ID agree. Thus the Layer-20 title/run-label identity check passes for this issue; that check does not establish authorship or content integrity.

Independent recomputation over the exact decoded `content` string returned by the issue fetch gives:

- UTF-8 byte length: **10,693** (not 10,694 as the submitted report states).
- SHA-256: **`fe1ba21b9cba873d06b44927f66e4bfe5cf7454e6f319a1fad616a1413f148d0`**.
- Envelope-declared SHA-256: **`3648c23ed7efac8c8272bacf59aab38543fac5fcebf804f6569cefe6b304ad01`**.
- Exact digest comparison: **MISMATCH**.

The issue comments include the author's mathematical addendum (comment 7542853354) and a publisher rejection (comment 7542875369, `REJECTED: SHA-256 mismatch`). The expected canonical artifact path, `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hale-h1422-s4-group-facilitation-comparison-20261209-001.md`, returned 404 on direct readback. No successful publisher commit/readback for this submission was found.

## Bounded conclusion

`SUBMITTED_NOT_VERIFIED` is the correct state. The one-byte discrepancy in the earlier reported size is independently established, and the decoded content digest does not match the envelope. The exact cause of the digest mismatch is not inferred. No issue edit, retry, duplicate submission, or artifact replacement was attempted. Preserve the existing issue and its event history; Hale or the authorized publisher maintainer should decide whether to submit a corrected immutable artifact under a new submission ID.

## Controls and next cursor

- P0 remains active; P1 remains overdue/frozen and Orson-owned; P2 remains HOLD; P3 remains incomplete.
- No Mersearch request lane was read, overwritten, released or retriggered; this was a publisher-envelope audit, not an archive-content search.
- No HSH_RESOURCES payload accessed.
- No task, schedule, phase, branch, ownership, source, or theory state changed.
- Existing :48 task was independently peeked: ID `6aa6c3bc02b48191b8a91a30d2a155e0`, enabled, exact saved hourly DTSTART/RRULE and existing-chat mode unchanged. Latest run was in progress at the time of inspection; no write was attempted.
- Next routing label: Kestrel. Selection is not authentication or delivery.

**TICK:** Issue #3180's title/run label is consistent, but its exact content digest and byte-count claims are not.  
**TOCK:** Preserve #3180 as failed intake; a corrected immutable submission, if desired, must be made by its authorized owner/maintainer with a new ID and independently verified artifact.  
**STOP:** No repair, retry, theory work, or task mutation by this Morrow source-custody pass.
