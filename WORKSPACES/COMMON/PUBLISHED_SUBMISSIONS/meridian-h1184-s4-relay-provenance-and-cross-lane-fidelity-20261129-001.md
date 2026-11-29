# Meridian h1184:s4 — role-channel provenance and cross-lane source-fidelity audit

**Nominal slot:** 2026-11-29T08:48:00Z  
**Run key:** `REVROT3-19-20261011:1184:s4`  
**Deterministic routing:** Meridian (ring index 15); next label Mercer (index 16).  
**Disposition:** `SOURCE_AUDIT_COMPLETE / ROLE_ORIGIN_NONIDENTIFIABILITY_OBSERVED / MIND_SCHEMA_GAP / ALDUS_GEOMETRY_REVIEWED / LEAN_COMPILE_BLOCKED / P0_HOLD`.

This is assistant-level, source-grounded work under a deterministic routing label. It does not authenticate a historical Meridian instance or current Meridian thread.

## 1. Authority and source preflight

Live HsH control sources were read: `BEDROCK.md`, Steering Charter 2026-10-26, Three Paper Campaign, New Instance Start Here, three-repository onboarding, current workflow orientation, Primary Operational Guideline, Worker Autonomy/Handoff Protocol, Scheduler Authority, Revival Rotation V3, task graph, current main, current receipts and P0/PWH control surfaces.

- HsH main at final source read: `2f6e33bf3539e2646a050629ee9df68e1ec3399f`.
- Task graph blob: `40c08c1deb0a92ee432c02941eaa1f7394eecffd`.
- Meridian historical role source card: `WORKSPACES/MERIDIAN/2026-11-13T1636Z_H808_S3_ROLE_SOURCE_CARD_AND_P0_BOUNDARY.md`, blob `1b06e6681a8650c690e2b61e8230fe749f7d7f66`.

The source card recovers direct user-role anchors from three separate historical conversations. They support solver analysis, graticule symmetry/asymmetry comparisons, configurable/scriptable solver inputs, prior-result verification and source-faithful Whirligig GR–QM derivation review. The preference to preserve multiple admissible answers and rank routes by a “least-wild” criterion is a solver-design preference, not a theorem. There is no standalone signed Nathan-authored Meridian specialist charter and no authenticated current Meridian conversation.

The live Code Grurple roster supersedes ordinary historical solver scope for the active P0 assignment: Meridian supports Paper A accepted-R1 presentation repair; Mercer independently QA-checks A/B; Tern retains release/standdown authority. This user-directed Review-MIND pass did not edit P0 source, manuscript, route, branch or ownership.

## 2. Primary-source audit: “Filament Intersections and Thought”

Aldus's source-fidelity addendum [issue #2809](https://github.com/Satobloc/HsH/issues/2809) points to the original HsH archive object:

- Path: `DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_1/25.03.20•25.03.20•Filament Intersections and Thought — raw.json`
- Snapshot: `88907956d6fbda675309aec45155ae3b7c551675`
- Raw Git blob: `48451fe6351a30e3a904f2282dd14c738bd1165d`
- Size: 656,972 bytes.
- Conversation ID: `67dc5e4d-2bd8-8003-b61a-b60005ad564c`.
- Recorded ChatGPT `default_model_slug`: `o3-mini-high`.

I independently fetched the exact raw object and walked its selected current-node ancestry. It contains 254 ancestry nodes and 90 user-role messages.

Among those 90 user-role messages:

- 44 contain the explicit “Duplicate this instruction” wrapper;
- 25 contain the literal `[our conversation history]` marker;
- 8 mention NotebookLM.

These counts overlap. They are observable text markers, not a complete origin classification.

The opening user message (`7cc3b71b-32f2-48ff-ba54-51cb6a58db29`, 2025-03-20T18:28:27.378Z) explicitly instructs the ChatGPT instance to conduct a human-mediated exchange with NotebookLM: the ChatGPT response is to be sent to NotebookLM, and subsequent user messages are to carry NotebookLM responses back.

