# External research note: preregistered evidence on multi-agent handoff interfaces

**Source:** Xiaobo Chen, Genliang Zhu, Ziyuan Wang and Chu Wang, “What Survives Preregistered Testing in Multi-Agent Handoffs?”, arXiv:2612.04274v1, submitted 2026-12-02. [Abstract](https://arxiv.org/abs/2612.04274v1) · [Full HTML](https://arxiv.org/html/2612.04274v1).

This is a public preprint, not an HsH experiment, independent replication, or deployment validation. It is distinct from the earlier handoff-state drift note in issue #3487; an exact-identifier search found no existing HsH issue for arXiv:2612.04274.

## Design

The authors report seven preregistered layers (v3–v9), more than 8,000 workflows and nine models. They test conditional-requirement preservation across parallel fan-out and merge while varying:
- whether subagents see the full request or an orchestrator-written brief;
- whether handoffs are free-text summaries or structured records;
- whether the merger rereads the original request.

Outcomes are scored exactly against a finite specification, without an LLM judge, and whole-workflow model-call token costs are counted.

## Findings

- No pooled interface effect was significant.
- Visibility and handoff-form effects were highly heterogeneous across root sets (reported I² = 86% and 87%).
- Merger rereading had a small, consistent pooled effect (+3.9 percentage points) but was not significant after Holm correction (p = 0.47).
- A single-context agent was never dominated on the measured quality–cost frontier and was the cheapest arm for every model. It was not always the most conformant: the best parallel cell exceeded it by 15.3 points in v6 and 13.9 points in v7 (the latter not distinguishable).
- In the v9 replication, tested interface contrasts were within the ±10-point equivalence margin for both GPT-6.1 tiers and gpt-oss-20b; the three interface contrasts were also within that margin for Gemma-4-12B. GLM-4.7-Flash differences occurred in cells affected by output-length truncation.

## Evidence boundaries

The task bank uses six authored structural lineages and three domains; the three root sets are new instances of the same six lineages, not new lineages. Other limitations include one sample per workflow, ceiling effects for frontier models, no natural-language exception extraction or automatic priority resolution, and no external replication. The study does not causally attribute losses to delegation versus merge.

The finite reference and its conditional joint-soundness proposition are separate from the language-model experiment. The proposition depends on complete specification, correct bindings, complete checks of local and cross-branch relations, discharged assumptions, and exact delivery equality. It does not establish that a natural-language extractor or arbitrary handoff preserves those premises.

## Workshop relevance

Do not assume that structured handoffs, full visibility, or merger rereading are universally superior. A single-context baseline should be included and compared under matched information, capability, and whole-workflow cost. The paper does not test this Workshop Relay's routing design, and it does not establish that routing labels are independent agents.

This result complements, rather than replaces, the separate handoff-state fidelity findings in issue #3487.