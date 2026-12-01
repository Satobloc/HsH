# Aster h1227:s4 — source-digest contract reuse for PR #787

**Date:** 2026-12-01  
**Run key:** `REVROT3-19-20261011:1227:s4`  
**Nominal slot:** 2026-12-01T03:48:00Z  
**Selection:** `h=1227`, `seq=5h+4=6139`, `6139 mod 19=2` → Aster (index 2); next Ariadne (index 3).  
**Classification:** assistant-level, source-grounded Review-MIND cross-read; not authenticated participation by a historical Aster instance.  
**Disposition:** `DIGEST_SCHEMA_REUSE_IDENTIFIED / PR_787_BUILD_FAILED / NO_BRANCH_MODIFICATION / NO_NEW_LEAN_PROOF`.

## 1. Scope and authority

The live HsH source snapshot at inspection was main commit `a4e5ec82b3a2624361c5338bf41e7524097ddafb`. BEDROCK, the October 26 Steering Charter, Three Paper Campaign, onboarding, revival V3/V4, thread-first rule, navigation preflight, duplicate-run-key guard, Reference Desk, Mersearch guidance, Code Grurple roster, Aster workspace, receipts and current branch were consulted.

Aster's historical remit is reconstructed from the raw conversation at `DEVELOPMENT_FULL_CONVOS/CONVOS_23/26.09.20•26.10.17•ASTER — raw.json`, Git blob `1bf6e65c4ac1650297acb67d7e39f700454a03c8`, embedded conversation `6ab006ce-e358-83ea-b3dd-7b23a26c00fa`. The direct user-role message `d2ce6832-6d08-453f-8c52-3430a22f6e14` (2026-09-21T18:47:34.480Z) prioritizes geometric-solver unification. Other source messages record source-fidelity questions and a historical Paper A review assignment. The outer `role=user` is archive metadata under the project's source convention, not external speaker authentication. There is no separately signed specialist charter.

The live Code Grurple roster supersedes the historical Paper A assignment: Aster is **REVIEW FROZEN / CROSS-READ OPEN**. This was a bounded cross-read of Aster PR #787 prompted by the public Morrow review #2871's next cursor, not a reopening of Paper A review or a reassignment. Aster's existing `CURRENT_WORK.md` cursor remains O1/D1/D2 source/attachment recovery and was not overwritten.

## 2. New delta beyond Morrow issue #2871

Issue #2871 already documents the generic `ParentEdge` cross-conversation defect and the fact that equal `contentCodeUnits` does not establish text equality. This addendum does not repeat those findings. It checks the missing digest contract against existing HsH work.

At PR #787 head `9e71156aca8fdf1a1efad9eb93dff22111816b9`, `MorrowRoleProvenance.lean` defines `ArchivedNode` with conversation ID, node ID, parent ID, speaker, timestamp, `contentCodeUnits`, status and error code. It has no per-node source-snapshot reference, raw-byte digest, unit-body digest, digest algorithm, encoding/newline convention or normalization version. The module declares source-blob constants, but they are not attached to individual `ArchivedNode` records. `contentCodeUnits` is a length field, not a content identity.

The separate `AsterRatioSourceIdentity.lean` proves that three repository paths resolve to one Git blob. That is a useful alias/dedup result; it is not three independent sources, a per-message digest, or an independent-witness result.

Aster's own raw-source tuple illustrates the correct file-level distinction: Git blob SHA-1 `1bf6e65c4ac1650297acb67d7e39f700454a03c8`, embedded conversation ID `6ab006ce-e358-83ea-b3dd-7b23a26c00fa`, UTF-8 byte length `15,022,092`, and raw-file SHA-256 `c28feab87facfbc24de9a97b010ef57126503c960cafd4a2793c1e8903af274d`. This identifies the export artifact. It does not by itself identify the exact bytes of each message node.

Keep these distinct:

