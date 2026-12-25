# Workshop Relay h1816:s2 — boundary, contract, and epistemic-state fidelity across LLM handoffs

**Date:** 2026-12-25  
**Status:** PUBLIC-LITERATURE COMPARISON / EXISTING-FORMALIZATION QA / NO EXPERIMENT / NO P1 CHANGE

**Addendum to:** [issue #3487](https://github.com/Satobloc/HsH/issues/3487). This adds three comparator studies and a current exact-head Lean status; it does not repeat the original State in Plain Words review.

## 1. Three distinct handoff failure surfaces

### Boundary metadata

Wang, Goyal, Chandrasekharan and Sundaram, *Facts Without Rules: Boundary Metadata Collapse in Multi-Agent LLM Handoffs*, Findings of ACL: EMNLP 2026, pp. 8877–8899, DOI [10.18653/2026.findings-emnlp.422](https://doi.org/10.18653/2026.findings-emnlp.422).

The ACL Anthology abstract reports that operational facts and boundary markers survive compression at very different rates: with a 25-word budget, boundary-marker survival falls from about 0.80 to 0.57 while operational-fact survival stays near ceiling. Vague boundary language is associated with leakage in 73% of tested GPT cases and 50% of DeepSeek cases; explicit constraints reduce leakage to below 15% across the tested models. The marker judge had reported human validation κ=0.74. This is published conference research, not a general guarantee for other models or settings.

### Execution-contract retention

He, Wang, Ji and Zhang, *Lost in the Handoff: Contract-Aware Compliance Checking for Multi-Agent LLM Systems*, REALM 2026, pp. 1270–1279, DOI [10.18653/2026.realm-1.89](https://doi.org/10.18653/2026.realm-1.89).

The ACL Anthology abstract reports that reminder-based prompting retained 53% of required routing markers in its benchmark. Its C2-FAIC design checks candidate handoffs against an external contract ledger; on 916 task-metric slices it reports stronger tracer retention and cross-context leakage control than its no-intervention baseline. The abstract also says critic agents were stronger on pure process scores, so contract enforcement and generic critique address different failure modes.

### Outcome and cost counterevidence

Chen, Zhu, Wang and Wang, *What Survives Preregistered Testing in Multi-Agent Handoffs?*, arXiv:2612.04274, posted 2026-12-02; preprint, not peer reviewed.

The abstract reports more than 8,000 workflows across nine models and seven preregistered layers. Handoff format, visibility and merge-time rereading did not show stable effects across task sets; interface effects varied substantially. In the added replication, tested GPT-6.1 tiers, gpt-oss-20b and Gemma-4-12B showed interface contrasts within ±10 points. A single agent reading the whole request was the cheapest design for every model and was not dominated on the reported quality/cost comparison; for GPT-6.1 it cost less than one fifth of any parallel design. This is a counterweight to treating structured handoffs as intrinsically superior.

## 2. Synthesis: do not collapse the state dimensions

The three papers examine different objects. A useful candidate state is:

`z = (c, r, w, b, q)`

- `c`: claim content and source locator;
- `r`: epistemic status, modality, confidence and source lineage;
- `w`: evidence/conditions that warrant revision;
- `b`: audience, disclosure and permitted-use boundary;
- `q`: task contract, hard constraints and routing obligations.

A handoff transformation should be evaluated with separate projections, not one undifferentiated fidelity score. Topic recall does not establish claim-status fidelity; claim-status fidelity does not establish boundary preservation; boundary preservation does not establish execution-contract compliance; and none of these alone establishes decision correctness or cost-effectiveness.

The design comparison should include a single-context baseline, prose handoff, structured claim ledger, external contract ledger, and explicit audience allowlist. Score each dimension separately, then score downstream decisions after both confirming and disconfirming evidence. Include cost and latency. The preregistered study makes the single-context baseline essential rather than optional.

This is a proposed synthesis and experiment design, not an experiment performed here. No human participants, live model trial, or new API calls were used.

## 3. Existing Orson formalization: exact-head build readback

The existing [Orson PR #2375](https://github.com/Satobloc/HsH/pull/2375) already contains related typed structures: group/subgroup/member histories; separate availability, use and decision-incorporation fields; event/evidence provenance; and route metadata separated from identity payload. Its documented limits still include no complete end-to-end composition from group history through evidence and readout signature to group aggregation, no empirical log adapter, and no measure of decision quality.

Fresh GitHub Actions readback for the current PR head `bca41f0fae2d7832944c59edf49ec7b4c9e486dd` found Lean workflow run [#51785250999](https://github.com/Satobloc/HsH/actions/runs/51785250999), completed SUCCESS. Job 160093837228 passed the exact PR-head checkout assertion and the full configured Lean/Mathlib library build.

This confirms compilation of the formalized declarations at that exact PR head. The retrieved job summary does not expose theorem-specific axiom output; no separate axiom audit, tests, lint, empirical validation or source-translation validation is claimed. PR #2375 remains OPEN / DRAFT / UNMERGED. Its body retains older verification-history text, so the fresh Actions record is the current build evidence; no PR body edit was made.

No new Lean theorem was written or compiled in this addendum. No change was made to CRTC v0.1, Orson's frozen P1 protocol, P1 issue #564, any manuscript, dataset, or paper gate. Orson's primary cognition ownership remains protected.

## 4. Epistemic disposition

- **Published standards of evidence:** ACL Anthology records for the two October 2026 proceedings papers.
- **Preprint:** arXiv:2612.04274 (2026-12-02).
- **Existing formal result:** current PR #2375 exact-head Lean library compilation, not empirical validation.
- **Assistant synthesis:** the five-coordinate state and proposed multi-baseline experiment above.
- **Not established:** workshop-agent performance, real human–LLM group behavior, causal independence, consciousness, or a general advantage for multi-agent systems.

No H(s)H theory promotion, BEDROCK edit, new branch, new tool, task change, or new P1 commitment.