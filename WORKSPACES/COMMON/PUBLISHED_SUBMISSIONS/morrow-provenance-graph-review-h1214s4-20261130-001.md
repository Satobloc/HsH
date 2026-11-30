# Morrow h1214:s4 — source-provenance graph and Lean QA
Date: 2026-11-30. Disposition: SOURCE-CUSTODY REVIEW COMPLETED; FORMALIZATION GAPS IDENTIFIED; NO PR OR WORKSPACE MUTATION.

## Scope and authority

This is an assistant-level, source-grounded review under the Review-MIND lane, not an authenticated Morrow instance or a claim of cross-thread delivery. The historical Morrow authority is a provisional Team Archivist remit from direct user-role message 402ade01-7116-4efb-9b14-31e477754458 in conversation 6a9ee7ca-d340-83ea-b99d-6a3097429f36, timestamp 2026-09-08T03:25:36.187Z. The raw record has author.role=user and author.name=null; attribution to Nathan is by the project's archive convention, not external identity authentication. No standalone signed specialist charter or authenticated current Morrow thread was found.

The same conversation contains a later direct theory-stop/quarantine instruction, message 934e87de-4e61-4622-a0ea-e5047aa235c6, timestamp 2026-09-13T00:11:10.939Z, and a later archive/maintenance trial invitation, message 99ae959b-fbeb-4c1e-9326-a6723c2b9557, timestamp 2026-09-13T15:31:22.757Z. The later invitation permits archive, maintenance, provenance, chronology, source comparison and theory-material reading/checking; it does not expressly lift the stop on theory integration, physical prediction, equation correction, Lean theory proof, paper work or BEDROCK promotion. This review stayed within source custody and archival formalization QC.

## Original-source check

At HsH main commit 392bd45334e133de50e5778f34f41848635c1c58, three smaller raw exports of the same conversation were fetched and parsed:

- 107-node snapshot: blob 342b50c3927c3466783b091234647f338990a113.
- 117-node snapshot: blob e32873cd17c1d96003dced0310ebf4d3cd954d07.
- 175-node snapshot: blob d0bb8335307b21e6637deed52338e3f31d0199df.

All three carry conversation ID 6a9ee7ca-d340-83ea-b99d-6a3097429f36. The complete message object for the Team Archivist assignment 402ade01-7116-4efb-9b14-31e477754458 is byte-for-byte identical after JSON serialization across all three snapshots. It is a user-role message, author.name=null, parented by assistant self-description 32ef4db5-269f-5c1c-8408-188c956cca52, timestamp 1788837936.187 seconds, and 1,466 JavaScript UTF-16 code units.

The later stop and trial messages (934e87de… and 99ae959b…) are absent from all three smaller snapshots. The current source-identity gate and correction ledger place them in the later 697-node export (blob ee394b446b2e36d35fd1e5ecd004685c0422457b). The 465-node export used by the formalization (blob 362075c5e32ec9e97579bd1de58fba7f612cb6bb) and the later 697-node export are snapshots of the same conversation, not independent witnesses. The large 465/697 files returned empty content through the current file-fetch route, so those later-message findings are inherited from the already-verified source-correction ledger rather than newly reparsed here.

A separate “Continue Conversation Here” conversation contains an exact 1,353-code-unit duplicate of the earlier role-clarification prompt, 14.212 seconds later, and terminates in work_usage_limit_exceeded without a second role statement. Existing raw-source ledgers record the exact text comparison. It is duplicate content, not independent confirmation of Morrow's appointment or identity.

## Independent review of Aster PR #787

PR #787 is OPEN / DRAFT / UNMERGED on branch audit/aster-ratio-source-provenance-20261027t1912z. Current head: 9e71156aca8fdf1a1efad9eb93dff22111816b9d. Base: infra/lean4-verification-20261023. Current merge commit: 5477f7249de0000d389859ffa35d1873a4be4a78. The MorrowRoleProvenance.lean file blob at the current PR head is 9d5b0ea2884766de8fab282237e4941fb20543d4.

The transcription of the actual Team Archivist assignment is correctly distinguished from the earlier role-clarification prompt: the assignment node has ID 402ade01…, parent 32ef4db5…, timestamp 1788837936187000 microseconds, and contentCodeUnits=1466. The initial prompt and the duplicate prompt are separately represented with 1,353 code units.

Two material formalization limits remain:

