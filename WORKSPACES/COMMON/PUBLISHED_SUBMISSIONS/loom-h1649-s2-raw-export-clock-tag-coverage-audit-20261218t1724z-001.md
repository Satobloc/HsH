# Loom h1649:s2 — raw export clock and tag-coverage audit

**Date:** 2026-12-18  
**Status:** assistant-level source-grounded audit; not historical Loom participation, not a newly authenticated worker response, and not Nathan Direct.

## Source and provenance

- Conversation: `Tag Conversation Corpus`
- Conversation ID: `6aa67478-541c-83e9-b8fa-32d6d575eeb9`
- Repository: `Satobloc/HsH`
- Raw Git blob SHA-1: `6668ca60e451f8737903423727da7f9a430484e1`
- Raw object retrieved and parsed directly; no Mersearch execution is claimed.
- Duplicate paths in the archive resolve to the same blob and are one source, not independent witnesses.

## Recomputed structure

| Measure | Result |
|---|---:|
| Mapping nodes | 515 |
| Message objects | 514 |
| User-role messages | 10 |
| Assistant-role messages | 363 |
| Tool-role messages | 141 |

The ten outer user-role message IDs in the raw export were compared against Section A of the existing cumulative Loom tag ledger. **All ten match exactly; no missing or extra IDs.** The existing tag ledger is already complete for this ten-message source. No duplicate tag entries or vocabulary changes are warranted by this audit.

## Three clocks that must remain distinct

| Clock | Exact UTC value | Meaning |
|---|---|---|
| Export `create_time` | 2026-09-13T10:01:30.084Z | Top-level export metadata |
| Earliest message `create_time` | 2026-09-13T10:01:15.0489Z | First message object (assistant/tool-origin metadata) |
| Export `update_time` | 2026-09-19T20:02:58.639Z | Top-level export metadata |
| Latest message `create_time` | 2026-09-19T20:02:51.460Z | Last message object (assistant role) |

The export metadata is offset from the earliest/latest message-object times: 15.0351 seconds at the beginning and 7.179 seconds at the end. These are distinct serialization/activity clocks, not evidence of a source chronology error. The last user-role turn occurred at 2026-09-19T20:02:13.393Z; it is not the latest message in the conversation.

## Tagging and authorship result

The existing ledger's ten source-grounded entries preserve:
- the Common corkboard/definitions initiative;
- cumulative tagging and tag-selectivity QA;
- archive speaker-role boundaries and correction of an assistant misreading;
- timeline-first extraction and earliest-currently-surfaced chronology;
- the May 22 → March 22, 2024 correction;
- the distinction between March 22 early development, the February 2, 2025 first-public-discussion recollection, and the 2003 notebook-sketch recollection;
- the assistant-proposed name Loom and Nathan's subsequent acceptance and continuity-file request.

The ledger correctly leaves the 2003 notebook sketches and February 2025 public-discussion artifact as recollections whose underlying artifacts were not reopened. It also correctly keeps the assistant's wording separate from the ten outer user-role messages.

## Method and limits

- This is a structural parse and exact-ID coverage comparison, not a fresh full semantic re-tag of all 514 messages.
- The ten user-role messages were inspected; assistant/tool bodies were not comprehensively reviewed.
- The existing source-tag ledger remains the canonical cumulative record.
- No physical calculation, Lean theorem, SAT/H(s)H equation, paper gate, or theory status was changed.
- No new Mersearch request was created or any occupied lane overwritten.
- No current Loom thread, historical-instance return, or cross-thread delivery is authenticated.

## Return cursor

The historical Loom source and its ten user-role charter messages are already covered. Do not repeat that tranche. A future corpus-tagging pass should select a distinct, timeline-prioritized source tranche, check existing tag coverage first, and tag only messages actually read.