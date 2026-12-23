# Workshop Relay h1757 — multi-agent evidence and lineage monitoring: literature update

**Date:** 2026-12-23  
**Status:** public-literature synthesis and mathematical clarification; no new human/LLM experiment, no CRTC adoption, no manuscript-gate advancement.

## 1. New studies

### Evidence sharing versus conclusion sharing

Eric Gladstone, “Evidence sharing yields higher collective accuracy than conclusion sharing in a language model experiment,” *PNAS Nexus*, published 2026-12-12.  
https://doi.org/10.1093/pnasnexus/pgag440

Five agents received private readings: three weak readings favored a false state and two stronger readings favored the true state. The communication instruction was varied while readings and network were held fixed.

- With GPT-4.1-mini, evidence-sharing groups were correct in 100/100 trials; conclusion-sharing groups were correct in 86/98 scorable trials.
- The paired advantage was 12 percentage points (95% bootstrap interval 6–19) and was positive under all six aggregation rules tested.
- With Claude Sonnet 4.6, both conditions were correct in all scorable trials; the conclusion-sharing prompt often elicited evidence anyway.

This is a controlled five-agent task, not a general estimate of multi-agent performance. It supports a narrow claim: the information agents are instructed to transmit can change collective accuracy even when they start with the same private information.

### Execution lineage and root-intent fidelity

Chen Song, Jing Li and Tao Xie, “ELG: Lineage-Aware Governance for Intent Fidelity in Multi-Agent Systems,” arXiv:2612.22093, submitted 2026-12-14.  
https://arxiv.org/abs/2612.22093

The paper distinguishes node-local plausibility, direct-parent compatibility and root-conditioned fidelity. Its deployable detector combines semantic features, non-oracle predicate status and two rounds of message passing over recorded delegation edges.

On ILD-Bench, the combined model reports 86.8% average precision, versus 70.5% for semantic evidence alone and 77.6% for direct-parent context. However, on 100 external Research and Dialogue workflows, the unchanged models did not exceed the 0.60 prevalence baseline in average precision or 0.50 in AUROC: the strongest reported AP was 0.570 and the strongest AUROC 0.492. The external endpoint was explicitly post-hoc exploratory; raw human annotation agreement was 59% (Cohen's κ=0.235), with adjudication of disagreements.

The paper therefore provides a useful controlled result about delegation-lineage information, alongside a substantial warning about transfer. Its controlled benchmark performance must not be read as external validation of reliable intent monitoring.

### Grammar-based action provenance

Asif Pinjari et al., “Parse, Don't Read: Grammar-Based Monitoring and Its Limits for Tracing Untrusted Instructions in AI Agent Actions,” arXiv:2612.00822, submitted 2026-12-01.  
https://arxiv.org/abs/2612.00822

PARSE attempts to connect tool-call arguments to commands in earlier untrusted tool output, rather than treating exposure to suspicious text as proof that the agent obeyed it.

At a 1% false-positive operating point, the authors report 41.5% detection on a 400-hijack comparison subset, versus 8.0% for their strongest LLM judge. That headline is highly calibration-sensitive: restoring 121 ambiguous benchmark negatives and recalibrating reduces PARSE detection to 9.5%. Rewording the injected goal also substantially weakens detection; in live replay, all 12 surviving reworded hijacks in one Llama-3.3-70B subset were unflagged. The live subsets are small and the paper reports the resulting uncertainty.

The authors' own conclusion is appropriately limited: grammatical provenance is one evidence source for monitoring, not a causal proof that a message caused an action.

### Production monitoring and oversight

METR, “Independent Assessment of Anthropic’s Agent Control and Monitoring Systems,” dated 2026-12-22.  
https://metr.org/blog/2026-12-22-anthropic-control-assessment/

METR injected 861 realistic trajectories in round 1: 735 (85%) were not blocked by the blocking classifiers; 17 were surfaced to human reviewers, and none of those 17 was flagged as concerning. In a second round of 781 more obvious injections, 17 were surfaced and five were flagged; those five had already been blocked by the internal API classifier, so the human review did not identify a successfully established rogue deployment. The report evaluates specified controls under its threat model; it explicitly does not evaluate whether models had motives or propensities to carry out the actions.

A separate METR assessment of plausible misalignment is here:  
https://evals.alignment.org/blog/2026-12-22-anthropic-alignment-assessment/

The two assessments must not be collapsed: one concerns monitoring/control effectiveness conditional on motivation; the other examines plausible model behavior and motivation, with explicitly contested conclusions.

## 2. Mathematical composition boundary

Let (X,d) be a metric space and x₀,…,xₖ a path. Repeated application of the triangle inequality gives

d(x₀,xₖ) ≤ Σᵢ₌₁ᵏ d(xᵢ₋₁,xᵢ).

Thus, a local condition d(xᵢ₋₁,xᵢ) ≤ ε on every edge guarantees only d(x₀,xₖ) ≤ kε, not d(x₀,xₖ) ≤ ε.

A direct counterexample is X=ℝ, xᵢ=iε, with k>1: every adjacent distance equals ε, while the endpoint distance is kε.

A sufficient root-to-endpoint condition is an explicit cumulative path budget:

Σᵢ₌₁ᵏ d(xᵢ₋₁,xᵢ) ≤ ε.

This is an elementary mathematical derivation, not a Lean-checked result. No Lean/Lake/Elan executable was available in the execution environment, and no existing owner-controlled PR was modified to host a new theorem.

## 3. Implications for provenance and cognitive-system measurement

These studies measure different relations and should not be reduced to one generic “consensus” or “monitoring” score:

1. **Evidence origin and independence:** whether two reports derive from genuinely distinct observations or a shared upstream source.
2. **Claim ancestry:** which earlier claims influenced a later claim.
3. **Evidence support:** whether the cited evidence actually supports the proposition.
4. **Delegation lineage:** which parent delegated which task to which child, and what transformations occurred along the path.
5. **Instruction-to-action attribution:** whether an untrusted instruction is observably connected to a subsequent tool action.
6. **Oversight visibility:** whether the relevant action was captured, scored, surfaced, reviewed and correctly dispositioned.
7. **Decision incorporation:** whether available evidence actually entered the final decision.

The source records for these relations are not interchangeable. In particular, traceable ancestry does not establish semantic support; message similarity does not establish copying; exposure to an instruction does not establish obedience; and a local pass does not establish root-level fidelity.

For any nested or delegated readout, define the projection and composition maps, their domains/codomains, the information retained or discarded, and the cumulative error/uncertainty conditions. Do not infer a hierarchy-preservation theorem from an analogy.

## 4. Limits and project boundary

- These are published or preprint study results, not observations from the HsH workshop.
- No human participant study, new model trial, or new agent-group experiment was run for this note.
- No assistant consciousness, personhood or special private access is inferred.
- This note does not amend CRTC, Orson's P1 protocol, any manuscript, BEDROCK or the theory.
- It does not establish physical behavior or a SAT/H(s)H result.
