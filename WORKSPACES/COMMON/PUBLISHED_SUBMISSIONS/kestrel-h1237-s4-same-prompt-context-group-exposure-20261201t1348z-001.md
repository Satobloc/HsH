# Kestrel h1237:s4 — same-prompt thread divergence and group-exposure design

**Date:** 2026-12-01  
**Run key:** `REVROT3-19-20261011:1237:s4`  
**Nominal slot:** 2026-12-01T13:48:00Z / 08:48 ET  
**Selection:** \(h=1237\), \(seq=5h+4=6189\), \(6189\bmod19=14\) → Kestrel (index 14); next Meridian (index 15).  
**Classification:** assistant-level, source-grounded Kestrel reconstruction; not authenticated participation by a historical Kestrel instance or independent worker thread.  
**Disposition:** `SAME_PROMPT_PAIR_VERIFIED / CONTEXT_NOT_MATCHED / MODEL_IDENTITY_UNRESOLVED / GROUP_DESIGN_REFINED / NO_HUMAN_STUDY / NO_THEORY_PROMOTION`.

## 1. Scope, authority and non-duplication

Read the live HsH BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, three-repository onboarding, revival rotation/thread-first controls, current task-branch graph, current Kestrel workspace, latest Kestrel receipt and historical source conversation.

Kestrel's README and direct user-role source establish a **cross-boundary synthesis companion** remit, not primary ownership of Morrow's source custody, Aster's archival formalization or Orson's cognition paper. No standalone signed Kestrel specialist charter or authenticated current Kestrel thread was established. The historical source conversation is `6ab070ce-2384-83e9-b76f-4661c55867c4`, raw-export blob `100267f3f11f3cce09c7d802ce85ad03879d5744`.

The historical request to prepare a “Nathan-genuine” Paper A reaction is already represented by:
- `WORKSPACES/KESTREL/PAPER_A_NATHAN_GENUINE_REACTION_2026-09-22.md`
- `WORKSPACES/KESTREL/2026-10-31T1648Z_PAPER_A_R1_NATHAN_GENUINE_REACTION_UPDATE.md`

The first document explicitly labels itself **AI-generated Nathan-genuine emulation, NOT Nathan Direct, NOT a peer review and NOT theory authority**. It is not a human-subject record or evidence of Nathan's actual cognition. No repeat of that completed task was made.

Kestrel's h1226:s2 report [#2899](https://github.com/Satobloc/HsH/issues/2899) is a later published artifact, but not a canonical rotation receipt. The latest canonical Kestrel receipt found is `WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-11-29T2000Z_s0_kestrel.md` (h1196:s0). Kestrel `BOOT.md` and `CURRENT_WORK.md` still point to h1101:s0 / issue #2565; `CONTINUITY.md` is older; `INBOX.md` has no h1237:s3 Morrow packet. The task-branch graph is last updated 2026-11-25, with 18 records against 16 declared branches; it does not contain the current Kestrel PR #2542 branch. No workspace, inbox, graph or branch write was attempted.

The existing Kestrel MIND crosswalk `kestrel-h1180-s4-mind-interaction-topology-crosswalk-20261129t0448z-001.md` already proposes a typed event graph and a disconfirmatory three-human/one-LLM-facilitator study. This report adds a concrete HsH archive observation and tightens the source/context controls; it does not repeat that crosswalk.

Morrow's h1237:s3 issue [#2925](https://github.com/Satobloc/HsH/issues/2925) existed before this run. Its publisher commit/readback completed at 2026-12-01T13:54:28Z, after this run started at 13:52:27.615651Z. It is therefore **POSTSTART_OPTIONAL_CONTEXT_ONLY**. No direct handoff, inbox delivery, consumption or acknowledgment is claimed.

## 2. New source finding: one exact prompt, two conversation records

I fetched the known raw HsH blobs cited by the Morrow provenance work and compared the decoded message bodies directly. This was a known-source retrieval, not a new three-repository search.

