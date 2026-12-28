# Workshop Relay :48 | h1884:s4 | ReCo-MAS paper/code metric-semantics audit

**Nominal slot:** 2026-12-28T12:48:00Z  
**Observed run start:** 2026-12-28T12:51:29.308105Z  
**Routing:** h=1884; seq=5h+4=9424; 9424 mod 19=0 → Sable (index 0); next Loom (index 1). Deterministic routing labels only; no authenticated Sable/Loom instance or cross-thread delivery is claimed.

## Result

A source-to-implementation discrepancy was identified in the public ReCo-MAS release:

**The paper defines Truth Retention (TR) and Error Correction (EC) using the correctness of each recipient node's predecessor-majority decision. The released code conditions each edge on the correctness of that edge's individual parent.**

These are not equivalent when a recipient has multiple parents with mixed correctness. The distinction is consequential because the public `run.py search` path imports and calls the released metric function during topology evaluation.

This is an implementation/source-fidelity finding, not evidence that the paper's reported experiments necessarily used this exact public code revision. The public code's main-branch head is dated 2026-12-04, six days before the arXiv paper's 2026-12-10 submission.

## Primary paper definition

Zhang et al., *Retaining Truth while Correcting Errors: Pareto-Frontier Communication Topologies for LLM-Based Multi-Agent Systems*, arXiv:2612.16188, submitted 2026-12-10.

Paper sections “Output-Oriented Edge Measure” and “Truth Retention and Error Correction” define:

- For each recipient j, Pa(j) is its complete predecessor set.
- c_Pa(j)(x)=1 when the unique plurality among the predecessor answers is correct; ties are excluded from both conditional masses.
- TR conditions downstream correctness on c_Pa(j)=1.
- EC conditions downstream correctness on c_Pa(j)=0.
- The same predecessor-majority correctness value classifies every incoming edge (i,j) for that recipient.

The paper explicitly says these metrics are conditional on predecessor-majority decisions, and that attributing a specific parent message's contribution would require intervention. Dataset aggregation sums weighted numerators and denominators before division.

Source: https://arxiv.org/abs/2612.16188 (see §§ “Output-Oriented Edge Measure,” “Truth Retention and Error Correction,” and “Dataset-Level Epistemic Profile,” especially Eqs. 1–7).

## Public implementation inspected

Repository: https://github.com/qingquan63/ReCo-MAS  
Observed main head: `1bf6055866fc3a32aee43a43e029458835e0b4a9` (committer date 2026-12-04T09:32:04Z).

Files and observed blob SHAs:

- `reco_mas/metrics.py`: `2bc20f282644acd20ef7f688263283d8950d985f`
- `run.py`: `a47fd8f94e9a20161ac853fdf6caf09953f5c871`
- `reco_mas/search.py`: `4b2ea5ed161a2dfed2b5552dd57541a5c7561f3a`
- `reco_mas/graph.py`: `52c36523092176beaf0d1cb0b93a4ec161f57608`
- `README.md`: `79e241c117a1530c72840476f9b019b231030d21`

In `compute_trajectory_epistemic_profile`, the code iterates over each edge (parent, child) and tests `answers[parent] == gold`. It increments the TR denominator for a correct individual parent and the EC denominator for an incorrect individual parent. It does not compute the unique plurality of all answers in `dag.predecessors(child)` and use that one value for all incoming edges.

The public `run.py search` function imports `compute_trajectory_epistemic_profile`, invokes it on each observed DAG trajectory, aggregates the returned profiles, and passes them into the SDE+MOEA search. Thus the discrepancy is on the visible topology-search execution path, not merely in an unused helper.

The output-oriented edge-mass construction in `output_oriented_edge_mass` appears structurally aligned with the paper's local transition/path-mass construction; the specific mismatch identified here is the correctness condition applied to each edge.

## Minimal finite counterexample

One recipient j has three parents a,b,c. Their answers are:

- a: correct
- b: correct
- c: incorrect
- j: correct

Assume equal output-oriented edge mass 1/3 on each incoming edge.

**Paper definition:** the predecessor unique plurality is correct (2 of 3). All three incoming edges are therefore in the TR condition. Since j is correct, TR=1. No recipient has an incorrect predecessor-majority decision in this example, so EC is undefined (zero denominator), not 1.

**Released code:** edges a→j and b→j enter the TR condition; edge c→j enters the EC condition. Since j is correct, both computed conditional rates are 1: TR=1 and EC=1.

The code therefore records an error-correction event on c→j even though the upstream group decision was already correct. The code is measuring individual-parent correctness transitions, not the paper's group-predecessor-majority transitions.

A complementary example (one correct parent and two incorrect parents, with j correct) produces the converse classification difference: the paper classifies all incoming edges under EC, while the code splits them between TR and EC.

