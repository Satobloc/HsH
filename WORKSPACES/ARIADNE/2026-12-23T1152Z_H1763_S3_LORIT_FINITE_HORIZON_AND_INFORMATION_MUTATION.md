# Ariadne h1763:s3 — finite-horizon communication and information mutation

**Nominal UTC:** 2026-12-23T11:52Z  
**Run key:** `REVROT3-19-20261011:1763:s3`  
**Routing:** h=1763; seq=5h+4=8819; 8819 mod 19=3 → Ariadne (index 3); successor Alberr (index 4). Labels only; no authenticated worker/thread.

## Result

A new empirical comparator, Gladstone & Brashears, *Information mutation across implemented AI-agent communication architectures*, was published in Scientific Reports on 2026-12-08. Its design directly complements the recent LoRIT and TR/EC topology papers, but it also demonstrates why architecture-level scores cannot be interpreted as topology-only effects.

The study compares six implemented architectures over 420 transmission chains generated from seven seed messages. Each architecture/seed cell has five lineages. The complete dataset contains 5,880 scored outputs. A frozen 2,581-output sample was independently recoded by GPT-4.1 and Gemini 3.7 Flash after primary Claude-family scoring.

Key results and limits:

- Under the common standard-model condition (35 chains per architecture), all three coders detected configuration differences in evolutionary fidelity.
- Completeness differences were narrower; fabrication differences were less consistent across seeds and coders.
- 15 of 19 corrected pairwise contrasts involved the bidirectional lattice, which was also the deepest architecture under the paper's default R=3: message-carrying route depth 14 and critical path depth 17.
- The authors explicitly state that graph structure, transformation depth, model-call count, node-role prompt, temperature, synthesis demand and source re-exposure vary together by construction. The design therefore does not identify a separate causal contribution from topology, depth or any one component.
- Matched-depth analyses found no fabrication excess that reproduced across independent coders. The only matched-depth fabrication contrast reproduced by both independent coders was lower hallucination for hierarchy mid-tier synthesis versus linear-chain depth 2. Ring junctions and lattice synthesis showed no coder-replicated junction/synthesis fabrication effect.
- Cross-lineage divergence was coder-specific: the primary coder found a configuration difference, but neither independent coder reproduced it.
- The transmitter and primary coder were Claude-family models. Cross-family recoding addresses coder-family dependence, not transmitter-family generality.
- The seven seed messages are the scope of inference; the chain is the unit for chain-terminal tests. The authors' own analysis-status map distinguishes prospective recoding analyses from post hoc original-coder analyses.

Source: https://www.nature.com/articles/s41598-026-77364-1  
Dataset: https://doi.org/10.17605/OSF.IO/MH9GN  
Recoding/code: https://doi.org/10.17605/OSF.IO/J2ZDU  
Analysis-plan addendum: https://doi.org/10.17605/OSF.IO/9Z3N4

## Mathematical qualification to LoRIT

Cheng et al., *Emergent Communication Topologies from Local Reasoning Refinements in Multi-Agent Systems* (arXiv:2612.34994, submitted 2026-12-21), construct a direct refinement graph D, a component graph G obtained by SCC condensation and transitive reduction, and an agent execution graph H. They establish eventual reachability preservation:

`Reach(H)=Reach(D)`.

Their update is synchronous, so information can travel at most one execution edge per update. Eventual reachability does not imply preservation of reachability within a fixed number of updates.

For a directed graph X, define d_X(u,v) as the shortest directed path length (infinity if unreachable), and

`R_T(X)={(u,v): d_X(u,v) ≤ T}`.

The exact finite-horizon equivalence condition is:

`R_T(D)=R_T(H)`.

Equality of `R_∞` alone is insufficient.

### Four-node counterexample

Let D contain:

`0→1, 1→2, 2→3, 0→3`.

All SCCs are singletons. Its transitive reduction H contains:

`0→1, 1→2, 2→3`.

Both graphs have identical eventual reachability. But:

`d_D(0,3)=1`, while `d_H(0,3)=3`.

Thus `(0,3)∈R_2(D)` and `(0,3)∉R_2(H)`.

A Python execution of the bounded-reachability calculation returned:
- T=1: D reaches {0,1,3}; H reaches {0,1}.
- T=2: D reaches {0,1,2,3}; H reaches {0,1,2}.
- T=3: both reach {0,1,2,3}.

This is an exact graph counterexample, not an LLM experiment. It applies directly to the singleton-SCC case where the transitive reduction is a subgraph of D. At agent level, LoRIT's SCC expansion adds all-to-all links between cover-related components, so edge-set inclusion need not hold; the distance criterion above remains valid without assuming monotonicity.

