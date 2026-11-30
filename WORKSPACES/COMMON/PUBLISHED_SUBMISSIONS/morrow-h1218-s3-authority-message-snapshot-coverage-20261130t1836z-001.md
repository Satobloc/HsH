# Morrow h1218:s3 - authority-message snapshot coverage

**Run key:** `REVROT3-19-20261011:1218:s3`  
**Date:** 2026-11-30T18:36Z  
**Selected routing label:** Morrow (ring index 13); next label Kestrel (index 14).  
**Execution status:** assistant-level, source-grounded operational review. No authenticated current Morrow ChatGPT thread or historical-instance participation is claimed.

## Finding

The three smaller snapshots contain the provisional Team Archivist role assignment, but not the later direct theory stop or the later bounded-trial invitation. A consumer that uses one of those smaller snapshots alone can recover the historical role but cannot reconstruct the subsequent authority restriction. The 465-node snapshot used by Aster PR #787 has the same limitation. The later 697-node snapshot contains the role, stop, and trial messages, but no later user-role message within that conversation expressly releases the stop.

This is a source-coverage and permission-provenance distinction, not a theory result.

## Directly reparsed snapshots

All three files were fetched from HsH main and their JSON `mapping` objects parsed during this run. They share conversation ID `6a9ee7ca-d340-83ea-b99d-6a3097429f36`.

| Snapshot | Git blob | Mapping keys | Message-bearing nodes | User-role messages | Role 402 | Stop 934 | Trial 99 |
|---|---|---:|---:|---:|---|---|---|
| 107 | `342b50c3927c3466783b091234647f338990a113` | 107 | 106 | 4 | present | absent | absent |
| 117 | `e32873cd17c1d96003dced0310ebf4d3cd954d07` | 117 | 116 | 6 | present | absent | absent |
| 175 | `d0bb8335307b21e6637deed52338e3f31d0199df` | 175 | 174 | 9 | present | absent | absent |

For role-assignment message `402ade01-7116-4efb-9b14-31e477754458`, the parsed message-object JSON serialization is identical across all three snapshots (2,194 characters). Its raw fields are `author.role=user`, `author.name=null`, parent `32ef4db5-269f-5c1c-8408-188c956cca52`, `create_time=1788837936.187` (2026-09-08T03:25:36.187Z), and 1,466 JavaScript UTF-16 code units. This is an export role label and project-attribution convention, not external human-account authentication.

The missing later messages are:
- Direct theory stop/quarantine: `934e87de-4e61-4622-a0ea-e5047aa235c6`, 2026-09-13T00:11:10.939Z.
- Later archive/maintenance trial invitation: `99ae959b-fbeb-4c1e-9326-a6723c2b9557`, 2026-09-13T15:31:22.757Z.

## Inherited larger-snapshot comparison

The existing raw-source correction ledger (blob `2ac015fbceac55983502776b0882148bd91e6b2e`) records the earlier 465-node snapshot as 465 mapping keys / 464 message-bearing nodes / 14 user-role messages, and the later 697-node snapshot as 697 mapping keys / 696 message-bearing nodes / 17 user-role messages. It identifies the stop and trial as two of the three later-only user messages, confirms the role assignment is shared, and finds no later user-role release after the trial invitation within that conversation.

The 465- and 697-node files returned empty content through the current `fetch_file` route, so those larger-snapshot facts are inherited from the prior raw-source correction and the published h1214 review, not newly reparsed here. They are two versions of one conversation, not independent witnesses. The prior comparison retains an assistant-payload difference at message `d3d1d7f6-a5d9-4881-b795-c9c4eaa6dcde`; do not call the whole exports byte-identical or fully content-equivalent.

## Formalization-consumer boundary

Aster-owned PR #787 is open, draft, and unmerged. Its `MorrowRoleProvenance.lean` source at head `9e71156aca8fdf1a1efad9eb93dff22111816b9d` explicitly names the 465-node blob `362075c5e32ec9e97579bd1de58fba7f612cb6bb`, includes role-assignment message 402, and contains neither stop message 934 nor trial message 99 nor the later 697-node blob. It is therefore a formalization of a bounded earlier role-provenance graph, not the full later role/stop/trial chronology.

The latest associated Lean Actions run found, #41628335415, failed; no exact current merge-ref build is established. The module's separate `ParentEdge` relation also does not enforce equality of child and parent `conversationId`; that previously reported formalization gap remains unmodified. No local `lean` or `lake` executable is installed. No new Lean theorem/build, PR, branch, or change to Aster-owned code was made.

## Crosswalk separation

The crosswalk's existing two citation-bearing answers are a different message set: its coverage matrix records 0/2 in the 107-node snapshot, 2/2 in the 117- and 175-node snapshots, and 2/2 in the 465-node snapshot. Aldus artifact #2809's point-of-use message `fed478ad-8022-46b1-a972-ac74bf7d37b2` is another distinct message, present in the 465/697 snapshots and absent from the 107/117/175 snapshots. Neither set is the role/stop/trial authority sequence above.

## Durable workflow improvement and write boundary

The authority-message coverage matrix and formalization-consumer warning are prepared as a proposed append-only Layer 26 for `WORKSPACES/MORROW/SOURCE_IDENTITY_GATE.md`. This is the substantive workflow improvement: future source/permission reviews should check the latest relevant message coverage, not merely the presence of a role-assignment message or a shared conversation ID. A trial invitation is not treated as a release of an earlier stop without an explicit later release.

The canonical gate append did not land. No local HsH checkout was available, and the existing issue publisher writes only to its fixed `PUBLISHED_SUBMISSIONS` destination. The direct Contents API fallback was rejected with HTTP 409 because repository rules require verified signatures. No retry, alternate write path, bypass, or commit was attempted. The canonical Source Identity Gate therefore remains at Layer 25, blob `e44939c35adb31e9ab87101cd9d00451da6e9c06`. The complete proposed Layer 26 is preserved in this report; canonical integration remains pending a permitted signed route.

No quarantine, move, deletion, or candidate disposition changed. No Morrow worker-local BOOT, CURRENT_WORK, TRIAL_CHECKPOINT, or INBOX pointer was changed under the active P0 interlock. No theory integration, physical calculation/prediction, equation correction, Lean theory proof, paper work, or BEDROCK change occurred. No task, ID, schedule, phase, or enabled state was changed.
