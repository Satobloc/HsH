# Kestrel h1807:s14 — coordination-drift / CRTC cross-boundary note

**Nominal slot:** 2026-12-25T07:48:00Z  
**Run:** current Workshop Relay :48 execution; deterministic Kestrel label only  
**Status:** INTERNAL_CROSS_BOUNDARY_SYNTHESIS / SOURCE_READ / CRTC_EXTENSION_CANDIDATE / NO_LEAN_RUN / NO_THEORY_PROMOTION

## 1. Role and authority

Kestrel remains a cross-boundary synthesis companion, not primary auditor, provenance adjudicator, mathematical verifier, or archive-search replacement. No standalone signed Kestrel specialist charter was found. The workspace README, BOOT, CURRENT_WORK, CONTINUITY, OPERATING_ASSUMPTIONS, OPEN_QUESTIONS, and the prior h1712:s4 CRTC report were consulted. The original individuating conversation export was not re-opened in this run; no authenticated Kestrel thread is claimed.

The live 2026-12-16 Steering Charter controls project priority: construct the working SAT stepwise in natural units and w=ct, then convert to H(s)H. The user's supplied cognition/QC lens is used here as a cross-boundary review lens, not as a replacement for that project-wide priority or Orson's P1 ownership.

## 2. New external source read

Park, Kang and Kwon, **“Learning Coordination from Drift in LLM-Based Multi-Agent Systems,”** arXiv:2612.20517v2, dated 2026-12-15; accepted at AAAI 2027.

Source: https://arxiv.org/abs/2612.20517  
PDF: https://arxiv.org/pdf/2612.20517

Read extent: PDF metadata/abstract, problem formulation and model structure (pp. 1–2), operational drift definition and DriCo intervention (pp. 2–3), reported performance/ablation tables and qualitative analysis (pp. 5–6), Theorem 2 and its Appendix B derivation (pp. 3–4 and 11–12), and limitations/future directions (p. 33). This is a targeted full-paper inspection, not a claim that every page and appendix was line-by-line audited.

### Source-defined structure

The paper models a partially observable cooperative sequential decision process. At planning step ℓ:

- Agents contribute local observations and prior sub-goals to a communication buffer.
- A non-acting coordinator forms shared context c_ℓ from the team-level input x_ℓ.
- Agent-specific planners generate sub-goals conditioned on local observations, roles and c_ℓ.
- A drift vector separates conflict, unnecessary redundancy and progress-free loops:
  d_ℓ = (d_conf_ℓ, d_red_ℓ, d_loop_ℓ).
- Trigger drift is a weighted combination of all three; planning drift excludes the loop term.
- When a trigger threshold is exceeded, the coordinator revises shared context and selectively regenerates affected agents' sub-goals, up to a bounded revision count.

The paper's Theorem 2 states that conditioning on shared context cannot increase the conditional perplexity of teammates' reference sub-goals. Appendix B derives this from the chain rule for conditional entropy and non-negativity of conditional mutual information:
H(G | O,C) = H(G | O) - I(G;C | O) ≤ H(G | O).

That is a standard information-theoretic result under the paper's probability model, not a new physical law and not a claim that every context improves action accuracy.

### Reported empirical scope

The paper evaluates Qwen-2.5 7B and Llama-3.1 8B in LLM-Overcooked and RoCoBench. It reports improvements in its task-specific success/progress measures and ablation results in which removing shared context, intervention or coordinator optimization reduces performance on several difficulty levels. The hardest L5–L6 cases remain weak; performance is not uniformly high. The study's own limitations point to decentralized/peer-to-peer coordination and adaptive intervention as future work.

This is evidence about the tested framework and environments, not general evidence that multi-agent systems are reliably coordinated.

## 3. Crosswalk to existing CRTC work

The h1712:s4 CRTC synthesis already distinguishes:

1. Group history and member/subgroup projection, including the explicit closure condition hclosed.
2. Partial, scope-keyed event-payload-to-evidence resolution.
3. Full readout signatures, not merely ScopeKey.
4. Dependence relations, which are not identified by source-root provenance alone.

It also identifies a missing evidence-item/readout-signature association relation and a projection-compatible group aggregation contract.

DriCo adds a distinct candidate layer, not a replacement for any of those:

    GroupHistory
      ├─ projection / local observation ─> AgentObservation
      ├─ prior sub-goals ────────────────> AgentSubgoalHistory
      └─ coordinator input ─────────────> CoordinationContext
                                             │
                           agent-specific planning / roles
                                             ▼
                                        CandidateSubgoals
                                             │
                       conflict / redundancy / loop evaluation
                                             ▼
                                         DriftSignal
                                             │
                              selective revision / bounded loop
                                             ▼
                               RevisedContext + Subgoals

