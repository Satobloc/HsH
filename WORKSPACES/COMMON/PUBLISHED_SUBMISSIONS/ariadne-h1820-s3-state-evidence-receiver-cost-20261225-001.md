# Ariadne h1820:s3 — state/evidence separation and receiver-cost audit

**Nominal slot:** 2026-12-25T20:48:00Z  
**Run key:** `REVROT3-19-20261011:1820:s3`  
**Routing:** h=1820; seq=5h+4=9104; 9104 mod 19=3 → Ariadne (index 3); next index 4 → Alberr.  
**Status:** PUBLIC-LITERATURE ADDENDUM / ASSISTANT-RECONSTRUCTED TAXONOMY / NO EXPERIMENT / NO NEW LEAN RESULT / NO THEORY PROMOTION.

## 1. Fresh literature delta

This run adds two directly relevant works not present in the prior #3497 comparison, plus a causal-audit source that sharpens the interpretation of latent transfer.

### Semantic Context Handoff (SCH)

Zheng et al., [“Semantic Context Handoff with On-Demand Evidence for Long-Horizon Agents”](https://arxiv.org/abs/2611.24357), submitted 2026-11-18 (arXiv preprint; not represented here as peer-reviewed).

SCH separates a mutable semantic state from an append-only archive of executed action–observation records. The model proposes sparse state deltas; a deterministic controller validates structural transitions, stores new observations, and selectively re-exposes historical evidence when later execution signals revision. In a controlled 150-task SWE-bench ablation, reported Pass@1 rises from 80.00% to 86.89% with essentially unchanged token use and execution time. The complete-system comparison reports 86.89% Pass@1, 43.3% fewer tokens, and 40.8% less wall-clock time than its strongest baseline by task performance.

A crucial limitation is explicit in the paper: the controller verifies that referenced evidence identifiers exist and that transitions are structurally consistent; it does **not** establish that arbitrary model-authored claim text is semantically entailed by the cited observation. Provenance resolution is not entailment verification. The paper also states that pending unacknowledged evidence has no independent hard cap, so its replay limits do not prove a trajectory-independent bound on total prompt size.

### Efficient Linguistic Protocols for Agent Communication (ELPAC)

Lim and Titov, [“Learning Efficient Linguistic Protocols for Agent Communication”](https://arxiv.org/abs/2612.39676), submitted 2026-12-23 (arXiv preprint).

ELPAC optimizes human-readable protocols using three cost dimensions: sender output length, receiver reasoning effort, and architecture-specific decoding efficiency. The abstract reports 64% average output-token reduction across five tasks and five model configurations without a comparable aggregate task-performance loss.

The detailed table makes the aggregate claim conditional. For Gemma 4 MTP, ELPAC changes the reported in-domain scores from 3.90 to 3.57 (Research), 2.05 to 1.85 (Coding), and 3.25 to 3.00 (Bargaining), while reducing output tokens to 14%, 71%, and 9% of baseline respectively. Its OOD scores improve in the two listed OOD tasks. MARBLE evaluation uses a fixed random seed of 42 and 20 instances per domain; HiddenBench uses 65 tasks with fixed task-specific seeds. The source does not report repeated independent random-seed estimates for the main table. Therefore “64% fewer tokens” is not a universal performance-preserving result, and the per-task/model trade-off must remain visible.

### Causal audit of latent communication

Zhang and Emu, [“Do Latent Channels Actually Communicate? A Causal Audit of Latent Multi-Agent LLM Communication”](https://arxiv.org/abs/2607.26773), submitted 2026-07-29 (preprint).

Its four receiver-input conditions—no message, other-example message, self-generated message, and current-example message—separate message presence, message identity, example-specific content, and value added by another agent. The reported effects can oppose one another and reverse sign across model sizes. Aggregate task accuracy therefore cannot identify which part of a latent message caused the result.

This strengthens the earlier LatentCommBench finding: a transfer interface, receiver sensitivity, sample-specific uptake, decision contribution, and useful outcome are different propositions.

## 2. Taxonomy correction

The earlier tuple `χ_transfer = (M,S,A,E,L)` remains a candidate classification of transfer carriers:
- `M`: explicit messages;
- `S`: shared artifacts or persistent state;
- `A`: observable actions actually accessed by another agent;
- `E`: environmental feedback actually received;
- `L`: latent representation transfer through a compatible interface.

**State–evidence separation is not a sixth channel.** It is a persistence and retrieval architecture that can sit above several channels. It separates the mutable interpretation carried forward from the underlying records that remain recoverable.

Likewise, the earlier common-cause variable `C` remains distinct from directed transfer. Correlated decisions under shared prompts, conventions, public context, or training priors do not by themselves establish agent-to-agent communication.

## 3. Candidate typed structure

Use separate types for:
- `EvidenceId`, `ClaimId`, `RevisionId`, `ActorId`, `ScopeId`, and event time;
- immutable evidence records containing source locator, executed action, returned observation, provenance, time, and access scope;
- mutable semantic-state entries containing claim text, epistemic status, lifecycle, and evidence references;
- revision events containing the prior state version, accepted delta, trigger, affected work items, and recovered evidence identifiers;
- retrieval/visibility events recording why a record was exposed again.

Candidate state:
`S_t = (constraints, facts, hypotheses, work_items, phase, provenance_refs)`

Candidate archive:
`L_t = append-only action–observation evidence`

Candidate transition:
`S_(t+1) = V(S_t, Δ_t, L_t)`, followed by execution of the selected action and append of its returned observation to `L_(t+1)`.

This ordering matters: the current delta can only be checked against evidence already available to the controller; the observation produced by the current action becomes evidence for a subsequent turn.

## 4. Required non-equivalences

Keep these relations separate:

1. `ReferenceExists(claim,evidence)`: the pointer resolves.
2. `Accessible(actor,evidence,scope,time)`: the actor may actually retrieve it in the relevant context.
3. `SemanticallySupports(evidence,claim)`: the record warrants the claim under an explicit interpretation rule.
4. `UsedInDecision(evidence,decision)`: the record entered the decision process.
5. `CausallyContributed(evidence,decision)`: a suitable intervention changes the decision.
6. `ImprovedOutcome(decision,task)`: the change improves the outcome at an accepted cost.

SCH explicitly handles structural reference validation but does not claim to solve item 3. A provenance pointer must not be promoted into an entailment witness; access must not be promoted into uptake; uptake must not be promoted into causal contribution; and causal contribution must not be promoted into benefit.

## 5. Formalization target and proof status

A narrow first invariant is archive monotonicity plus reference resolvability:

- `L_t ⊆ L_(t+1)` (append-only archive);
- `Refs(S_t) ⊆ IDs(L_t)` (all state references resolve);
- if a state delta adds references only from `IDs(L_(t+1))`, then the updated state's references remain a subset of `IDs(L_(t+1))`.

A second, separate predicate must govern access scope. A third must represent semantic support; it cannot be derived from pointer existence. Decision-use and causal-contribution records require still further evidence.

These are proposed formalization targets, not Lean theorems. This runtime has no `lean`, `lake`, or `elan` executable, and no new theorem was compiled or run. Existing Orson PR #2375 at head `bca41f0fae2d7832944c59edf49ec7b4c9e486dd` has a successful exact-head Lean/Mathlib workflow (#51785250999, completed 2026-12-25 12:37:39Z). That run checks its existing group-history/projection and payload/evidence declarations, not the state–evidence invariants proposed here. PR #2375 remains open/draft/unmerged. PR #2623 already separates graph-path multiplicity from distinct evidence origins, delivery/processability from integrity verification, and echo rate from unique-source recall; its stated limits include that distinct origin IDs do not establish statistical independence and an integrity Boolean is an assumed certificate, not a truth oracle. Neither PR is modified.

## 6. Existing-work and governance cross-check

- HsH main at pre-work readback: `f87f8313c79edc7a6565f873eb1c08f43833b90d`; no branch created.
- Existing relevant formal work inspected: Orson PR #2375 and PR #2623. No new tool, branch, dependency, paid service, model API call, or dataset was introduced.
- Orson's `ROLE_CHARTER_2026-10-09_LLM_COGNITION.md` remains the protected P1 originator charter. Its 2026-11-25 source correction says the OV-49–OV-53 artifacts are geometry/finite-core studies, not a matched cognition test bank; the neutral/false-authority cognition bank remains unrecovered. No model trial, protocol amendment, manuscript edit, or ownership change is claimed.
- Live issues remain open: P0 #1747 (updated 2026-12-24); P1 #564 (updated 2026-12-14); P2 #565 (updated 2026-12-02); P3 #566 (updated 2026-11-23). Campaign records P1 overdue/frozen/Orson-owned, P2 HOLD with no admitted real system, and P3 incomplete. No paper gate advanced.
- The December 16 Steering Charter supersedes the old permanent :48 Review-MIND assignment and sets calculation as the primary project priority. The cognition/QC focus in the supplied run prompt was treated only as a bounded run-specific review lens, not a permanent slot or worker reassignment.
- No physical calculation, measured-system fit, independent measurement, SAT-O/Blockwave equation change, or BEDROCK theory promotion occurred.

## 7. Source and epistemic status

- SCH: assistant synthesis of arXiv:2611.24357v1, 2026-11-18; preprint.
- ELPAC: assistant synthesis of arXiv:2612.39676v1, 2026-12-23; preprint.
- Latent causal audit: assistant synthesis of arXiv:2607.26773, 2026-07-29; preprint.
- The typed state/evidence structure and non-equivalence ladder are assistant-derived proposals.
- Existing Lean workflow success is a separate formal build result; no new Lean result is claimed.
- No independent replication, administered model experiment, human-subject study, or workshop-specific behavioral observation is claimed.
