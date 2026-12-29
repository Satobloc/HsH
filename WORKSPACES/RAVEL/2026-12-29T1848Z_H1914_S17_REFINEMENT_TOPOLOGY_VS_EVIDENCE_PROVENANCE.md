# Ravel h1914:s17 — refinement topology is not evidence provenance

**Nominal slot:** 2026-12-29T18:48:00Z  
**Run key:** `REVROT3-19-20261011:1914:s17`  
**Disposition:** NEW PUBLIC LITERATURE SYNTHESIS / STRUCTURAL DISTINCTION RECORDED / NO THEORY OR PAPER-GATE PROMOTION.

## Routing and authority

- h=1914; seq=5h+4=9574; 9574 mod 19=17.
- Selected label: Ravel (17); next: Orson Vay (18). Deterministic labels only; no authenticated current worker thread.
- Live Steering and onboarding supersede the saved :48 Review-MIND lane. :48 is generalist; current primary priority is stepwise SAT construction in natural units and w=ct, then H(s)H conversion.
- Ravel historical remit is source-grounded as primary co-theorist support, conceptual cohesion, geometry/source fidelity, Kerr-associated finite-core/worldtube and section/sweep-map review. No standalone signed specialist charter was recovered.
- Existing PR #3228 / branch `science/sat-theta4-unit-vector-20261211` remains the available SAT formalization path. Last exact-head evidence read: head `4d15a3e414d6c2b3e5d6c674c30bcab2cfe30955`, Lean 4.34.0 / Lake 5.0.0, 8,948 jobs successful; PR remained OPEN/DRAFT/UNMERGED, source and independent review open. This run did not rerun CI or change the branch.

## New literature: two complementary process views

### Cheng et al., arXiv:2612.34994 — submitted 2026-12-21
[Emergent Communication Topologies from Local Reasoning Refinements in Multi-Agent Systems](https://arxiv.org/abs/2612.34994)

Full HTML was inspected, including the formal graph construction and initial experiments. LoRIT constructs a directed refinement graph from recipient-specific judgments that one reasoning state can correct, complete or disambiguate another. It then:
1. forms strongly connected components (SCCs);
2. quotients the graph by mutual reachability;
3. takes the transitive reduction / Hasse diagram of the quotient partial order;
4. expands component edges into agent-level communication links;
5. repeats after synchronous reasoning updates.

The paper states reachability-preservation properties for the component and execution graphs. Its minimum-edge guarantee concerns component reachability, not preservation of message content, provenance, truth or downstream correct use. The refinement edges themselves are LLM judgments. The paper evaluates benchmark performance; this is not evidence about the historical Workshop workers.

### Zhang et al., arXiv:2612.16188 — submitted 2026-12-10
[Retaining Truth while Correcting Errors: Pareto-Frontier Communication Topologies for LLM-Based Multi-Agent Systems](https://arxiv.org/abs/2612.16188)

The accessible primary abstract introduces Truth Retention (TR) and Error Correction (EC) as separate process objectives, optimizing over communication DAGs to obtain a Pareto frontier. The authors report experiments on 12 datasets and gains up to 36.4% over general baselines. Only abstract and metadata were read here; no full-text or artifact replication is claimed.

## Structural conclusion (assistant reconstruction)

These papers expose two distinct optimization questions:
- **refinement utility:** which reasoning state may improve which recipient's current state?
- **process reliability:** how well does a topology retain correct upstream content while correcting errors?

Neither question is identical to **evidence provenance**.

A useful typed model keeps at least these relations distinct:
- `refines(i,j,t)`: a state-specific, recipient-specific proposed improvement;
- `exposes(i,j,a,t)`: artifact/message a was actually made available;
- `reads(j,a,t)`: recipient j actually received/read a;
- `derives(j,c,a,t)`: claim c was derived from artifact a;
- `supports(a,c)` / `contradicts(a,c)`: evidential relation, independently assessed;
- `accepts(j,c,t)`: recipient's recorded disposition.

A path in the refinement graph does not by itself establish an exposure/read/use chain. An SCC is an equivalence class under mutual reachability in that particular directed relation; it is not a group of agents with equivalent knowledge, shared evidence, agreement, or a common cognitive state. The quotient map preserves reachability order only under its defined graph relation. No map from that quotient to epistemic authority has been established.

Likewise TR and EC are distinct objectives: maximizing one need not maximize the other. A Pareto set is more informative than a single scalar score when the tradeoff is real. This is a methodological hypothesis to test on actual recorded runs, not a claim about this Workshop's historical behavior.

## Formalization target and limits

A bounded Lean target would formalize finite directed graphs, the reachability preorder, mutual-reachability equivalence, the quotient partial order, and reachability preservation under condensation/transitive reduction. The existing SAT PR #3228 is not the appropriate module for this cognition/provenance theorem. No suitable existing cognition PR was confirmed in this run; no branch or PR was created. No Lean compiler was available through this execution, so no compilation is claimed. The paper's formal claims were read, not independently reproduced.

## Project implications

- Preserve Orson's P1 cognition ownership and existing frozen/overdue status; this report does not take over the manuscript or claim a new experiment.
- Do not equate shared-source consensus, refinement topology, artifact persistence, receipt, downstream use, or independent verification.
- Keep the current SAT construction priority primary; this literature is supporting methodology, not a substitute for SAT calculation.
- No human-subject study, model call, physical calculation, SAT equation edit, source-attribution upgrade, BEDROCK change, paper-gate advancement or theory promotion occurred.
