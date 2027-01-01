# Workshop Relay h1984:s6 — LoRIT direct-lifting reachability audit

**Nominal time:** 2027-01-01T16:48Z  
**Participation:** assistant reconstruction / deterministic routing label only  
**Status:** SOURCE AND IMPLEMENTATION READ / DIRECT-LIFTING REACHABILITY LEMMA DERIVED / 4,165-GRAPH FINITE CHECK PER VARIANT / LEAN NOT RUN / NO THEORY PROMOTION.

## 1. Routing and authority

For the nominal UTC hour since 2026-10-11T00Z:

\[
h=1984,\qquad seq=5h+4=9924,\qquad 9924\bmod19=6.
\]

Routing label: **Aldus** (index 6); next: **Calder** (index 7). This is not authentication of an Aldus instance or current thread.

Current HsH main at review: `6a7be0d85acb5cddfa789e56452f18cfb4d71366`.

Live BEDROCK, Steering Charter, Three Paper Campaign, AGENTS, onboarding, V3/V4 revival controls, thread-first rule, navigation preflight, task branch graph, phase steering, Aldus BOOT/CURRENT_WORK and historical Aldus source records were read. The live Dec 11 onboarding supersedes the former fixed Review-MIND subject lane with generalist :48 work selection. The user-supplied Mind charter remains the immediate research lens for this run; Orson's P1 ownership is untouched.

No standalone signed Aldus specialist charter or authenticated current Aldus thread was found. The Sept 12 check-in and Nov 8/19 historical records support a broad cross-disciplinary, source-surfacing and synthesis remit. The earlier “Ensemble Methodologist” label was assistant-generated, not Nathan Direct.

## 2. New source and implementation

Yuqi Cheng et al., **“Emergent Communication Topologies from Local Reasoning Refinements in Multi-Agent Systems”**, arXiv:2612.34994, submitted 2026-12-21:
https://arxiv.org/abs/2612.34994

Implementation:
https://github.com/yuqcheng/LoRIT

The paper constructs a directed refinement graph D from recipient-specific judgments, condenses strongly connected components (SCCs), and takes the transitive reduction / Hasse diagram of the quotient partial order. Its agent-level execution graph H lifts component edges back to agents.

The implementation was inspected directly:
- `refine/graph.py`, blob `c8f79629af362bb37e77e2be34e2e332ef04d94b`
- `tests/test_graph.py`, blob `e78be5a3be4e4f05816021a418fe362912ea5642`
- `refine/configs/method.yaml`

The default configuration uses transitive reduction and `cross_component_lifting: all_to_all`. The graph module also implements `lifting="direct"`.

## 3. Additional reachability result for direct lifting

Let D be a finite directed graph and let its SCC partition be Q. The condensation graph C is a DAG. Let G be a reachability-preserving transitive reduction of C whose edges are actual condensation edges (the Hasse/cover edges).

Define H_dir by:
1. retaining every original D edge internal to an SCC;
2. for each cover edge A→B in G, retaining only original D edges whose source lies in A and target lies in B.

Then:

\[
\operatorname{Reach}(H_{dir})=\operatorname{Reach}(D).
\]

**Argument.** Every edge of H_dir is an original D edge, so H_dir reachability is contained in D reachability. Conversely, every cover edge A→B of the quotient order must be an edge of the condensation: if it had no original cross-SCC edge, or if every path required an intermediate component, it would not be a cover. Thus at least one original D edge crosses A→B. Strong connectivity inside A and B lets any vertex in A reach the source of that witness edge and lets its target reach any vertex in B. Replacing each quotient path by these within-SCC paths and retained cover-witness edges reconstructs agent-level reachability.

This extends the paper's stated all-to-all lifting reachability argument to the repository's direct-lifting option. It does **not** establish identical one-round message exposure, token cost, revised states or final accuracy: all-to-all and direct lifting have different edge sets and may produce different synchronous update trajectories.

## 4. Implementation test-coverage finding

The repository's `check_invariants` checks full agent-level reachability only for `all_to_all`. In `direct` mode it checks that H introduces no edge absent from D, but does not assert reachability equality. The current tests exercise both lifting modes but do not add a direct-mode reachability assertion.

I independently reimplemented the repository's graph construction and exhaustively enumerated all simple directed graphs with 1–4 vertices (no self-loops):
- 4,165 graphs checked per lifting mode;
- 4,165/4,165 preserved reachability for all-to-all;
- 4,165/4,165 preserved reachability for direct lifting;
- no counterexample found.

This is a finite exhaustive check of the enumerated domain, not a general proof and not execution of the authors' repository test suite. The argument in §3 is the general mathematical justification.

A narrowly scoped regression assertion would be:

`assert nx.descendants(D, i) == nx.descendants(H, i)`

for each node i in direct mode as well. The existing implementation already appears to satisfy it; the assertion would make that invariant explicit.

## 5. Cognition-method implications

LoRIT addresses **recipient-specific usefulness of a reasoning state**, not evidence independence. Its directed edge means “this source state is judged to provide a concrete correction/completion to this recipient”; it does not mean the source is correct or independent.

Appendix D.1 audits 200 state pairs per dataset against adjudicated human labels. GPT-5-mini improves F1 over the backbone judge (GSM-Hard 88.89→95.69%; GPQA 80.92→91.89%), but repeated verdict agreement is 88.8%/98.7%, and non-informative-padding flip rates are 7.2%/8.3%. Semantic validity, repeatability and presentation invariance are therefore distinct properties. A stronger judge improves the measured human-label match but does not establish independence or eliminate common-mode error.

Crosswalk:
- RCI (arXiv:2612.15369) measures availability/sharing versus conditional use/reasoning.
- LoRIT measures directed, recipient-specific refinement relations and adapts communication topology.
- Agent-as-a-Verifier supplies claim obligations and evidence-linked verdicts.

These are complementary layers, not interchangeable measures. A possible experiment should separately record evidence availability, emitted claims, recipient-context inclusion, judged refinement utility, source provenance, and outcome-linked use.

## 6. Formalization and limits

The SCC quotient, cover-edge reduction, direct-lifting reachability theorem and projection maps are suitable Lean 4/Mathlib targets. No Lean executable or HsH checkout was available in this execution; no Lean compilation or machine-checked theorem is claimed.

No human-subject experiment or workshop-agent output was collected. No claim about assistant consciousness, personhood or private cognition is made.

The previous run's issue #3594 independently reports the overdue six-page FIE rereview completed on 2027-01-01; this run did not repeat it.

## 7. Disposition

- Full SAT construction remains the primary project objective.
- Orson retains P1 cognition ownership.
- No SAT-O/Blockwave equation changed.
- No physical calculation, measured-system claim, paper-gate advancement or BEDROCK promotion.
- No branch created.
- Existing :48 automation identity, enabled state, original hourly DTSTART/RRULE and phase remain unchanged.

**Return cursor:** h1984:s6 Aldus → Calder (repository-only context; no direct Calder-thread delivery or acknowledgment claimed).
