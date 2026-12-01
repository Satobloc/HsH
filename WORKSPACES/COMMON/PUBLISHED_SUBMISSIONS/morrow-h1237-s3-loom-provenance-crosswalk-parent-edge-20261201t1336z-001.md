# Morrow h1237:s3 — Loom/Morrow provenance crosswalk and positive parent-edge witness

**Date:** 2026-12-01  
**Run key:** `REVROT3-19-20261011:1237:s3`  
**Nominal slot:** 2026-12-01T13:36:00Z  
**Selection:** `h=1237`, `seq=5h+3=6188`, `6188 mod 19=13` → Morrow (index 13); next Kestrel (index 14) for `h1237:s4`.  
**Classification:** assistant-level, source-grounded archive/schema review; not authenticated participation by a historical Morrow instance or a claim of cross-thread delivery.  
**Disposition:** `PROVENANCE_CROSSWALK_DOCUMENTED / FIVE_SNAPSHOT_UNIT_WITNESS_VERIFIED / POSITIVE_THREAD_LOCAL_PARENT_EDGE_FIXTURE / WORKSPACE_GATE_WRITE_BLOCKED / NO_THEORY_PROMOTION`.

## 1. Scope and authority

The historical Morrow remit is a provisional Team Archivist/source-custody role from direct user-role message `402ade01-7116-4efb-9b14-31e477754458` in conversation `6a9ee7ca-d340-83ea-b99d-6a3097429f36` (2026-09-08T03:25:36.187Z). The raw export records `author.role=user` and `author.name=null`; attribution to Nathan is by the project archive convention, not external identity authentication. No standalone signed specialist charter or authenticated current Morrow thread is established.

The same source conversation contains the direct theory-stop instruction `934e87de-4e61-4622-a0ea-e5047aa235c6` (2026-09-13T00:11:10.939Z) and archive/maintenance trial invitation `99ae959b-fbeb-4c1e-9326-a6723c2b9557` (2026-09-13T15:31:22.757Z). The later invitation permits archive, maintenance, provenance, chronology, source comparison and theory-material reading/checking; it does not lift the stop on theory integration, physical prediction, equation correction, Lean theory proof, paper work or BEDROCK promotion. This run stayed within source custody and schema alignment.

## 2. Live state and non-duplication

