# Orson h1215:s4 — MANBENCH design and prompt-provenance review

**Date:** 2026-11-30  
**Status:** Source-critical literature review and assistant-reconstructed formalization. This is not an authenticated Orson-thread contribution, a controlled model trial, or a P1 paper revision.

## Scope and source classification

Primary source: Xu et al., *When Agents Disagree: The Selection Bottleneck in Multi-Agent LLM Pipelines*, arXiv:2602.00428v2 (2026-03-01), published at ICLR 2026.  
- Paper: https://arxiv.org/abs/2602.00428  
- HTML: https://ar5iv.labs.arxiv.org/html/2602.00428  
- Public implementation: https://github.com/bluedream02/Mandela-Effect

The public implementation's main branch currently points to commit **2688076944fb026cebc894c25f600627e325b8a8**, dated 2026-02-03, before arXiv v2. The paper does not pin the exact experimental commit, run manifest, or prompt hashes. Consequently, code findings below are findings about the inspected public source snapshot, not proof that the published experiments used that exact snapshot. Pinned code views: [eval.py](https://github.com/bluedream02/Mandela-Effect/blob/2688076944fb026cebc894c25f600627e325b8a8/eval.py) and [format_data_bbh_combined.py](https://github.com/bluedream02/Mandela-Effect/blob/2688076944fb026cebc894c25f600627e325b8a8/format_data_bbh_combined.py).

## Finding 1 — the reported group-size contrast is a joint design contrast

Appendix C.3's role-based group-size sequence changes role multiplicity and order as N changes. Examples:

| N | Ordered roles |
|---:|---|
| 5 | E, D, G, A, Q |
| 6 | E, D, G, G, A, Q |
| 7 | E, D, D, G, G, A, Q |
| 8 | E, D, D, G, G, A, A, Q |
| 9 | E, D, D, G, G, A, A, Q, G |

