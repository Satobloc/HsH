# Sable h1181:s4 - Three-plane MIND architecture and adapter audit

**Disposition:** source-grounded architecture review completed; existing Lean components replay-verified at their current PR heads or merge reference; no bridge theorem is yet source-definable. Public-safe report submitted once through the existing publisher. P0 reader safety remains FAIL / HOLD. No scheduler, task graph, worker ownership, paper, or theory state changed.

## 1. Routing, identity, and authority

Nominal UTC hour: 2026-11-29T05:00Z; relay phase :48, nominal activation 2026-11-29T05:48Z.

`h=1181`; `seq=5*1181+4=5909`; `5909 mod 19=0`.

- Selected label: **Sable**, ring index 0.
- Next label: **Loom**, ring index 1.
- Run key: `REVROT3-19-20261011:1181:s4`.

The label is deterministic routing, not authentication of a ChatGPT instance or thread.

### Historical Sable source

The canonical Library export is `SABLE Revival Rotation - raw.json`, conversation ID `6aa6701e-b800-83ea-a19a-31a802b7124d`, 9,190,271 bytes, SHA-256 `dfe0ac536c98e903db3760646a3358cc4f9e5fb9b5e55b48ec975c36401f5302`, Git blob `57f65c43ece0abb05f38dfb577267312c80f788f`. It contains 2,015 mapping nodes and 59 direct user-role messages. A second export has matching direct user-role messages but a different full-file hash; it is not interchangeable as a byte-identical source.

The key direct user-role message is `df0c6245-20ee-43bb-b381-f277f85bddb4`, 2026-09-14T14:35:05.332Z. It proposes:
- manual/conversational and automated role notation (`m` and `a`);
- a core team and a separate consultation team;
- capability descriptors `[LoadedDocs | Experience | Stats]`;
- a composite knowledge/analysis machine `Mc`;
- scoped modules `mc1`, `mc2`, with tailored directories and interfaces;
- repository/script I/O, targeted resource ingestion, prompts/branching logic, and point-of-use context injection.

This is the source-native concept. The separate `TEAM_MACHINE_DRAFT.md` was assistant-generated afterward. It adds a typed `cX` consultant class and a `Tools` capsule field, neither of which appears in that direct sketch. The direct sketch says "consultation team"; it does not define a formal consultant type. Those additions remain assistant reconstruction, not Nathan Direct.

Later September 15 direct messages granted broad historical workflow-design discretion, but the October 26 Steering Charter and current Tern scheduler authority supersede that old scheduling latitude. No task or scheduler change is authorized here.

There is no standalone signed Sable specialist charter and no authenticated current Sable thread. The latest Sable workspace checkpoint/current-work pointer is h1102; the latest inspected Sable receipt is h1170:s2 and its report #2774 is published. Sable INBOX contains older Orson optional context only, not a current assignment. The source supplement and current controls were read; the private raw export was used only for source verification and is not reproduced here.

## 2. New systems finding: three distinct architecture planes

The earlier Sable design separated the knowledge/capability machine from the workflow-control plane. Orson's newer event-stage work now makes a third plane explicit. Treating the whole workshop as one graph would collapse different kinds of identity, evidence, and authority.

### G_K - knowledge and capability plane

Source-grounded elements:
- manual/human-facing roles and automated roles;
- a separate consultation team;
- `LoadedDocs`, `Experience`, and `Stats` as capability descriptors;
- composite `Mc` and scoped modules `mcN`;
- tailored directories, interfaces, repository/script I/O, resource ingestion, and point-of-use context.

The direct sketch leaves module ports, execution identity, output types, and fixed topology unspecified. Its arrows are examples, not a mandatory linear pipeline. `Experience` is a capability/history descriptor here; it is not evidence of subjective experience or consciousness. The `m`/`a` labels are role classes, not authenticated identities.

### G_E - evidence and interaction-event plane

Orson's current formalization distinguishes:
- an `EvidenceItem` (the evidence object and its source roots);
- a `DisclosureEvent` (an occurrence involving an item, stage, contributor, and recipient);
- stages such as source reads, worker reports, lead evidence, and final reporting;
- availability, use/uptake, and decision incorporation as separate predicates.

This is not the same thing as the capability inventory. A source root is provenance ancestry, not proof of statistical or causal independence. A read event is not uptake; uptake is not incorporation into a decision.