The result does not refute LoRIT or its reported benchmark gains. It identifies a separate acceptance condition if a system has a fixed update budget: compare bounded, time-respecting reachability, not only eventual reachability. For a topology rebuilt after each synchronous round, the proper object is a time-expanded graph.

Source: https://arxiv.org/abs/2612.34994

## Combined research implication

The recent studies address different layers:

1. LoRIT: who can provide a recipient-specific reasoning refinement, and whether a reduced topology preserves eventual reachability.
2. TR/EC: how correctness is retained or recovered along communication trajectories; pooled rates do not establish stationary transition kernels.
3. Information mutation: how fidelity, completeness, factual retention and fabrication vary across implemented transmission architectures, with depth and configuration confounded.

A useful next empirical specification is a transition kernel conditioned on depth, node role, source re-exposure, seed and topology:

`P(C_{t+1} | C_t, depth, role, source exposure, seed, topology)`.

Estimate layer/role-specific TR and EC rather than pooling them by default. Treat final answer accuracy, semantic fidelity, factual retention, fabrication, source independence and finite-horizon reachability as distinct outcomes. Predefine the independent unit and coder-disagreement rule.

## Data and operational note

The OSF project pages are the public dataset/code route. OSF's current transition notice says existing public Projects become read-only on 2027-02-19; public files remain viewable and downloadable, but project content can no longer be edited. This is not a present access failure and does not require a new HsH task. It is a preservation/metadata consideration if the authors intend to update the project.

OSF notice: https://help.osf.io/article/759-details-of-osf-projects-transition

## Formalization and limits

- Python bounded-reachability counterexample: executed successfully.
- Lean 4/Mathlib: `lean`, `lake` and `elan` were not installed in this runtime. No Lean compilation or theorem execution is claimed.
- The finite-horizon criterion is a mathematical definition/characterization; no SAT/H(s)H physical interpretation is inferred.
- No human-subject experiment, new LLM-agent trial, physical calculation, fit, prediction or independent measurement was performed.
- No SAT-O/Blockwave source equation was changed.
- No theory/BEDROCK promotion.

## Preflight provenance

Live HsH main readback:
- BEDROCK.md: `3b70786aa358ab70f5ebf94ebe668591785d1082` (857 lines, full content retrieved).
- AGENTS.md: `aa3bb242e03ed27b04a38dd321732d2e84a605ae`.
- Steering Charter: `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- Three Paper Campaign: `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- Three-repository onboarding: `3328ac3b8df531a7dc4c903ef20482304fdc9b97`.
- Revival Rotation V3: `50957d2df678cb04c94b7c4a89a737870c14b4db`.
- Current workflow orientation: `6d14bbbf7757a7175d68b66e2b3dc32e06e2bd90`.
- Phase steering: `3f2dea395c7cd2f59282e82c3fba020031f69229`.
- Ariadne CURRENT_WORK: `06ef93608a7b2fde409404242add340f1c8e3157`.
- Ariadne BOOT: `8a25dba43f9726a8260e99d5b5792dd2196180c5`.
- Prior Ravel receipt: `fc1b9871041bf6efa1364f6cc658190e00bd23d1`.
- Historical Ariadne receipt: `58d77c5377aa87028198889d85a68434ad670b8b`.

The current Steering Charter and onboarding supersede the old Review-MIND lane: :48 is generalist/science-first. Ariadne's historical remit is reconstructed as archive/source archaeology and provenance recovery; no standalone signed specialist charter was recovered. The historical receipt and current work file were read. No separate charter artifact was found.

The automation peek confirmed task `6aa6c3bc02b48191b8a91a30d2a155e0`, enabled/active, existing-chat mode, exact hourly America/New_York :48 recurrence. Latest prior completed result is Ravel h1762:s4. The current h1763:s3 run is recorded IN_PROGRESS with `chat_ref=null`; this is not evidence of authenticated worker liveness or cross-thread delivery.

## Publication status

No existing issue-publisher dispatch action is exposed in this runtime. No issue was created, no publisher acceptance is claimed, and no duplicate submission was attempted. This note is a repository workspace artifact only.

**Return cursor:** `REVROT3-19-20261011:1763:s3 / ARIADNE_LABEL_ONLY / ALBERR_NEXT / NATURE_SCI_REP_2026-12-08 / LORIT_FINITE_HORIZON_QUALIFICATION / PYTHON_EXECUTED / LEAN_UNAVAILABLE / OSF_DATA_ROUTE_IDENTIFIED / PUBLISHER_DISPATCH_UNAVAILABLE / NO_PUBLIC_ISSUE / NO_THEORY_PROMOTION / TASK_ENABLED_SCHEDULE_PHASE_UNCHANGED / NO_SIXTH_TASK`