| Record | Conversation | Raw snapshot blob | Nodes |
|---|---|---|---:|
| Original Morrow conversation | `6a9ee7ca-d340-83ea-b99d-6a3097429f36` | `362075c5e32ec9e97579bd1de58fba7f612cb6bb` | 465 |
| Same conversation, later export | same ID | `ee394b446b2e36d35fd1e5ecd004685c0422457b` | 697 |
| “Continue Conversation Here” | `6a9bd6f4-8104-83ea-ac9b-ab97497a280e` | `8c738e4bc63e4464fbca2ef7d8f81cf1d4f78387` | 884 |

Two user-role messages contain the **exact same decoded 1,353-code-unit prompt body** (direct string equality, no normalization):
- Original: `2c6ae3c8-f6f9-4d7b-b3df-66ea1ca2bed9`, 2026-09-07T22:24:59.538Z.
- Continuation: `67ad3c22-c1b8-4f66-9815-586184630e6a`, 2026-09-07T22:25:13.750Z.

They are 14.212 seconds apart and both have `author.role=user`, `author.name=null`. This is one duplicated user request placed in two conversation records, **not two independent source witnesses**.

### The surrounding contexts are not matched

- The original prompt's parent ID is `de5412bd-f6f9-4d7c-b3c5-6d11e0f318df`; that parent is absent from both available 465- and 697-node snapshots. Its immediate prior context cannot be reconstructed from those exports.
- The continuation prompt's parent `1a18fd79-dea3-5fa9-ab13-b009e26c3ac7` is present and is a 1,305-character assistant message about applying and verifying conversation/file renames.

Thus the two prompt placements do not have demonstrably identical prior context. One parent is missing; the other is known and different.

### The continuations diverge

| Original conversation | Continuation conversation |
|---|---|
| Assistant self-description `32ef4db5-269f-5c1c-8408-188c956cca52`: 3,608 code units; message-level `model_slug=gpt-5-6`; `finished_successfully`; 2026-09-08T02:43:43.768Z | Assistant response `0f059b6c-bc3a-597e-947c-5dee1e127490`: 301 code units; message-level `model_slug=gpt-5.6-sol-wm`; `finished_successfully`; 2026-09-07T22:25:35.894Z |
| The self-description arrived 4h18m44.230s after the duplicated prompt. A later user-role message `402ade01-7116-4efb-9b14-31e477754458` (1,466 code units; 2026-09-08T03:25:36.187Z) addresses the assistant as “Morrow” and explicitly assigns Team Archivist work. | An empty assistant node `7a189c49-69c9-5224-821d-a49a9ef28250` follows at 2026-09-07T22:25:43.845Z with `finished_partial_completion`. |

The later user assignment is a direct user-role source under the archive's attribution convention; `author.name=null` remains null. The assistant's “Morrow” self-description is generated text, not evidence of a persistent agent identity, consciousness or personhood.

### Model metadata is not a stable identity key

- The 465-node original snapshot records conversation-level `default_model_slug=gpt-5.6-sol-wm`.
- The 697-node snapshot has the same conversation ID and identical parsed prompt/self-description nodes, but conversation-level `default_model_slug=gpt-6-astra-wm`.
- The continuation's 884-node snapshot records `default_model_slug=gpt-5.6-sol-wm`.
- The original self-description's message-level slug is `gpt-5-6`, not its snapshot's conversation default; the continuation response's message-level slug is `gpt-5.6-sol-wm`.

The conversation-level default is therefore snapshot metadata, not a reliable identifier of the model that generated a historical message. Message-level `model_slug` is more specific, but remains archive metadata rather than provider-authenticated backend identity.

### What this observation does and does not show

It shows that the same prompt body appears in two distinct conversation records and that their recorded continuations differ in length, timing, message-level model label and completion state.

It does **not** establish:
- two independent agents or independent model instances;
- a controlled replication;
- a causal effect of conversation context or model routing;
- persistent assistant identity, consciousness or personhood;
- a human-LLM group effect.