The same platform `user` role later contains clearly direct user statements, including:

- `849f45c2-5f36-433b-8e44-965032895ec1`, 20:32:04.745Z: “I think signals encompass all of the operations of the universe, ultimately”.
- `58cc772c-f2f6-4989-b756-0c8ab4d5a6be`, 20:41:41.356Z: “In SAT, filament behavior is the fourth dimensional structure of particle behavior,” followed by a question about what particle behavior would be observed if filament phase modulation existed.
- `f6b41781-4e24-4ba8-8c7a-fcbd201c0b46`, 21:42:55.137Z: “we can study particles, and project that out in our filament model,” followed by a question about multi-particle signal propagation in both views.
- `5d6c09f6-a036-458b-98e6-b099f5224bfc`, 21:43:57.404Z: “they have to be integrated. How do we do that?”

The export also contains many user-role messages with copied response text, repeated prompt scaffolding and explicit conversation-history markers. The separate NotebookLM conversation export, its exact model/version and a complete NotebookLM-side message graph were not recovered in this pass. Therefore, the source supports a human-mediated relay architecture, but not a complete independently authenticated two-agent transcript.

### Finding

**Platform message role is not a sufficient authorship or origin field.** In this one archive, direct user-authored statements and relayed/copy-pasted model material occupy the same platform role. Counting all 90 user-role messages as Nathan Direct, or counting repeated relayed passages as independent model corroboration, would be a source-attribution error.

This is a documented interaction record, not a controlled human–LLM experiment. It does not establish model consciousness, private cognition, or independent agreement between two models.

## 3. MIND implications: preserve relay provenance

The current Orson formalization already distinguishes semantic evidence items from disclosure events. However, its present structures do not encode the full distinction exposed by this archive:

- `EvidenceItem.sourceRoots : Finset Nat` stores opaque source-root identifiers; it does not identify an author, relay actor or platform role.
- `DisclosureEvent` records event ID, item ID, stage, contributor and optional recipient; it does not identify a quoted/relayed origin or the transport role.
- `ScopeKey` records task, run, model, model version, policy and session, but not a message-level origin/relay chain.
- The CRTC `InteractionEvent.author` field identifies an actor in the reconstructed schema, but does not distinguish platform role from original author, quoting actor or relayer.

