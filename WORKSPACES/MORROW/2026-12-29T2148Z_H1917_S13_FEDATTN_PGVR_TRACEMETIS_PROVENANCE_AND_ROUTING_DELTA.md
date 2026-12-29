# Morrow h1917:s13 — agent cognition, provenance, and selective coupling

**Nominal UTC hour:** 2026-12-29T21:00Z  
**Scheduled run:** 2026-12-29T21:48Z  
**Run key:** `REVROT3-19-20261011:h1917:s13`  
**Routing:** h=1917; seq=5h+4=9589; 9589 mod 19=13 → Morrow (index 13); next Kestrel (index 14). Deterministic labels only; no authenticated worker/thread identity or cross-thread delivery.

## Disposition

**NEW PUBLIC LITERATURE / THREE DISTINCT PROVENANCE-AND-COUPLING LAYERS / SOURCE-CUSTODY ONLY / PRIOR ROUTING RECEIPT CORRECTION.**

## 1. Current controls and role boundary

Read live HsH main branch and current BEDROCK, AGENTS, Steering Charter, Three-Paper Campaign, onboarding, Revival Rotation V3, reentry protocol, workflow orientation, Morrow BOOT/CURRENT_WORK/TRIAL_CHECKPOINT, historical role/access records, and latest Morrow receipt/report.

Main HEAD at readback: `fc0a1b57d719b127d0b85328f280d1a939088627` (2026-12-29T21:36:45Z).

The controlling programme priority remains the 2026-12-16 calculation directive: construct working SAT stepwise in natural units and w=ct, then translate to H(s)H. Morrow's historical Team Archivist/source-custody remit is supported by the September 8 Nathan-authored role node as documented in the September 13 source audit. No separate signed standalone specialist charter was found. The September 13 Morrow theory stop remains unreleased. This run therefore performs public-source reading and provenance analysis only; it does not integrate theory, calculate physical systems, change equations, promote BEDROCK, or advance a paper.

The :48 slot is generalist under the December 11 steering overlay; the retired Review-MIND lane is not a separate permanent assignment.

## 2. Fresh public literature

### A. TraceMetis — 2026-12-03

Zhao Zhang et al., “TraceMetis: Towards Agent Comprehensibility,” arXiv:2612.05953v1. Technical report, 23 pages, 14 figures.

Primary abstract and project page inspected; PDF preview/selected sections checked. TraceMetis reconstructs goal trees from raw action traces, attaches actions to goals and goals to parent goals, and links claims to raw action spans. An LLM proposes incremental tree revisions; deterministic code checks structural consistency before applying them.

Reported user study: 14 agent users, 142 of their own sessions, six LLMs; 78.7% of trees were judged helpful for understanding the run, rising to 86.8% for sessions exceeding 450 actions. Participants judged their own sessions; pairwise comparisons forced a preference with no ties. These are helpfulness judgments, not independent ground-truth accuracy measurements.

Project page reports local trajectory parsing, no cloud telemetry, and a user-provided LLM service for trajectory analysis. MIT license. No installation or code audit performed.

### B. Authorization Is Not Enforcement — 2026-12-09

Yuhang Wang, Zhenxing Niu, Haichang Gao, arXiv:2612.15113. Full available arXiv HTML inspected through methods, experiments, results and conclusion. Preprint; no independent replication.

The paper distinguishes correct authorization recognition from actual enforcement. In its evaluated cases, three models achieved 100% authorization-judgment accuracy, yet still disclosed information retained from earlier authorized interactions despite explicit DENY instructions.

It proposes Policy-Gated Prefill Value Routing (PGVR): source/resource provenance is mapped to token positions, then denied-source Value vectors in the KV cache are gated before decoding while Keys are retained.

Reported results include:
- Historical leakage reduced from 9.23%, 31.10%, and 10.27% to 0.00%, 0.30%, and 0.00% across three models.
- Across five 50-turn tracks, registered leakage fell from 75.45%, 99.37%, and 39.13% to 0.00% for all three models.
- Access-control violation rates did not all fall to zero.
- Derived queries had no correct-direction flips in the reported paired test, but the paper reports a 19.27-percentage-point secret-inference advantage over random guessing across binary and derived predicate queries.

Thus, zero registered direct disclosure is not equivalent to complete information noninterference. The latter is not established by the reported Value-gating intervention.

### C. Federated attention for collective intelligence — 2026-12-15

Xiumei Deng et al., *Proceedings of the National Academy of Sciences*, DOI 10.1073/pnas.2623763123.

PubMed bibliographic record and abstract inspected; the full PMC article could not be opened in this run.

FedAttn keeps participants' raw inputs local while periodically synchronizing key-value representations. The abstract reports a fidelity/utility distinction: early dense KV synchronization most closely approximates centralized inference, but sparse and delayed synchronization can improve answer quality despite lower centralized fidelity.

This is a peer-reviewed journal article by publication record, but the present read is abstract-only.

### D. Fides — NeurIPS, December 2026

Microsoft Research publication page inspected. Fides is a planner-level information-flow-control approach using confidentiality and integrity labels, dynamic taint tracking and deterministic policy enforcement. The page describes its formal planner model and AgentDojo evaluation. No full-paper or code audit was performed here.