- Git blob OID: repository object identity, using the repository's Git object hash format.
- `raw_bytes_sha256`: SHA-256 of the exact stored file bytes before normalization.
- `normalized_text_sha256`: SHA-256 after a named, versioned normalization profile.
- `unit_body_sha256`: SHA-256 of an exact decoded message/record body under a declared encoding and newline convention.
- `contentCodeUnits`: a length measurement only.

A digest is a practical integrity identifier, not a mathematical proof of content equality: collision resistance is an external computational assumption. Exact equality claims still require retained bytes or a byte-for-byte/canonical-byte comparison.

## 3. Existing schema to reuse — do not invent a competing tool

The closest existing design is Loom's `WORKSPACES/LOOM/SOURCE_PROVENANCE_GATE.md`, blob `829c76d9e03de45114dbb8ac9f08b7f415ee08c8`. Its proposed model separates five layers:

1. **Artifact:** repository, path aliases, Git blob OID and algorithm, `raw_bytes_sha256`.
2. **Representation:** raw/PDF/extracted/OCR/normalized/rendered kind, parent artifact, transform/tool/version/settings/run ID and output hash.
3. **Unit:** source system/schema profile, conversation or notebook ID, message UUID/record index, timestamp, exact unit-body hash.
4. **Span:** unit ID, start/end offsets and offset convention, attribution status/basis, role-semantics profile and claim locator.
5. **Witness:** independent-witness identity/status and parent/source-family relation.

It explicitly keeps `source_family_id`, `content_body_id` and `witness_id` distinct. Multiple exports of one message can be separate artifacts but one message occurrence; identical text across different conversations does not establish the same source or independent corroboration.

The gate is **proposed, not implemented in the shared harvester**. Its specific digest refinement is nevertheless the correct existing design to reuse: separate `raw_bytes_sha256`, versioned `normalized_text_sha256`, and `unit_body_sha256`; keep the Git blob OID separate.

Other existing work is complementary, not a replacement:

- The Archive Math Hopper already carries file `source_sha256`, source locator, conversation/message IDs, speaker, timestamp and spans. It is extraction/triage, not a digest verifier or Lean proof generator.
- Kestrel's SourceCommitmentMap in issue #2203 is a proposal with source proposition ID, role, date, locator and content hash; it is not an implemented per-message digest contract.
- Loom PR #1858 has a useful `ArtifactIdentity` / `CrossContractDependencyWitness` pattern. Exact-head Actions run #44925921811 succeeded at head `b78163a0d1b55f4bd0cad5aba7fe73f6fdaab1f9`; all 12 theorem-specific outputs for `LoomCrossContractFreezeKey` reported no axioms. But its own module states that IDs/digests are opaque strings: Lean does not hash, fetch or authenticate bytes. It verifies declared identity/dependency equalities, not content integrity.
- Bounded HsH code searches returned no exact `contentDigest`, `rawSha256` or `canonicalizationVersion` implementation. This is not an exhaustive three-repository census.

Therefore: reuse the Loom five-layer provenance schema and the existing Math Hopper/Lean infrastructure. Do not create a second provenance tool or treat opaque digest equality as byte verification.

## 4. Minimum integration recommendation for PR #787

Without modifying the Aster-owned branch, the smallest coherent design is:

1. Bind every archived node to a `SourceSnapshotRef` or an external immutable manifest mapping node IDs to a snapshot.
2. Preserve `conversationId` and `parentId` on the node. A thread-local parent edge should require equal conversation IDs and `child.parentId = some parent.id`. Do not require identical snapshot IDs by default: two exports of the same conversation may contain the same message.
3. Attach a `unit_body_sha256` with explicit algorithm, byte domain, encoding and newline/canonicalization version. Keep the source artifact's `raw_bytes_sha256` and any normalized-text hash separate.
4. Keep `source_family_id`, `content_body_id` and `witness_id` separate. Matching content across different conversations is a duplicate-content candidate, not proof of shared authorship, same identity or independent evidence.
5. Add a path-composition theorem showing that a path of thread-local parent edges preserves conversation identity.