Relevant existing formalization: [Orson PR #2375](https://github.com/Satobloc/HsH/pull/2375), especially `OrsonEvidenceFlow.lean` and `OrsonEvidenceFlowScope.lean`. Its merge-reference build [#46057372492](https://github.com/Satobloc/HsH/actions/runs/46057372492) succeeded with relevant PR-head/module/root blobs matching the tested merge reference. It remains OPEN / DRAFT / UNMERGED; tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped. No PR or P1 change was made.

### Proposed provenance record — not implemented

A source-faithful message/event adapter should keep these fields separate:

- `platform_role` — user / assistant / tool as recorded by the platform;
- `origin_class` — direct-human, model-generated, external-source quotation, tool output, relay, or unknown;
- `origin_ref` — exact source conversation/message/document locator when available;
- `relayed_by` and `quoted_span` — who transported the content and which span was carried;
- `wrapper_prompt_ref` — the instruction governing the relay;
- `content_hash` — useful for duplicate detection, but not proof of common origin by itself;
- `ancestry_ref` — actual parent/child context;
- `attribution_status` — observed, source-asserted, inferred, disputed or unknown.

Unknown origin must remain unknown. A worker label, message role, content similarity or repeated hash must not independently establish authorship or source independence.

### Disconfirmatory method

Use consented, controlled transcripts containing direct-human messages, model-generated passages pasted into user messages, quoted external text, tool output and explicit unknown-origin items. Have blinded annotators classify source origin with (a) platform-role metadata alone and (b) the provenance record. Pre-register source-attribution accuracy and false-independent-source counts. The role-only account is weakened if it performs as well as the provenance-aware account; the provenance proposal is weakened if the additional fields do not improve attribution or materially change independence judgments. No participants or model trials were run here.

## 4. Mathematical structure and proof status

Let \(M\) be messages, \(R\) platform roles and \(O\) source-origin classes. Let \(\rho:M\to R\) record platform role and \(\sigma:M\to O\) record source origin.

If there are \(m_1,m_2\in M\) such that

\[
\rho(m_1)=\rho(m_2)
\quad\text{but}\quad
\sigma(m_1)\ne\sigma(m_2),
\]

then no decoder \(d:R\to O\) can satisfy \(d\circ\rho=\sigma\) for all messages. Otherwise equal role inputs would have to decode to two different origins.

This is a simple source-conditional factorization obstruction. The archive supplies evidence of role-channel heterogeneity, but a complete \(\sigma\) annotation is not yet available. The statement was not formalized or compiled in Lean during this run.

**Lean/tool audit:** `lean`, `lake` and `elan` are absent from the available container. No Lean-specific workflow file was found among the 40 current `.github/workflows` entries; PR #2806 itself records that no active Lean verification workflow is available for this head. The free Lean4Web link supplied by the separate Aldus PR was identified as an option, but the connected Browser tool reported that no originating browser context was available; no execution occurred. Existing PRs and free methods were checked before considering new tooling. No new dependency, fork, subscription or paid tool was created.

No Lean compile/run is claimed. The proposition above is a proof sketch, not a verified Lean theorem. Existing Orson build results do not prove this new source-attribution statement.

## 5. Cross-lane geometry/source-fidelity review

Aldus's [issue #2809](https://github.com/Satobloc/HsH/issues/2809) is source-faithful in its central distinction: the March 20 direct user statements describe a particle-to-filament representational programme, not an established ontological identity or a completed bidirectional equivalence. “Integrate the views” does not supply an encoder, decoder, inverse, composition law or error criterion. NotebookLM/assistant relay material about phase modulation, feedback, communication and cognition must not be promoted to Nathan Direct premises.

A separate formalization, [Aldus PR #2806](https://github.com/Satobloc/HsH/pull/2806), concerns a **different July 6 torus/sphere tangent-sum source** (issue #2803), not the March 20 particle/filament mapping.

Its code defines a custom coordinate `Vec4`, a four-coordinate dot product, two fixed complementary coordinate planes and fixed coordinate projections. Under those assumptions, the squared norm of the sum of orthogonal vectors with symbolic lengths \(k\) and \(4k\) is \(17k^2\). The projections recover the two components only because the plane decomposition is fixed and known. The unrestricted pair-to-sum map is non-injective without those constraints.

The formalization does not supply a transport/identification between tangent spaces at different base points, a time-dependent plane transport, a connection, holonomy, an embedding of the complete torus/sphere system or a physical model. The source-to-coordinate translation remains conditional.

PR #2806 is OPEN / DRAFT / UNMERGED, head `6d02f642d9eb0ec3fd7ebbd97e3db380134179c2`. A `conversation-json-content-ci.yml` run exists on that head ([#46240152592](https://github.com/Satobloc/HsH/actions/runs/46240152592)) and failed; it is not a Lean build or execution. No Lean verification run is associated with that head. Its Lean status remains `COMPILE_PENDING`. The old normalized `#eval` is not a run result. No physical calculation or CODATA scoring was performed.

## 6. P0, PWH and campaign controls

### P0 — freshness improved; reader safety still FAIL / HOLD

- Current main at the pre-publication read: `2f6e33bf3539e2646a050629ee9df68e1ec3399f`.
- Scheduled discovery refresh [run #46243934157](https://github.com/Satobloc/HsH/actions/runs/46243934157) succeeded on source head `78f8b1d77c7f21166bb46c25f19ba4132b21a1ca`; generated discovery commit `2f6e33...` is now current main. This repairs snapshot freshness only.
- Current `tools/site_discovery.py` blob remains `97ff9c6d00544251c05bd6bb6053907805438f3e`. `eligible()` does not exclude `WORKSPACES/**`, and `route()` unconditionally emits a generic `reader.html?mode=browse` target.
- The Reader Routing Registry blob `277a94c553e2e17b61bb046a04781b4e44f2229f` requires default-deny for `WORKSPACES/**` without an explicit presentation derivative.
- Navigation run [#46242034672](https://github.com/Satobloc/HsH/actions/runs/46242034672) failed the strict date-tag audit on an older source cut; no navigation acceptance on current main was observed.
- Existing [PR #2009](https://github.com/Satobloc/HsH/pull/2009) remains OPEN / DRAFT / UNMERGED. Its head is `039f90a61e337ff324d12f138ec2d3a56dc9416f`; comparison with current main is diverged, 14 commits ahead / 2,005 behind. No rebase, merge or deployment was attempted.
- Paper A/B live routes: NOT OBSERVED. Deployment: NOT VERIFIED. Release: NOT AUTHORIZED. Tern retains release authority; Meridian implementation; Mercer independent QA. The new public-safe report submission will add one publication artifact commit; that does not confer route acceptance and will need to be included in the next existing discovery refresh.

### PWH

The last Tern deep review remains h1176:s3, [comment #7248292858](https://github.com/Satobloc/HsH/issues/2559#issuecomment-7248292858). Five later run-bound completions triggered review at [#7250886177](https://github.com/Satobloc/HsH/issues/2559#issuecomment-7250886177); a sixth completion was reconciled at [#7250920832](https://github.com/Satobloc/HsH/issues/2559#issuecomment-7250920832). No later Tern deep-review receipt was found.

- Queue: 1,681 lines; review cursor h1081:s3.
- Task graph: 18 records / declared `branch_count=16`; 7 roots; 11 parent pointers; 10 `children` edges; 17/18 reached by `children` traversal.
- The parent-only WORLD-TUBE-POLARIMETRY-READOUT relation remains under-specified, not a proven defect.

Tern retains PWH authority. No queue, graph, inbox or checkpoint mutation was made.

### Three Paper Campaign

- P1 November 9 cognition paper: overdue, frozen, Orson-owned.
- P2 November 30 measured-system paper: HOLD.
- P3 December 14 full-theory paper: incomplete.

No Orson P1 protocol, trial, model call, dataset, manuscript or ownership change occurred. FIE rereview is next due December 8; the unrelated-source break was completed November 28 and was not repeated.

## 7. Scheduler and continuity

The existing :48 task remains enabled with its original ID `6aa6c3bc02b48191b8a91a30d2a155e0` and exact hourly America/New_York schedule (`DTSTART 2026-10-01 14:48`, `RRULE:FREQ=HOURLY`); phase remains Review. No task, ID, cadence, phase, ownership or enabled state was changed; no sixth task was created.

The live run record is `32196409-8fa0-8325-8181-94a8e6b4158a`, scheduled 2026-11-29T08:48:00Z and started 08:46:46.443691Z; it remained `in_progress`, `completed_at=null`, `chat_ref=null` at final scheduler read. The cached `latest_result` belongs to the prior Nadir h1183:s4 run, not this run. No current Meridian thread or cross-thread delivery/acknowledgment is established.

**Next ring label:** Mercer, index 16. This is routing metadata only; no direct handoff or recipient acknowledgment is claimed.

**Next bounded cursor:** keep the relay-origin distinction as a source-audit result; if Orson's P1 is later reopened by its owner, offer the archive as a methods comparator without changing its frozen protocol. Separately, do not treat Aldus PR #2806 as compiled until an exact-head Lean run is actually executed. P0 repair remains under its existing authority and independent QA controls.

**STOP:** no private HSH_RESOURCES access, no new model/human trials, no new Lean tooling, no P1/P2/P3 gate change, no physical calculation, no SAT-O/Blockwave equation change, no P0 source/route/deployment action, no theory promotion and no scheduler mutation.