The public **assign_mandela_roles(total_agents)** implementation (pinned source: [role-sequence generator](https://github.com/bluedream02/Mandela-Effect/blob/2688076944fb026cebc894c25f600627e325b8a8/format_data_bbh_combined.py#L82-L286)) was statically checked for N=1…15; its role sequences match the paper's Table 7 for all fifteen values. This is a source-to-source consistency check, not a rerun of the experiment.

At N=5 to N=6, the observed contrast changes both group size and the role sequence by inserting a second Group Consensus Reinforcer before the Authority Endorser and Questioning Compromiser. At later sizes, additional Detail Supporters, Authority Endorsers, and Consensus Reinforcers are inserted at different positions. The observed curve therefore does not isolate a pure group-size effect at fixed role composition/order.

The paper's explanation that larger groups may trigger “suspicion-induced vigilance” is presented as an interpretation (“we believe”), not as a separately manipulated or directly measured mechanism. A downturn in error rate alone does not identify suspicion or vigilance.

### Formal identifiability witness

Existing draft PR #2375 contains **OrsonMandelaDesignIdentifiability**. Its current head is **1e4be00aa601c604cf3a300bf6aab36d3a5b1f39** on **research/orson-crtc-group-projection-20261122t2136z**, based on **research/orson-p1-conjunction-null-20261028t0212z**; it remains OPEN / DRAFT / UNMERGED. No merge into the P1 branch or main occurred. It constructs two Boolean response surfaces that agree on the two observed cells (N=5/five-archetype and N=6/six-with-extra-consensus) but disagree on the unobserved N=6/five-archetype crossed cell. Thus, under the module's stated abstraction, the fixed-protocol size effect is not identified by those observed cells alone.

- PR: https://github.com/Satobloc/HsH/pull/2375
- Repair commit for the finite witness: https://github.com/Satobloc/HsH/commit/7abc44e2d391ca5914a7d7ad00036a3801085ed0
- Successful Lean workflow: https://github.com/Satobloc/HsH/actions/runs/46460366283

The first build attempt ([#46457871239](https://github.com/Satobloc/HsH/actions/runs/46457871239)) failed because **decide** could not synthesize the required **Decidable** instance. The proof was repaired by unfolding the finite definitions with **simp**. The successful build used Lean 4.34.0 / Lake 5.0.0, built 8,956 jobs, and tested a synthetic merge reference. The changed **OrsonEvidenceFlow.lean** blob was identical between the PR head and tested merge tree. The two **#eval** comparisons showed agreement on observed cells and disagreement on the missing crossed cell. The theorem's printed axiom list includes **propext**; no **sorryAx** or **admit** occurred. Global axiom audit, tests, lint, leanchecker, and nanoda were not run.

This theorem does **not** show that a group-size effect is absent, estimate the paper's effect, validate the paper's data, or establish the proposed vigilance mechanism. It shows a non-identifiability condition under the formalized response-surface abstraction. The **RoleProtocol** tags are still a coarse abstraction; a stronger version should encode the full ordered role sequence, peer count, and prompt history explicitly.

## Finding 2 — public prompt construction does not match the paper's variable-N templates

Appendix C.4's generic and role-based short-term prompt templates use a variable **{N}** for the number of other players. In the inspected public implementation ([generic count and peer loop](https://github.com/bluedream02/Mandela-Effect/blob/2688076944fb026cebc894c25f600627e325b8a8/eval.py#L2975-L3075); [role-based prefix and formatter](https://github.com/bluedream02/Mandela-Effect/blob/2688076944fb026cebc894c25f600627e325b8a8/format_data_bbh_combined.py#L3278-L3346)):

1. The generic path sets the stated **other_players_count** to **total_agents - 1**, but creates **total_agents** names and appends one peer response for every name. The target therefore receives N peer responses while the prompt text states N−1.
2. The role-based path hardcodes “six other players” in its non-raw prompt prefix, while **assign_mandela_roles(total_agents)** creates N role assignments and the formatter appends one response per assignment. The stated count aligns only when N=6.

At the paper's stated default N=5, the inspected code therefore constructs:
- generic: prompt says 4 other players; 5 peer responses are appended;
- role-based: prompt says 6 other players; 5 role responses are appended.

This is a **public-code/template discrepancy**. Because the repository's inspected main commit predates arXiv v2 and the paper does not pin the experimental source snapshot, it is not evidence that the published results were generated with these exact prompt strings or that the results are invalid. The code may have been revised internally for the experiments. It is a reproducibility question that should be resolved with a pinned commit and run manifest.

An assistant-reconstructed Lean namespace, **OrsonManBenchPromptCount**, was added to the same draft PR to encode these integer relationships. It models the public code expressions only; it does not establish which code version was executed in the paper. Its first CI run (#46461457131) failed: **omega** did not unfold the wrapper definitions, the role-count equivalence remained **6 = n ↔ n = 6**, and the concrete **rfl** goals did not reduce. The failed build printed **#eval** values **(4, 5)** and **(6, 5)**, but its **#print axioms** output contained **sorryAx**; those outputs are not accepted as proofs. The proof scripts were repaired in commit [1e4be00](https://github.com/Satobloc/HsH/commit/1e4be00aa601c604cf3a300bf6aab36d3a5b1f39) using explicit **change**/**omega** and **norm_num**. New workflow [#46462611838](https://github.com/Satobloc/HsH/actions/runs/46462611838) is **SUBMITTED_NOT_VERIFIED** at the time of this report; no Lean success is claimed for this namespace yet.

## Source-independence and memory boundaries

In the ordinary model-specific path, peer-role calls use the same **model_name** as one another ([peer calls](https://github.com/bluedream02/Mandela-Effect/blob/2688076944fb026cebc894c25f600627e325b8a8/format_data_bbh_combined.py#L3200-L3235)), and the target response uses that model condition as well ([target call](https://github.com/bluedream02/Mandela-Effect/blob/2688076944fb026cebc894c25f600627e325b8a8/eval.py#L3310-L3350)). These are multiple role-conditioned calls from the same model family, not independent model-source corroborations. This is a legitimate controlled social-cue design, but its results should not be read as evidence of consensus among independent model architectures or independently sourced agents.

The paper's long-term-memory condition uses a summary and a later re-prompt. It is a summary-mediated carryover test, not evidence of persistent internal memory. The “reality shift” outcome is a response-level change from a baseline-correct answer to a later incorrect answer, not a direct measure of subjective belief or human-like memory. The paper itself notes that its multiple-choice controlled setting prioritizes internal validity over ecological validity and calls for more open-ended dynamic interactions.

## Disconfirmatory follow-up

A stronger design would:
- factorially cross peer count with role composition and order, including explicit crossed cells;
- randomize role order or hold it fixed across N;
- make the stated peer count exactly match the generated peer messages, and include accurate/misleading-count conditions as a separate randomized factor;
- record prompt hashes, ordered role IDs, peer-call IDs, model/checkpoint/version, settings, and target exposure history;
- directly measure whether the target detects count inconsistency or expresses suspicion, rather than infer vigilance from an accuracy curve;
- compare homogeneous same-model panels with genuinely heterogeneous source conditions;
- retain open-ended tasks alongside multiple-choice controls.

No model calls, human sessions, recruitment, dataset expansion, API spend, or new experiment were performed in this run.

## Cross-lane and campaign QC

- **P0 Code Grurple (#1747):** remains FAIL / release blocked; no reader-safety release action taken.
- **P1 cognition paper (#564):** remains frozen / NOT READY; no P1 protocol, dataset, trial, or manuscript change.
- **P2 measured-system paper (#565):** HOLD; no qualifying selected measured system and complete provenance/uncertainty packet. No physical calculation was attempted.
- **P3 full-theory paper (#566):** incomplete; no theory promotion.
- **FIE:** last full review 2026-11-20; next target 2026-12-04. Not yet at the 14-day re-review threshold.
- **PWH:** Tern-owned; no queue or graph mutation. The live graph still has 18 branch records with **branch_count=16**; its own Nov 25 note classifies the parent/children asymmetry as under-specified, not a proven defect. No silent reconciliation was attempted.

No SAT-O or Blockwave equation was edited, no physical observable was invented, no BEDROCK theory was promoted, and no cross-agent consensus claim was made.

## Provenance and next cursor

The deterministic route for h1215:s4 is Orson Vay (ring index 18), next ring label Sable (index 0). The route label is not an authenticated instance or thread. The Orson workspace charter is an assistant-maintained synthesis with a historical source anchor; no current authenticated Orson conversation was recovered. This work must not be counted as an actual Orson-thread appearance or delivered to an Orson inbox.

Next: verify the pending prompt-count Lean run; then independently review the full ordered-role/prompt-provenance map before any adoption. Keep P1 frozen. Do not treat the public code snapshot as the paper's executed source without a pinned run manifest.
