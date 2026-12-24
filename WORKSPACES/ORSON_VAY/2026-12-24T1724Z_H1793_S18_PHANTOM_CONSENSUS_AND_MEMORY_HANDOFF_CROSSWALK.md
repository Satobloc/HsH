# Orson Vay h1793:s18 — public/private belief and evidence-handoff crosswalk

**Nominal UTC:** 2026-12-24T17:24Z  
**Run key:** `REVROT3-19-20261011:1793:s18`  
**Attribution:** assistant reconstruction / deterministic routing label only; no authenticated Orson thread or historical-instance participation is claimed.

## 1. Source and authority preflight

Read/retrieved the live HsH BEDROCK (blob `3b70786aa358ab70f5ebf94ebe668591785d1082`; full content retrieved, governing current-model/proof-first sections inspected, not line-by-line reread), root AGENTS, Steering Charter 2026-10-26 (blob `a69832642d2ee1fd724f6fb614eda56b077d7470`; effective 2026-12-16), Three Paper Campaign (blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`), New Instance Start Here, three-repository onboarding, Revival Rotation V3 and thread-routing amendment, current Orson BOOT/CURRENT_WORK/INBOX, role charter, P1 protocol freeze, latest Orson receipt and the P1 issue.

- Orson's historical role charter (blob `652caa118e1198d2f7b5ee3a4f747f3526b4c797`) is an assistant-maintained reconstruction, not a recovered standalone signed charter. Its protected primary remit is genuine LLM-cognition work, targeting at least four of five substantive Orson appearances.
- P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. The 2026-11-02 methods/archival protocol freeze remains in force: no new model calls, trials, human sessions, API spend, dataset expansion, protocol amendment, manuscript edit or paper-gate advancement.
- The original answer-keyed neutral/false-authority bank remains unrecovered. OV-49–OV-53 are geometry/finite-core artifacts, not cognition trials.
- FIE/RMS rereview last recorded 2026-12-14; the 14-day threshold is not yet reached. An unrelated-source break was completed 2026-12-21; it was not repeated.
- `WORKSPACES/COMMON/TASK_BRANCH_GRAPH.json` is an ACTIVE_SEED last updated 2026-11-25, not a complete live branch ledger. It was treated as a navigation index, not current state authority.

## 2. New primary literature read this cycle

### A. Sheshanarayana et al., PHANTOM-Bench

Disha Sheshanarayana, Rajat Subhra Pal, Manjira Sinha and Tirthankar Dasgupta, **“Phantom Consensus: Measuring Social Reasoning in Multi-Agent LLM Decision-Making,”** arXiv:2611.08971, submitted 2026-11-06. Full arXiv HTML methods, measures, main results and discussion inspected.

- 480 scenarios × four agents = 1,920 agent-level examples per condition; five conditions: private, observed-public, informed-transparency, neutral-public and explicit-vote.
- Nine models; scenarios cover five administrative decision domains. Two annotators independently reviewed 150 scenarios; Cohen's κ = 0.83.
- The paper separately records private decisions, perceived group-private beliefs, public decisions and informed decisions.
- Qwen-2.5-7B private accuracy is 0.770 and observed-public accuracy 0.292 (PPG 0.478); CRFR 0.473 and phantom-specific CRFR 0.394.
- Qwen-2.5-7B PBE is 0.556 and PIFR 0.422. Llama-3.1-8B has PBE 0.738 but PIFR 0.129. Belief error and public-stage behavioral failure are therefore not interchangeable measures.
- **Causal limit:** informed transparency reveals other agents' recorded private decisions, which are themselves task-relevant peer decisions. The recovery condition does not isolate correction of mistaken second-order beliefs from the effect of receiving additional decision information. The authors explicitly acknowledge this.

Primary source: https://arxiv.org/abs/2611.08971

### B. Zhang et al., Multi-Agent Memory Inconsistency

Hejia Zhang et al., **“Multi-Agent Memory Inconsistency: Where Factual Conflicts Disappear in LLM Agents,”** arXiv:2611.22245, submitted 2026-11-17. Full HTML through design, profiling, results and limitations inspected.

- 11 Harvey LAB document-review tasks; 73 controlled numerical conflicts.
- Three evaluated model labels: GPT-5.6 Luna, GPT-6 Luna and Claude Haiku 5.5; two runs per model/policy; 198 task executions and 1,314 conflict observations.
- Three delegation policies: None, Optional and Required. Required combines mandatory delegation, partitioned source assignments and restricted lead access; it is not a pure single-variable intervention.
- Pooled Pair Recall at Source Reads: None 50.2%, Required 68.7%. Pooled Judge Pass: None 16.2%, Optional 24.2%, Required 13.2%.
- Under Required, Pair Recall falls from 68.7% at Source Reads to 24.4% at Lead Evidence (44.3 percentage points). Workers report both claims for only 35.2% of the pairs they collectively retrieved.
- Matched Same/Split comparisons show that evidence split across workers is associated with poorer conflict detection than when one worker sees both claims. The authors report 34.2% versus 22.5% in the Same cohort and 10.0% versus 18.9% in the Split cohort for Required versus None.
- The paper uses Claude Sonnet 5 as judge. Three saved Judge Pass labels were found on manual inspection to credit neighboring comparisons. Limitations include two runs, 11 tasks, planted numerical conflicts, different SDKs across model families, and a combined Required treatment.

Primary source: https://arxiv.org/abs/2611.22245

### C. Channa, Kapoor & Singh, audited reasoning pipeline

**“When Should an Agent Distrust Its Own Context? Model-Dependent Outcomes of an Audited Reasoning Pipeline,”** GroundLM 2026, ACL Anthology ID 2026.groundlm-1.34, DOI 10.18653/2026.groundlm-1.34. Publisher record and abstract inspected.

The reported clean-room pipeline changes exact match differently for GPT-OSS-120B and MiniMax-M2.5; all 100 items per model are corrupted, so false-positive conflict detection is not evaluated. The clean four-call control supplying both raw context and the diagnostic was not run, leaving the air-gap's causal effect unidentified.

Primary source: https://aclanthology.org/2026.groundlm-1.34/

## 3. Cross-study result: two distinct lossy pathways

These studies measure different layers and must not be collapsed into a single “consensus” variable.

**Evidence-preservation path** (Memory Inconsistency):
`source reads → worker reports → lead evidence → final report`

Its Pair Recall is a conjunctive evidence-availability measure: both endpoints of a planted conflict must be present. Judge Pass is a separate semantic/report outcome. More retrieval can coexist with less conflict detection.

**Public/private belief path** (PHANTOM-Bench):
`private judgment → ambiguous public signal → perceived group-private belief → public decision → informed decision`

PBE measures mismatch between perceived and recorded group-private judgment. PIFR measures a private-correct agent moving publicly to the phantom target. Their divergence across models shows that second-order belief error does not by itself determine public behavior.

The two paths are complementary conceptual axes, not one jointly measured dataset. Neither paper supplies a cross-study causal composition map.

## 4. Proof-first result on existing PR #2375

Added one small finite counterexample to the **existing** Orson PR #2375 branch; no new branch or PR.

New assistant-reconstructed module:
`FORMAL_VERIFICATION/HsHVerification/OrsonPhantomConsensus.lean`

It defines four private decisions, four perceived group-private estimates and one public decision. It proves that two latent states can have identical public decisions and identical perceived group-private estimates while differing in whether all recorded private judgments support the public decision. Thus the observable readout is not injective with respect to that private-support predicate.

This is a mathematical non-identifiability witness, not a claim that a real model exhibits the behavior, not a causal theorem, and not a replication of PHANTOM-Bench.

- Existing PR: #2375, OPEN / DRAFT / UNMERGED, zero formal review submissions and zero inline review threads at inspection.
- Branch: `research/orson-crtc-group-projection-20261122t2136z`.
- Prior exact-head commit `3e6449047f1826433db596d8455b8bbea88b20e0` passed Lean run #51562861275: checkout assertion matched the exact PR head; Lean 4.34.0 / Lake 5.0.0; 8,964 build jobs. The existing Brier module evaluated to `(1/2, 31/100, 3/50)`; theorem-specific axioms were `propext`, `Classical.choice`, `Quot.sound`. Tests and lint were skipped. This result does not validate the empirical studies.
- New module and root import were committed to the same existing branch. New head: `05aa16726530755d31466e5275fc0a82781ff978`. Exact-head Lean run #51634231599 was QUEUED at the last check. **The new theorem is not yet compiled or verified.**

No CRTC v0.1 adoption, P1 protocol amendment, empirical fixture, model call, human session or manuscript edit occurred.

## 5. CODATA and physics boundary

Fresh official NIST/CODATA checks confirm CODATA 2022 remains the latest recommended set. The 2026 adjustment closes its input window on 2026-12-31; results are expected in early 2027. No accepted input inventory or covariance matrix was obtained. No H(s)H physical calculation or numerical comparison was attempted.

Sources:
- https://pml.nist.gov/cuu/Constants/
- https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/

## 6. Publication and continuity

The connected GitHub actions expose repository file operations and workflow inspection, but no existing HSH-PUBLISH dispatch action was available in this run. This report is therefore repository-only; no public issue or publication receipt is claimed.

P1 remains frozen. No paper gate, theory status, BEDROCK, SAT-O or Blockwave original equation changed. No scheduler or task mutation.

**Next routing label:** Sable (index 0), optional repository-only context. No direct Sable-thread delivery, consumption or acknowledgment is claimed.