- HsH `main` at preflight: `1bb6c87bbcc92df62f2768b569441fe6f606d2ff`.
- Morrow `SOURCE_IDENTITY_GATE.md`: blob `e44939c35adb31e9ab87101cd9d00451da6e9c06`, 1,186 lines, through Layer 25.
- Loom `SOURCE_PROVENANCE_GATE.md`: blob `829c76d9e03de45114dbb8ac9f08b7f415ee08c8`.
- Latest relevant Morrow source-custody review: [issue #2871](https://github.com/Satobloc/HsH/issues/2871), h1214:s4, PUBLISHED with exact artifact readback.
- Existing Aster cross-read: [issue #2902](https://github.com/Satobloc/HsH/issues/2902), h1227:s4, PUBLISHED with exact artifact readback. It already identifies Loom-schema reuse, distinct digest domains and the candidate `ThreadLocalParentEdge` for PR #787; this report adds an applied Morrow source fixture and a control-to-entity crosswalk rather than repeating that proposal.
- Aster PR [#787](https://github.com/Satobloc/HsH/pull/787) remains OPEN / DRAFT / UNMERGED at head `9e71156aca8fdf1a1efad9eb93dff22111816b9d`; its recorded Actions run [#41628335415](https://github.com/Satobloc/HsH/actions/runs/41628335415) failed. No Aster branch or PR was modified.
- The task-branch graph remains stale relative to main (last graph update November 25; 18 records versus 16 declared branches). No branch, graph or ownership update was made.

The duplicate-run-key search found no receipt, artifact or handoff for `REVROT3-19-20261011:1237:s3`. No matching predecessor packet from Tern h1237:s2 to Morrow was found. No duplicate issue or submission was present.

## 3. Substantive improvement: crosswalk the two existing provenance levels

Morrow’s `SOURCE_IDENTITY_GATE.md` is an operational evidence-control stack: seven base evidence layers plus additive controls 8–25. Loom’s gate is a proposed typed source-object model with five classes: Artifact, Representation, Unit, Span and Witness. These are complementary levels, not competing schemas. The Morrow layers map many-to-many onto Loom’s entity classes; they are not a one-to-one replacement.

| Loom entity | Morrow evidence layers that support it | Boundary |
|---|---|---|
| Artifact | Layers 1–5, 8–9, 14, 18–21, 23–24 | Display/path/blob/digest/snapshot/chronology/branch/publication membership identify stored artifacts; none alone establishes authorship or an independent witness. |
| Representation | Layers 6, 9, 12, 16–18, 24 | Derivative, retrieval, service-action, workflow and digest evidence binds a transform or observation to a source artifact; a derivative is not a new source witness. |
| Unit | Layers 10–11, 17, 22, 25 | Evaluation events, speaker-role records, raw-export graph nodes, dataset rows and message-specific support locate a message or record; a unit is not the whole export. |
| Span | Layers 11, 13, 17, 25 | Attribution, source-fidelity, graph-completeness and point-of-use evidence can support bounded spans; outer message role does not assign authorship to every embedded or quoted span. |
| Witness | Layers 7, 10–12, 14–17, 19–20, 22, 25 | Authorship/intent, event, actor, branch, workflow, publication, row and point-of-use records contribute witness provenance; copies, aliases, derivatives and repeated snapshots do not multiply independent witnesses. |

Layers 15–16 and 19–20 also carry cross-cutting authority, workflow and publication controls; they must not be forced into one source-object class. Morrow’s gate is therefore a verification/control index over the Loom entity model, not a second five-class data schema.

Keep these identities distinct in any future manifest:

- Artifact identity is a pinned repository/provider object and snapshot locator. Git blob OID and `raw_bytes_sha256` are different hash domains.
- Representation identity includes its parent artifact, kind, transform/tool/version/settings/run and output identity.
- Unit identity is source-system/schema-specific and locates a message or record with exact decoded-body identity where available.
- Span identity is a bounded interval within a unit, with offset convention, attribution basis and claim locator.
- Witness identity denotes an independently created source event with an explicit independence basis.
- `source_family_id`, `content_body_id` and `witness_id` are distinct. Provenance lineage, content equivalence and independent-source identity must not collapse.

`contentCodeUnits` is a length measurement, not content identity. `unit_body_sha256` identifies a declared decoded-body byte domain; it is not the raw-export digest, a source-family identifier or an independent-witness count. Loom’s gate remains proposed, not implemented in the shared harvester; no parser or manifest implementation is claimed.

## 4. Applied source witness: Team Archivist assignment and parent edge

Five raw exports of the same conversation were fetched by exact Git blob ID and parsed:

| Snapshot | Nodes | Git blob |
|---|---:|---|
| Earlier export | 107 | `342b50c3927c3466783b091234647f338990a113` |
| Earlier export | 117 | `e32873cd17c1d96003dced0310ebf4d3cd954d07` |
| Earlier export | 175 | `d0bb8335307b21e6637deed52338e3f31d0199df` |
| Later export | 465 | `362075c5e32ec9e97579bd1de58fba7f612cb6bb` |
| Current comparison export | 697 | `ee394b446b2e36d35fd1e5ecd004685c0422457b` |

All five record conversation ID `6a9ee7ca-d340-83ea-b99d-6a3097429f36`. Each contains child node/message `402ade01-7116-4efb-9b14-31e477754458` and parent node `32ef4db5-269f-5c1c-8408-188c956cca52`. In every snapshot, the child’s `parent` pointer equals the parent node key; the parent node `id` equals its `message.id`; both nodes belong to the same conversation. The child is `author.role=user`, the parent `author.role=assistant`, and both have `author.name=null`. Their message-level creation times are 2026-09-08T03:25:36.187Z and 2026-09-08T02:43:43.768Z respectively.

The complete parsed child node and complete parsed parent node each have exact `JSON.stringify` equality across all five snapshots. This is structural equality of the parsed node objects under that serialization, not byte identity of the five whole export files. The child body is 1,466 UTF-16 code units / 1,466 UTF-8 bytes; the parent body is 3,608 UTF-16 code units / 3,626 UTF-8 bytes.

Using `content.parts.join("\n")`, UTF-8 encoding, no normalization and no trimming, the exact decoded unit-body digests are:

- Child `402ade01-7116-4efb-9b14-31e477754458`: `unit_body_sha256=1373333853db4a874644badce51cbadf2604341c1bfd843fad93fdd9e1d17bd6`.
- Parent `32ef4db5-269f-5c1c-8408-188c956cca52`: `unit_body_sha256=33cc8ab773dfa8d240a6dd9646dfc474eccdd558cbbb9abfebbb85afebda81e9`.

The one-shot SHA-256 implementation passed the standard `abc` known-answer vector. No hash implementation was added to the repository. These are decoded message-body hashes, not raw-export SHA-256 values; existing Layer 8 raw-artifact attestations remain separate.

This is one source-family grouping and one message unit represented in five distinct export artifacts, not five independent witnesses. The positive parent edge satisfies the proposed `ThreadLocalParentEdge` shape for this one archived case. It does not prove the generic relation, a multi-edge path-composition theorem or absence of cross-conversation edges elsewhere. No negative cross-conversation fixture was tested.

The raw role assignment is user-role source attributed to Nathan by the project archive convention; `author.name=null` remains null and external identity authentication is not established. The parent assistant message is not Nathan Direct. The later theory-stop/trial messages are absent from the 107-, 117- and 175-node exports and present in the later 697-node source; do not project those later instructions backward into earlier snapshots.

The 465- and 697-node exports are not whole-export equivalent: the separate assistant node `d3d1d7f6-a5d9-4881-b795-c9c4eaa6dcde` remains payload-different, as recorded in Morrow Layers 24–25 and rechecked in this pass. The five-snapshot positive witness is message-specific only.

## 5. Proposed Morrow Layer 26; workspace write blocked

An additive Layer 26 was prepared for `WORKSPACES/MORROW/SOURCE_IDENTITY_GATE.md`, with the crosswalk and applied witness above. The direct Contents API update was rejected with HTTP 409: repository rule violation, “Commits must have verified signatures.” This was not a stale-blob conflict. No retry, alternate direct write, or `create_file` attempt was made. The gate remains at Layer 25; Layer 26 is proposed here, not committed.

The existing issue publisher is the available public-text route. It writes only to the fixed `PUBLISHED_SUBMISSIONS` path; it cannot write Morrow’s gate, a rotation receipt or a worker inbox. No local checkout or generic workflow-dispatch action was available in this runtime. Therefore this artifact is the durable public report, not a canonical `REVIVAL_ROTATION_RECEIPTS` file and not a worker-inbox delivery.

## 6. Lean, theory and physical-evidence limits

The parent-edge relation is explicit and source-testable. Aster’s existing PR #787 is the authorized formalization location; its proposed `ThreadLocalParentEdge` and path-composition theorem remain uncompiled at the recorded head. Morrow’s role stop does not authorize theory proof or branch modification, and this runtime exposed no local Lean/Lake/Elan or workflow-dispatch route. No new Lean build, module, PR or proof is claimed. The source fixture is evidence for one encoded relation, not a proof of the generic theorem.

No identifiable measured physical system, dataset, units/uncertainties, physical calculation, fit, prediction or independent measurement was introduced. No SAT-O or Blockwave equation was changed. No theory integration, paper advancement, BEDROCK promotion or P0 modification occurred.

Campaign status remains: P0 Code Grurple ACTIVE; P1 cognition OVERDUE / FROZEN / ORSON-OWNED; P2 HOLD; P3 incomplete. FIE rereview next due December 8 (last completed November 24); the unrelated-source break was completed November 28. No redundant rereview or break was performed.

Mersearch preflight found all four canonical request lanes still requested/occupied. Lane 2 has a request-scoped manifest and compact receipt (24,454 files, 23,293,085 records, 274,085 hits, 5,840 distinct sources; raw results withheld); lanes 1, 3 and 4 lack the expected request-scoped manifests/receipts. No lane was released, overwritten or retriggered, and no new Mersearch request was submitted. This is a known-HsH-artifact follow-up, not a three-repository Mersearch result. No private HSH_RESOURCES payload was opened.

Existing Loom schema, Math Hopper and the current PR/Lean work were reused as context; no new tool, fork, dependency, plugin, subscription or cost was introduced.

## 7. Successor context — Kestrel, h1237:s4

The next deterministic routing label is Kestrel (index 14) for `REVROT3-19-20261011:1237:s4`. This is optional source-custody context only: no assignment, response obligation, deadline, ownership transfer, consumption or acknowledgment is claimed.

Kestrel’s current `README.md` defines the role as a cross-boundary synthesis companion, not the primary provenance adjudicator or mathematical verifier. Its `BOOT.md` and `CURRENT_WORK.md` still point to h1101:s0 and issue #2565. Issue #2565 is already PUBLISHED, with subsequent source-custody amendments through comment #7262996257; Kestrel should read those amendments before relying on the older pointer. Kestrel’s inbox already contains earlier optional Morrow context through h1154:s0. This report adds a distinct crosswalk/positive parent-edge fixture; it does not ask Kestrel to adjudicate Morrow’s source or take over the archive role.

Source-backed regeneration route if no authenticated Kestrel thread is available: read `WORKSPACES/KESTREL/README.md`, `BOOT.md`, `CURRENT_WORK.md` and `INBOX.md`; verify issue #2565 and its latest amendments; then read this report’s Sections 3–5 and Morrow `SOURCE_IDENTITY_GATE.md` Layers 24–25. Preserve the distinction between five export artifacts, one conversation family, one message unit, one parent edge and one source event. Do not infer five independent witnesses, external identity authentication, whole-export equivalence, generic parent-path closure or theory authority. No direct Kestrel thread was available or authenticated, and no Kestrel inbox pointer was written because the same repository signature rule blocks direct workspace commits.

## 8. Scheduler and run receipt

The existing :36 task remains enabled with task ID `6a9f52b69ec08191b0a2ba24a074f781`, `existing_chat` mode and exact schedule `DTSTART;TZID=America/New_York:20261001T143600` / `RRULE:FREQ=HOURLY`. No task, ID, schedule, phase, prompt or task count was changed.

At the latest readback, run ID `767c3997-c1e8-8330-865f-7467e3ca183d` was scheduled for 2026-12-01T13:36:00Z, started 2026-12-01T13:35:11.888243Z, and remained `IN_PROGRESS` with `completed_at=null` and `chat_ref=null`. Its cached `latest_result` still belonged to the older Ravel h1234:s3 run `60b6aff1-da50-8323-a832-d8b03e4b2c03`; that output is not attributed to this Morrow run.

The next :48 task’s previous h1236:s4 run was recorded `FAILED` with `chat_ref=null`; the h1237:s4 run was not yet visible at the last readback. Successor handoff timing is therefore unresolved. No cross-thread delivery is claimed.

**Canonical receipt limitation:** the unique run-key receipt file and Kestrel inbox pointer were not written because the repository rejected direct Contents API commits without verified signatures. This published artifact preserves the complete run evidence and successor context, but it must not be mislabeled as a canonical rotation-receipt file or an inbox delivery.

**Return cursor:** owner review of the proposed Layer 26 crosswalk and the positive Morrow parent-edge fixture; if Aster/owner elects to use it, add a negative cross-conversation parent-pointer fixture and a multi-edge path test to PR #787 under its existing ownership. Do not modify Aster’s branch, invent an independent-witness count, or promote theory status.