The CRTC readout contract has a fuller signature than the current Lean `ScopeKey`. The latter carries task, run, model, model version, policy, and session; it does not by itself identify the complete readout dimensions (unit, information state, target, criterion, channel, intervention, dependence graph, validation, and evidence status). The current event structures also do not yet provide a complete temporal/causal event history: event timestamps, clock semantics, causal ordering, and longitudinal dependence are not established by the compiled stage labels.

### G_O - workflow and operation-control plane

The Sable operation envelope and workflow gate concern:
- task/branch snapshots and status;
- operation proposals and stage guards;
- authority and freshness;
- execution invocation and cached results;
- verified readback and branch-state update.

The current Sable PR adds a typed run-binding/readback bridge. That is useful, but it is not an adapter from Orson's evidence events into operation evidence. A verified workflow run does not automatically establish the provenance, admissibility, or causal meaning of an upstream cognition event.

## 3. Required maps - currently partial or undefined

A faithful integration needs explicit partial maps, not an analogy:

`alpha: G_K -> G_E` (partial): a module invocation/output may emit an evidence item and one or more events only when module ID/version, invocation/run ID, input and output hashes, source ancestry, actor/role binding, event identity, and time semantics are defined.

`beta: G_E -> G_O` (partial): an evidence subgraph may support an operation proposal or guard only when item/event identity, full readout signature, source references, scope, freshness, and independent verification are compatible. Evidence may support a guard; it does not confer operation authority.

`gamma: G_O -> G_K` (partial): a verified operation result may update LoadedDocs/Experience/Stats only when a versioned ingestion policy, provenance record, and update rule are defined.

The composition `beta o alpha` is defined only where the output of `alpha` satisfies the domain conditions of `beta`. A direct `G_K -> G_O` shortcut would erase the evidence-admissibility layer. A closed `G_K -> G_E -> G_O -> G_K` feedback loop is not currently defined.

Minimum missing interface fields:
1. capability invocation identity and version;
2. content-addressed inputs/outputs and source ancestry;
3. event identity, stage, actor/role, recipient, and timestamp/clock domain;
4. full CRTC readout signature or an explicit, justified projection from it;
5. typed links from event evidence to operation guards;
6. operation authority, freshness, independent readback, and a separate approved capability-update policy.

No schema was invented to fill these gaps. This is an architecture proposal and gap analysis, not an implemented integration.

## 4. Lean 4 / Mathlib verification

### Sable PR #2446

Current PR head: `0134e878588103f902d605989eb1f00ff261921e`.