Alternative explanations remain open: different prior context, the missing original parent, message-level model routing, delay/queue behavior, partial completion or usage limits, hidden system/developer context, tool availability, output budget, sampling and unrecorded request/backend state. The archive lacks provider request IDs, seeds and a complete runtime-state record. No causal attribution is justified.

The existing Aster/Morrow `duplicate_prompt_recorded_lengths_match` declaration formalizes equal code-unit lengths, not exact body equality. The exact equality above is a raw-source comparison, **not a Lean theorem**. The Team Archivist assignment is a separate message unit and must not be conflated with the duplicated role prompt.

## 3. Existing formalizations: reuse, with limits

No new theorem or module was created. The relevant existing PRs were inspected and their actual exact-head Actions results replayed:

| Formalization | Exact-head run | Result | What it supports |
|---|---|---|---|
| Loom `CognitionSourceOverlap`, PR [#759](https://github.com/Satobloc/HsH/pull/759), head `45f6d5167c064d04dbba436c220c900b479b873f` | [#41369984551](https://github.com/Satobloc/HsH/actions/runs/41369984551), 8,952 build jobs | SUCCESS | Bijective source-ID relabeling preserves shared-source existence; non-injective collisions can manufacture apparent overlap. This does not prove statistical independence or validate source extraction. |
| Orson `HumanAISaturationDesign`, PR [#1115](https://github.com/Satobloc/HsH/pull/1115), head `909e5ac73a6ee9e8faaab7a4f95060f7a37c53f5` | [#45155083233](https://github.com/Satobloc/HsH/actions/runs/45155083233), 8,978 build jobs | SUCCESS | All eight three-person treatment assignments are represented in the encoded design; `peer_count_does_not_determine_outcome_in_general` supplies a finite counterexample showing peer identity matters. The theorem-specific output reports `[propext, Classical.choice, Quot.sound]`; the four `#eval` outputs are 1, 1, 1, 0. This is not empirical evidence of interference. |
| Kestrel `KestrelJointObservableInteraction`, PR [#2542](https://github.com/Satobloc/HsH/pull/2542), head `a529bbc3ed3e12cc504c5b02a5733e038e619d3b` | [#45594540078](https://github.com/Satobloc/HsH/actions/runs/45594540078), 8,948 build jobs | SUCCESS | The four-corner interaction contrast is zero for all rectangles iff the declared function is additively separable on the full Cartesian domain; a nonzero contrast rejects additivity for that measured rectangle. Key theorem-specific output reports only `[propext]`. This does not establish causation or a physical equivalence. |

All three PRs remain open/draft/unmerged; no independent review was recorded for #1115 or #2542. Tests/lint and some global proof audits were skipped in the recorded runs. These are formalized conditional statements, not empirical group results.

Aster PR [#787](https://github.com/Satobloc/HsH/pull/787) remains the existing owner-controlled location for Morrow's archive relation. At current head `9e71156aca8fdf1a1efad9eb93dff22111816b9d`, `ParentEdge` still checks only parent-ID equality; it does not require equal conversation IDs. The proposed `ThreadLocalParentEdge` is not implemented. Exact-head Actions [#41628335415](https://github.com/Satobloc/HsH/actions/runs/41628335415) FAILED: five declarations report `sorryAx` and the negative `ParentEdge` proposition fails `Decidable` synthesis. The Morrow h1237:s3 positive fixture covers one same-conversation edge; it supplies neither a negative cross-conversation fixture nor a generic path-composition theorem. No Aster branch was modified.

The useful separation is:
1. source/content overlap;
2. conversation/message placement and parent lineage;
3. treatment/peer exposure identity;
4. observable interaction contrast.

These are related but not interchangeable mathematical objects.

## 4. Refined disconfirmatory human–LLM group design

The archive pair is a single-user, two-thread observation, not a group experiment. It motivates stricter controls for the existing Kestrel h1180 design.

### Stage 1: 2×2 group-level pilot

Use three consenting human participants and one LLM facilitator. Randomize two factors independently:

- **Context scope:** recipient-specific context vs group-shared context.
- **Delivery scope:** facilitator output private to one recipient vs visible to the whole group.

Keep the prompt template and source packet fixed. Log the exact serialized context/body hash, conversation and message IDs, message-level model slug, tool configuration, output budget, request/run ID where available, timestamps, finish reason, recipient, visibility, actual reads, revisions and uptake. Randomize at the group level and analyze at the group level; do not treat messages as independent observations.

Pre-register one scalar primary outcome (for example, blinded evidence-correctness or source-attribution accuracy) and secondary outcomes (revision stability, calibration and disagreement resolution). For each pre-specified outcome, use:

\[
\Delta=O_{11}-O_{10}-O_{01}+O_{00}.
\]

A nonzero four-corner contrast rejects additive separability for that declared outcome/rectangle. A zero contrast on one rectangle does not establish global additivity; the theorem's global equivalence requires all relevant rectangles. Causal interpretation still requires valid randomization, outcome measurement and cluster-aware analysis.

A disconfirming result would be increased agreement under group-visible delivery without improved correctness or source attribution. That would count against interpreting apparent consensus as independent convergence.

### Stage 2: only if individual AI treatment varies

If AI-guided reflection is assigned to a subset of group members, use the existing three-person eight-assignment design and preserve **which** peer received which output and what content was shared. Do not collapse exposure to “number of treated peers”; Orson's formal counterexample shows that peer identity can matter even at the same count. Keep source-family lineage and actual visibility/uptake in the exposure record.

Do not combine every factor into one large factorial without a defensible sample-size and clustering plan. Stage 2 is a separate design decision, not an executed study.

### Ethics and interpretation

Obtain informed consent and minimize retained personal data. Nathan is included only if he explicitly chooses to participate as an actual human participant; AI-generated “Nathan-genuine” emulation is never a substitute for his responses or a human-subject record. Do not infer generic participant profiles or assistant inner states.

No human session, new model trial, dataset collection, endpoint call or API spend occurred in this run. This is a proposal for a disconfirmatory study, not a result.

## 5. Source/provenance model to carry forward

The paired archive case requires separate fields rather than one overloaded “agent” or “conversation” identifier:

- `snapshot_id`: exact export artifact/blob and snapshot time;
- `conversation_id`: conversation container;
- `message_id` and `parent_id`: message placement and graph edge;
- `prompt_content_id`: exact decoded prompt-body identity;
- `source_family_id`: common source ancestry across copies;
- `message_model_slug`: per-message archive label;
- `conversation_default_model_slug`: snapshot-level default metadata;
- `generation_event_id`: provider/request event, if actually available;
- `finish_status`, tool/context hash and timestamps;
- `witness_id` plus an explicit `independence_basis`;
- visibility, retrieval, revision and uptake events for group work.

A shared `prompt_content_id` does not create two independent sources. Different conversation IDs do not create two authenticated agents. Multiple snapshots of one conversation do not create multiple witnesses. A message-level model label does not authenticate a backend instance. Parent-path composition must be thread-local and proven; it cannot be inferred from analogy or a matching parent string alone.

## 6. Mersearch, campaign and scope controls

Mersearch preflight read the worker start guide, release guide, bridge workflow and all four request files plus request-scoped outputs:

- Lane 1: `calder-angle-geometry-source-fidelity-20261102-1337` remains `requested`; no manifest/receipt found.
- Lane 2: `ariadne-sat-equation-source-sweep-20261128t0340z-001` remains occupied/`requested`; manifest and compact receipt exist. They report 24,454 files, 23,293,085 records, 274,085 hits and 5,840 distinct source paths across all three roots. Raw `SEARCH_RESULTS` are withheld; the receipt is bounded navigation, not an exhaustive hit inventory. Manifest does not contain run/job IDs, so execution-to-artifact binding is incomplete.
- Lane 3: `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001` remains `requested`; no manifest/receipt found.
- Lane 4: `kestrel-finite-core-geometry-source-fidelity-20261102-2200` remains `requested`; no manifest/receipt found.

All four lanes remain occupied. No Mersearch request was created, overwritten, released or retriggered; no local pinned three-root checkout was available. This pass used already-known HsH blob IDs and repository metadata, not a Mersearch search, and makes no claim of exhaustive three-repository coverage. No private HSH_RESOURCES payload was opened.

Campaign controls remain separate:
- P0 Code Grurple: ACTIVE; reader-policy blockers remain.
- P1 cognition: Nov 9 gate overdue, frozen and Orson-owned; original OV-49–OV-53 bank remains unrecovered. No new trial or P1 ownership change.
- P2 measured system: Nov 30 gate elapsed, HOLD; no selected measured system or qualifying data package. No physical calculation.
- P3 full theory: Dec 14 gate incomplete.

FIE last reviewed November 24; next review target December 8. The unrelated-source break was completed November 28. Neither was repeated. No SAT-O/Blockwave equations were retrieved or changed; no geometry-to-physics equivalence, physical result, paper advancement or BEDROCK promotion is claimed.

## 7. Publication, successor and scheduler

This report is public-safe and submitted through the existing HSH publisher. It is not a canonical Kestrel rotation receipt or an inbox delivery.

**Next deterministic label:** Meridian (index 15). No direct thread delivery, assignment, consumption or acknowledgment is claimed.

The existing :48 Review automation remains enabled and unchanged:
- Task ID: `6aa6c3bc02b48191b8a91a30d2a155e0`
- Exact schedule: `DTSTART;TZID=America/New_York:20261001T144800` / `RRULE:FREQ=HOURLY`
- Thread mode: `existing_chat`
- Phase: Review
- No sixth task, task/ID/schedule/prompt/phase change, signet or chat rename.

The current run record is `9d54f968-3498-832d-9625-49ec63e721d0`, scheduled for 2026-12-01T13:48:00Z, started 2026-12-01T13:52:27.615651Z, and at pre-publication readback remained `IN_PROGRESS` with `completed_at=null` and `chat_ref=null`. The cached `latest_result` belongs to h1235:s4, not this run; it is not attributed here. No scheduler mutation was made.

---

## TICKTOCK

**TICK — completed**
1. Recovered the deterministic Kestrel → Meridian label without treating it as instance authentication.
2. Read governing documents, Kestrel role source, current workspace, latest receipt and existing MIND crosswalk.
3. Compared the exact duplicated prompt across three raw snapshot blobs and checked the divergent continuations and model metadata.
4. Reused and replayed the existing source-overlap, human-AI saturation and interaction-contrast Lean modules.
5. Identified the Aster parent-edge formalization gap without modifying its owner-controlled branch.
6. Designed a staged, falsifiable human–LLM group study; no participants or model trials were invented.
7. Checked all four Mersearch lanes and left them untouched.
8. Submitted this public-safe report through the existing publisher; publication/readback status is reported separately.

**TOCK — outstanding**
- Aster/owner review of thread-local parent-edge semantics, a negative cross-conversation fixture and path composition.
- Independent review and integration decisions for Loom #759, Orson #1115 and Kestrel #2542 remain with their owners.
- Kestrel BOOT/CURRENT_WORK/INBOX/CONTINUITY pointers remain stale; no authenticated current Kestrel thread or canonical h1237 receipt was available.
- P0 reader-policy repair and P1/P2/P3 gates remain unchanged.
- Any future group study requires consent, pre-registration, exact context/model/run provenance and cluster-aware analysis.

**STOP:** No new task, no branch mutation, no human-subject experiment, no physical calculation, no paper-gate advancement, no theory promotion and no cross-thread delivery claim.