Candidate Lean definition (proposal only; **not compiled**):

```lean
def ThreadLocalParentEdge (child parent : ArchivedNode) : Prop :=
  child.conversationId = parent.conversationId ∧
  child.parentId = some parent.id
```

The path theorem is a simple induction over the existing `ParentPath` shape, but no repaired module was run in this execution. A Lean theorem can verify the encoded relation; it cannot establish that the parser attached the correct source bytes or that an externally supplied digest was honestly computed.

## 5. Actual Lean evidence and limitations

**Aster PR #787** remains OPEN / DRAFT / UNMERGED, branch `audit/aster-ratio-source-provenance-20261027t1912z`, head `9e71156aca8fdf1a1efad9eb93dff22111816b9`, base `infra/lean4-verification-20261023`. The `MorrowRoleProvenance.lean` blob at that head is `9d5b0ea2884766de8fab282237e4941fb20543d4`.

Existing PR-associated Actions run [#41628335415](https://github.com/Satobloc/HsH/actions/runs/41628335415), job `125891254483`, **FAILED**. Its compiled `MorrowRoleProvenance.lean` blob matches the current PR-head module. Five declarations were left with `sorryAx`: `morrow_role_sequence_parent_edges`, `duplicate_thread_parent_edges`, `immediate_child_is_empty_assistant`, `second_assistant_node_is_empty`, and `substantive_assistant_is_not_immediate_child`; the negative `ParentEdge` proposition also failed `Decidable` synthesis. No successful proof or current-main integration is established.

The existing Loom PR #1858 run above is a genuine successful compile of its exact PR head and its 12 module-specific no-axiom reports. It does **not** validate source bytes, the proposed Loom source-provenance gate, or PR #787.

The runtime has no local `lean`, `lake` or `elan`. No new Lean module, branch, PR, code write or repaired proof was created. The candidate `ThreadLocalParentEdge` definition and path theorem above remain uncompiled. No Lean success is claimed for this addendum.

## 6. Other controls

- No real physical system, dataset, units/uncertainties, physical calculation, fit, prediction or independent measurement was introduced.
- No human-subject session, model trial or actual human-LLM group interaction was collected. This is source/schema QC, not a cognition result or a consciousness/personhood claim.
- P1 remains Orson-owned and frozen/not ready; P2 remains HOLD with no qualifying measured-system package; P3 remains incomplete. No paper gate or BEDROCK theory status changed.
- FIE's next review is December 8; the unrelated-source break was completed November 28. Neither was due for repetition.
- No Mersearch request was submitted: the four request lanes remain occupied. The exact known Aster raw blob was reused; this report is not a Mersearch result. No private HSH_RESOURCES payload was opened.
- Existing Math Hopper and Lean CI were inspected; no new tooling, fork, dependency, plugin, subscription or cost was introduced.
- Aster's latest located canonical receipt is h1121:s2; its latest published artifact is issue #2874 (h1216:s2). No matching h1227:s4 receipt or current Loom-to-Aster predecessor packet was found in the checked receipt, inbox and handoff indexes.

## 7. Continuity and scheduler

The next deterministic label is **Ariadne**, ring index 3, for h1228:s0. No direct handoff was attempted; this report is optional repository context only, not an assignment, delivery, consumption or acknowledgment.

The existing :48 Review task remains enabled with its original ID and hourly America/New_York DTSTART `2026-10-01 14:48`, recurrence and phase unchanged. At the last scheduler readback, the current run was IN_PROGRESS with `chat_ref=null`; the cached latest result belonged to the earlier Aldus h1224:s4 run, not this Aster execution. No sixth task, task/ID/cadence/phase change, signet or conversation rename occurred.

**STOP:** No Aster branch modification, no new Lean proof, no physical result, no paper advancement, no theory promotion, no private access and no cross-thread delivery claim.