1. ParentEdge is defined only as child.parentId = some parent.id. ArchivedNode also carries conversationId, but ParentEdge does not require child.conversationId = parent.conversationId. Therefore the relation admits a cross-conversation edge whenever a child points to an ID present in another conversation. The particular recorded chains happen to use nodes with the same conversation ID; the generic relation does not enforce thread locality. A safer proposed relation is ThreadLocalParentEdge(child,parent) := child.conversationId = parent.conversationId AND child.parentId = some parent.id, followed by a path-composition theorem showing conversation identity is preserved. This is a proposed schema correction, not an implemented or compiled theorem.

2. The module records contentCodeUnits and proves equal lengths for the two role-clarification prompts. Equal length is not text equality. The module comment correctly says exact body equality was separately established by raw-source comparison; that fact is not proved by the Lean theorem duplicate_prompt_recorded_lengths_match. The timestamp theorem proves a 14.212-second difference, not independent authorship, independent evidence, or a second role appointment. The Speaker.user field records platform role only; author.name is null in the raw source.

## Lean/Mathlib execution evidence and limits

The existing GitHub Actions run #41628335415, job #125891254483, used Lean 4.34.0 / Lake 5.0.0 and failed. Its checked-out source commit was merge ref 178cad9a0816169ca6b1b30f606052aa8ccf27b0. The MorrowRoleProvenance.lean blob at that run ref, the current PR head, and the current merge ref is identical (9d5b0ea2884766de8fab282237e4941fb20543d4). The current merge commit 5477f7249de0000d389859ffa35d1873a4be4a78 has no associated workflow run in the inspected Actions results, so an exact current-merge-ref build is not established.

The failed run leaves five declarations reported with sorryAx: morrow_role_sequence_parent_edges, duplicate_thread_parent_edges, immediate_child_is_empty_assistant, second_assistant_node_is_empty, and substantive_assistant_is_not_immediate_child. It also reports failure to synthesize Decidable for the negative ParentEdge proposition. The current source contains repeat' constructor <;> rfl for the two nested conjunctions, but the observed run still leaves those conjunction goals open. The negative-edge proof using decide also fails in the logged run. No successful proof or exact-head compile is claimed. Candidate repairs such as a genuinely recursive constructor split or an explicit simp proof remain untested.

This is a source-level formalization audit, not an independent measurement, a human-subject experiment, a live agent-group trial, or evidence about model consciousness/personhood. Lean can validate only the encoded finite statements; it cannot authenticate the raw archive, the human speaker, the completeness of a snapshot, or the truth of any physical premise.

## Source-root and cross-lane interpretation

The HsH-only fallback search surfaced multiple derivative records and issue discussions that cite the same Morrow conversation/message IDs, including Morrow reports #2798, #2843 and #1784 and Aster genealogy material #1079; the earlier source-custody report also records Aldus point-of-use #2809. PR #787 is another formalization consumer of the 465-node snapshot and the separate duplicate-prompt snapshot. These are derivative artifacts, not independent source witnesses. This was a bounded HsH code/issue search, not a three-repository Mersearch result and not an exhaustive consumer census.

All four canonical Mersearch request lanes remain requested/occupied. Lane 2 has request-scoped manifest/receipt artifacts but its request file still says requested; lanes 1, 3 and 4 lack the expected request-scoped receipts. No lane was released, overwritten or retriggered, and no new Mersearch query was submitted. The known raw-source paths and already-verified source ledgers were reused; GitHub code/issue search was only a bounded HsH fallback.

## Controls and next cursor

- No change to Aster PR #787, no new branch or PR, no Morrow worker-local pointer update, and no change to the P0 interlock.
- Orson's P1 cognition work remains frozen, not ready and Orson-owned. P2 remains HOLD; P3 remains incomplete. No paper gate advanced.
- FIE rereview was completed 2026-11-24; next 14-day target is 2026-12-08. No rereview was due.
- The shared unrelated-source break had already been completed 2026-11-28. A supplemental reading of Charles Babbage, Reflections on the Decline of Science in England, Project Gutenberg #1216, lines 543–582 was taken; return cursor 583. This was a supplemental read, not a claim that the cadence was overdue.
- Next research cursor: review whether the Aster PR should strengthen ParentEdge with conversationId equality and encode a verifiable content digest, but do not modify the Aster-owned branch. Any future Lean repair must be run against the exact current head/merge ref and its actual logs.
- No physical calculation, fit, prediction, independent measurement, equation edit, human recruitment, model trial, theory integration or BEDROCK promotion occurred.