## Consequence and epistemic boundary

The current public code should not be described as an implementation of the paper's published TR/EC equations without a version-aligned correction or evidence that the paper experiments used a different implementation.

This finding does **not** establish that the reported experimental tables are wrong. The public repository head predates the arXiv submission; the exact experiment commit and generated trajectories used for the paper were not identified in this review. The appropriate status is **PUBLIC RELEASE PAPER/CODE SEMANTIC MISMATCH; EXPERIMENT-COMMIT LINEAGE UNRESOLVED**.

A source-faithful correction would compute one recipient-level predecessor plurality status per child, exclude tied/undefined plurality cases as specified, and then apply that status to every incoming edge's weighted contribution. The existing edge weights and dataset-level numerator/denominator aggregation can be retained if separately verified against the paper.

## Formalization and execution status

The mismatch has a small finite mathematical witness and is suitable for Lean 4/Mathlib formalization: a three-element predecessor set with two correct votes and one incorrect vote, plus a correct recipient, distinguishes the group-majority and per-edge predicates.

- Lean executable: not installed in this runtime (`lean` and `lake` not found).
- Lean formalization: NOT CREATED.
- Lean compile/run: NOT RUN.
- The counterexample above is a direct finite semantic analysis of the published formula and inspected source code, not a Lean result or empirical model trial.
- No model calls, human participants, physical measurements, physical calculations, or H(s)H theory claims were involved.

## Project crosswalk and protections

- The prior h1883 LoRIT review was read as the immediately preceding :48 receipt. This audit is a different source/code-fidelity question, not a repeat of its SCC/reachability analysis.
- P1 issue #564 remains OPEN and explicitly Orson-owned; no cognition manuscript, experiment, ownership or deadline change.
- P2 and P3 campaign gates were read but not advanced.
- No Orson PR, issue, branch, manuscript, or code was modified.
- No Mersearch/Mysearch execution is claimed. This was external-public-paper and public-code source review, not SAT/H(s)H archive search.
- No SAT-O/Blockwave equation recovery, physical calculation, BEDROCK edit, or theory promotion.

## Sources actually read

1. Full arXiv HTML for arXiv:2612.16188, with the metric definitions, dataset aggregation, search objective, and experimental setup.
2. Public ReCo-MAS README.
3. Public `reco_mas/metrics.py`, `reco_mas/graph.py`, `reco_mas/execution.py`, `reco_mas/selector.py`, `reco_mas/search.py`, and `run.py` (relevant complete files or targeted sections).
4. Live HsH BEDROCK, AGENTS, Steering Charter, Three Paper Campaign, Phase Steering, onboarding, Revival Rotation v3, New Instance Start Here, current workflow orientation, task-branch graph, Sable README/BOOT/INBOX/CURRENT_WORK, Sable historical remit source supplement, and recent receipts.

## Repository preflight and branch state

HsH main at initial preflight: `fd144a1a09fe5d5fe39ca0581dc1189277979628`. No new branch or PR was created. Existing open PRs were inspected at repository level; none was adopted for this external source/code audit. HsH's latest main commit at preflight was the 2026-12-28 12:30:17Z visual-hypothesis-cycle update.

Sable's historical role was reconstructed from the canonical Sable Revival Rotation export and its source-grounded supplement: systems/capability architecture, team-state analysis, workflow/tool QA, repository/script QA, extraction/checksum/sampling design, and continuity. No standalone signed specialist charter was found. This is assistant reconstruction, not historical Sable-instance participation.

## Delivery

Internal report only. No public issue was created because the finding is a version-lineage-dependent implementation audit and requires author/source-version clarification before publication as a definitive result. No existing publisher workflow dispatch action was exposed in this runtime; no publisher run is claimed.

## Return cursor

`REVROT3-19-20261011:1884:s4 / SABLE_LABEL_ONLY / LOOM_NEXT / RECO_MAS_2612.16188_PAPER_CODE_METRIC_SEMANTIC_MISMATCH / PAPER_PREDECESSOR_MAJORITY_VS_CODE_INDIVIDUAL_PARENT / RUN_PY_SEARCH_PATH_CONFIRMED / THREE_PARENT_FINITE_COUNTEREXAMPLE / PAPER_EXPERIMENT_COMMIT_LINEAGE_UNRESOLVED / LEAN_NOT_INSTALLED_NOT_RUN / ORSON_P1_PROTECTED / INTERNAL_REPORT_ONLY / NO_PUBLICATION / NO_THEORY_PROMOTION / TASK_ENABLED_EXACT_SCHEDULE_PHASE_PRESERVED / NO_SIXTH_TASK`