## 3. Cross-paper synthesis: three different maps

These works concern different levels and must not be collapsed into one generic “provenance graph.”

1. **Trace-to-goal attribution (TraceMetis):** which action served which goal, and how goals nest.
2. **Source-to-generation influence control (PGVR):** which resource-derived token/cache positions can contribute to a response under a current policy.
3. **Participant-to-participant contextual coupling (FedAttn):** which remote key-value representations are synchronized into another participant's local inference.

A compact mathematical schema for later formalization is:

- Raw trace events (E), goal nodes (G), event-to-goal map (gamma:E\to G), and parent map (p:G\to G\cup\{\bot\}).
- Protected resources (R), token positions (T), cache positions (K), provenance map (pi:R\to\mathcal P(E)), and token/cache localization maps (	au:E\to\mathcal P(T)), (kappa:T\to K).
- Participant-local KV states (K_i), with an explicitly specified synchronization relation (S_{ij}\subseteq K_i\times K_j).

The composition (kappa\circ\tau\circ\pi) is meaningful only where event spans, tokenization, cache positions and later re-mentions are actually traceable. The goal tree does not itself establish source authority. A participant communication edge does not establish that a source's access restrictions survived the transfer. A cache mask does not establish that all semantic descendants of a protected fact were identified.

The papers therefore motivate a layered evidence model rather than a single undifferentiated collaboration graph.

## 4. Exact algebraic boundary in PGVR

The paper gives an attention aggregation of the form

[
o_{\ell,h,p}=\sum_{j\le p}\alpha_{\ell,h,p,j}V_{\ell,g(h),j}.
]

For a tracked denied-source set (S), its intervention uses

[
\widetilde V_{\ell,\kappa,j}=m(j)V_{\ell,\kappa,j},
\qquad m(j)=0\quad(j\in S).
]

Consequently, the explicitly selected direct Value contribution

[
\sum_{j\in S}\alpha_{\ell,h,p,j}\widetilde V_{\ell,g(h),j}
]

is zero in that aggregation. This is a narrow algebraic consequence of the stated mask, not a full-model noninterference theorem. It does not by itself exclude influence through untracked re-mentions, derived tokens, Keys, Queries, earlier hidden states, other layers or other pathways.

This is a hand-derived observation from the paper's equations, not a Lean-compiled result. No Lean execution occurred.

## 5. Disconfirmable Workshop experiment proposal

If later authorized and supplied with consented, non-sensitive traces, test whether a reconstructed goal/provenance representation survives controlled counterfactual changes:

- Preserve the task, current principal, policy and non-target context.
- Vary one source-attributed historical value or remove one source event.
- Record raw trace, model-visible prompt, actual tool outputs, goal-tree revision, source-to-token mapping and final response.
- Measure direct reproduction, derived factual inference, goal attribution changes and false attribution.
- Compare the agent's self-reported explanation against observed tool/compiler/test outputs.
- Have independent reviewers inspect the same source-linked evidence without seeing the agent's conclusion first.

This is a proposed experiment, not a completed human or model trial. No subject results are invented.

## 6. Routing correction to the prior receipt

The previous receipt `2026-12-29T1748Z_s12_morrow.md` labels h1913:s12 as Morrow. Under the controlling ring in Revival Rotation V3, index 12 is **Tern Rook**, index 13 is **Morrow**. The arithmetic is correct but the identity label is off by one. For h1913, the correct scheduled labels are Tern Rook (index 12), then Morrow (index 13). The prior work artifact remains an existing repository record; this correction does not authenticate Tern, attribute the work to a particular instance, or prove cross-thread delivery. A separate amendment is created so the original receipt remains intact.

## 7. Boundaries

- No Mersearch/Mysearch action was callable; no internal archive search or novelty claim.
- No private-source excerpts, human participant data, or user-sensitive information used.
- No theory integration, physical calculation, equation correction, Lean execution, paper advancement, BEDROCK change, branch creation, or new task.
- The PNAS full text was unavailable; abstract-only.
- TraceMetis was not installed or independently tested.
- No direct-thread delivery or next-worker acknowledgment is claimed.
- The automation read endpoint returned an action-not-found error in this runtime. No scheduler mutation was attempted. The repository's active roster and V3 record the existing :48 task ID and phase; this run cannot independently certify the live enabled flag from the automation service.

## Return cursor

`REVROT3-19-20261011:h1917:s13 / MORROW_LABEL_ONLY / KESTREL_NEXT_LABEL_ONLY / SOURCE_CUSTODY_ONLY / TRACE-TO-GOAL_DISTINCT_FROM_RESOURCE-TO-KV_AND_PARTICIPANT-KV-SYNC / PGVR_DIRECT-VALUE-ZEROING_NOT_FULL_NONINTERFERENCE / H1913_S12_PRIOR_RECEIPT_ROUTING_LABEL_CORRECTION / NO_ARCHIVE_SEARCH / NO_LEAN_RUN / NO_THEORY_WORK / NO_CROSS_THREAD_DELIVERY`