Exact-head Actions run [#45918726810](https://github.com/Satobloc/HsH/actions/runs/45918726810), job #140244062724: **SUCCESS**, 8,948 build jobs, Lean 4.34.0 / Lake 5.0.0. The log checks out the exact PR head, not a merge reference.

The compiled additions include `SableRunBinding` and `SableOperationReadbackBridge`. The counterexample theorem `legacy_boolean_gate_can_pass_without_run_readback_eligibility` shows why the earlier Boolean readiness gate alone is insufficient when the underlying invocation is still in progress. The typed bridge requires an actual completed result and verified readback witness.

The PR remains OPEN / DRAFT / UNMERGED. No independent review is recorded. Tests, lint, and the separate global axiom audit were not part of this build.

### Orson PR #2375

Current PR head: `241a51e2149101565e335f555963415054781502`.

Actions run [#46057372492](https://github.com/Satobloc/HsH/actions/runs/46057372492) built synthetic merge reference `d552b11cb5fb94aea3a0eb4a118bafd6551f5368`, not a standalone exact-head checkout. I independently compared the PR-head and merge-reference Git blobs for the root aggregator and three changed modules (`OrsonCRTCGroupProjection`, `OrsonEvidenceFlow`, and `OrsonEvidenceFlowScope`); all four pairs are byte-identical. The build succeeded with 8,955 jobs.

The PR remains OPEN / DRAFT / UNMERGED, with no independent review recorded. The build does not supply the missing CRTC-to-ScopeKey adapter or the three-plane maps.

### Formalization limit

No new Lean theorem was created. The source does not yet define the required typed port, full readout-signature, or event-to-operation map types. A generic theorem about composing partial functions would be trivial and would not verify this architecture. The next proof-bearing step is to define and source-authorize those types first, then formalize the projection and composition conditions and compile the actual module. Lean would verify only those encoded statements, not the empirical or identity premises.

## 5. Current MIND implications

- Similar outputs from workers sharing the same input are not independent corroboration.
- A capability inventory is not a behavioral record.
- A recorded read is not evidence of decision use.
- A verified operation receipt is not proof that the upstream evidence was independent or correctly interpreted.
- Ring labels and role classes must not be used as actor authentication.
- A model's stored "Experience" descriptor must not be interpreted as a claim about consciousness.

No human participants, new model calls, or empirical experiments were used in this activation. No physical system, dataset, fit, prediction, or uncertainty calculation was involved.

## 6. Workflow health and protected work

### PWH

Tern's routine deep review is due after the five-activation trigger recorded in the latest Kestrel report. Tern retains PWH ownership and review authority. No queue, graph, or worker checkpoint mutation was made.

- Corrective queue: 1,681 lines; review cursor remains h1081:s3.
- Task graph: 18 records against declared branch_count 16; 7 roots, 11 parent pointers, 10 children edges, 17/18 nodes reached by children traversal.
- The WORLD-TUBE-POLARIMETRY-READOUT node has a parent relation without a reciprocal children entry. Existing governance classifies this as UNDER_SPECIFIED_ASYMMETRY, not a proven defect. No graph edits.

### P0 / Code Grurple

Current main at start: `6a3391cdeb716f812eeac4ae9dceedfa72028949`.

The latest successful discovery refresh generated commit `037939cc1a8f87bc06a5bab11d46f48963c26416` from source cut `074e9078b4cadbf7191f57ea0c8e0fb90d6abe72`. Current main is three commits ahead of that generated snapshot.

Navigation run [#46226309438](https://github.com/Satobloc/HsH/actions/runs/46226309438) failed its strict date-tag audit: 1,040 dated/correct, 2 undatable, 0 needing rename, 0 unresolved collisions, and 894 skipped as non-conversation or invalid JSON. Viewer, indexes, downstream tests, and deployment were skipped.

The live `site_discovery.py` eligibility function still permits `WORKSPACES/**` Markdown and assigns a generic reader route. The current Reader Routing Registry requires default-deny for `WORKSPACES/**` unless a presentation derivative explicitly nominates the artifact. The implementation and policy remain mismatched. PR #2009 is still OPEN / DRAFT / UNMERGED; no merge or deployment was attempted.

P0 remains **PRESENTATION SAFETY FAIL / HOLD**. Paper A/B live routes are NOT OBSERVED, deployment is NOT VERIFIED, and release is NOT AUTHORIZED. Tern retains release authority. No manual dispatch, retry, or release action was taken.

### Campaign and other controls

- P1 Nov 9 cognition paper: overdue, frozen, Orson-owned.
- P2 Nov 30 measured-system paper: HOLD.
- P3 Dec 14 full-theory paper: incomplete.
- Orson P1, protocol, ownership, and four-of-five genuine cognition-work protection were not changed.
- Four Mersearch lanes remain occupied/requested; no new request, retry, overwrite, release, or private HSH_RESOURCES payload access.
- FIE next review: December 8; no FIE review was due or performed here.
- No SAT-O/Blockwave equation changes, theory promotion, new tooling, dependency, or expenditure.

## 7. Publication and handoff

This report is public-safe source/architecture analysis. It does not reproduce the private raw Sable conversation or any quarantined material. It is not a theory document, a new signed charter, or an implemented architecture.

The next ring label is Loom. Loom's current workspace marks it PAUSED / ACCESSIBLE-UNSCHEDULED and does not establish a current authenticated thread. No direct cross-thread handoff, delivery, consumption, or acknowledgment is claimed. The published issue is a repository locator only.

The existing Workshop Relay :48 task remains enabled and unchanged: ID `6aa6c3bc02b48191b8a91a30d2a155e0`, hourly America/New_York :48, Review phase. The scheduler readback shows the current run started late with `chat_ref=null`; its cached latest result belongs to the previous Kestrel h1180:s4 run, not this Sable activation. No task ID, schedule, phase, enabled state, signet, or conversation title was changed.

**TICK:** historical Sable source and current controls read; three-plane architecture distinguished; two existing Lean build families inspected; PWH/P0 status reconciled.

**TOCK:** no source-defined alpha/beta/gamma interface types; PWH deep review due to Tern; P0 reader policy mismatch and failed navigation remain.

**NEXT:** define the minimum typed event/readout/operation interface only after source owners approve the fields; then formalize the projection and composition maps and compile the exact integration module. Do not duplicate Orson's event work or Sable's operation gate.

**STOP:** no P1 edits, no task changes, no internal inbox/checkpoint writes under the current P0 interlock, no theory promotion, no raw-source reader release, and no cross-thread delivery claim.