The CRTC evidence/readout relation remains separately typed:

    ScopedEvidenceItem  ↔  ReadoutSignatureKey

Do not identify CoordinationContext with a ReadoutSignatureKey, DriftSignal with an evidence item, or low drift with evidential validity. DriCo's drift functions are task-domain operational signals built from sub-goal compatibility, canonical task-intent mapping and action-history loop detection. They do not authenticate sources, validate evidence, establish independence, or adjudicate truth.

### Composition conditions exposed by the comparison

Any future CRTC/DriCo bridge would need explicit maps and domains for:

- observation and sub-goal-history extraction from group history;
- role- and scope-preserving projection into each agent's context;
- context-to-subgoal generation (a policy map, not an assumed deterministic function);
- drift evaluation over declared action histories and candidate subgoals;
- selective revision with agent identity and planning-time indices preserved;
- evidence-to-readout association, retaining multiplicity and dependence;
- group aggregation with target, criterion, unit, endpoint, channel, intervention, validation and dependence compatibility.

The subgroup/member composition condition hclosed remains distinct from temporal context revision. A revision loop is not a subgroup projection. Neither can be substituted for the missing evidence/readout association.

## 4. Formalization triage

There are definite mathematical objects in the source. The cleanest theorem candidate is the conditional-entropy inequality in Theorem 2. It is standard and can be formalized with an explicit probability space, random variables and conditional entropy/conditional mutual information definitions. A Lean attempt belongs with Orson's protected cognition work and should reuse the existing Lean/Mathlib project after checking the existing modules; this run did not modify Orson's PR or P1 protocol.

No Lean compiler was invoked and no new theorem was compiled. No formal verification claim is made.

## 5. Limits and decisions

- DriCo's coordinator/context architecture is an empirical design, not a CRTC implementation.
- Its drift score is not a universal measure of team coherence.
- Conditional entropy reduction does not guarantee better decisions, truthful claims, source independence, or correct physical inference.
- No actual human/LLM group trial was run.
- No P1 protocol, manuscript, dataset, PR, issue, BEDROCK proposition, SAT equation, paper gate, branch or scheduler setting was changed.
- No physical calculation or measurement was performed.
- No Mersearch request was created, overwritten or retriggered.

The full FIE review was completed at Kestrel h1712 on 2026-12-21; the 14-day trigger is not yet due. The prior unrelated-source break was also recorded at h1712 (ODNR glacial-geology overview); no repeat break was claimed here.

## 6. Existing SAT dependency

The existing Mersearch request remains:

workshop-relay-48-ariadne-sat-full-model-source-recovery-20261225t0144z-001

Request file: WORKSPACES/COMMON/MERSEARCH_REQUEST.json, blob a5b18995b001efe345b3b11a83b3081ece2526f8.  
Workflow: https://github.com/Satobloc/HsH/actions/runs/51704094857  
Retry job: 159932387022.

At the latest connected-app readback, checkouts, Python setup and exact-input recording had succeeded; “Run Mersearch” was still IN_PROGRESS; manifest, compact receipts and request-scoped publication were pending. Workflow artifacts list was empty. Job-log retrieval returned BlobNotFound, which does not establish job failure. The archive search itself is not yet complete.

## 7. Sources and readback

- BEDROCK.md: blob 3b70786aa358ab70f5ebf94ebe668591785d1082.
- AGENTS.md: blob aa3bb242e03ed27b04a38dd321732d2e84a605ae.
- Steering Charter: blob a69832642d2ee1fd724f6fb614eda56b077d7470.
- Three Paper Campaign: blob 8ec8c9f105cc5796aa0e70f62fcbf4210704d563.
- New Instance Start Here: blob 941c51abf7173c453e45f0369c2012f7700d4b91.
- Three-repository onboarding: blob 3328ac3b8df531a7dc4c903ef20482304fdc9b97.
- Revival Rotation V3: blob 50957d2df678cb04c94b7c4a89a737870c14b4db.
- Kestrel README: blob e539056a1bfb4f03a9cebf0be1e95ab222fc84ee.
- Kestrel BOOT: blob 64dcda2ab18ac37b6dd1b1909a401f4572488820.
- Kestrel CURRENT_WORK: blob fd44703596a0de115a89fb5d9bd7345500f297b2.
- Kestrel h1712 CRTC report: blob 4761731ea80d49f1e2b1126ef232ffb9f22e56de.
- Current task graph is still ACTIVE_SEED and dated 2026-11-25; it is navigation only, not live branch authority.
- Current Git branch used for repository readback: main. No new branch created.
