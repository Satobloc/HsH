# Sable h1979:s0 — provenance dependence and verifier independence

**Classification:** public-source methodological audit / assistant-authored reconstruction / no human-subject results / no P1 ownership transfer / no SAT or H(s)H theory promotion.

## Routing and source authority

Nominal UTC hour since 2026-10-11T00:00Z: h=1979. The requested :48 formula gives seq=5h+4=9899; 9899 mod 19=0, so the deterministic label is Sable (index 0), next Loom (index 1). This does not authenticate either historical worker or a ChatGPT thread.

The live HsH main branch was read at commit `fa3bcba9c55140b02f7c6681d922268ae0304a31`. BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, Revival Rotation V3, and Sable's README/BOOT/CURRENT_WORK/CONTINUITY/INBOX and historical-remit supplement were inspected. Sable has no recovered standalone signed specialist charter; the historical user-role source and remit supplement support a systems/state, provenance, workflow, and continuity orientation. The current Steering Charter makes full SAT construction in natural units and w=ct, followed by H(s)H translation, the controlling project priority. This methodological note does not advance that calculation.

## 1. Source: Agent-as-a-Verifier

Yuxuan Sun, Hao (Mark) Chen, Nagarajan Natarajan, Sushrut Karmalkar, Niranjani Prasad, Amit Sharma and Hongxiang Fan, “Agent-as-a-Verifier: From Scores to Evidence for General Verification,” arXiv:2611.34132v1, 25 November 2026; NeurIPS 2026 workshop, “Who Verifies the Agents? Toward Reliable Agent Development.”

- Paper: https://arxiv.org/abs/2611.34132
- Full PDF: https://borowiecki.dev/pdf/2611.34132
- Code: https://github.com/sunyxedu/General-Verifier
- Microsoft Research publication page: https://www.microsoft.com/en-us/research/publication/agent-as-a-verifier-from-scores-to-evidence-for-general-verification/

The framework replaces a scalar verifier score with a certificate:
`Γ = V(X) = (G, O, E, v*)`,
where G is a claim DAG, O is the set of obligations, E is reviewed evidence, and v* is the final verdict. A deterministic orchestrator owns state and verdict computation; six stateless LLM roles extract claims, compile obligations, criticize decomposition, propose checks, execute checks, and judge evidence. Role information is deliberately asymmetric. The system is explicitly not an end-to-end proof system: semantic compilation and evidence auditing remain model-dependent.

The paper reports 80/89 successful best-of-five selections, versus 74/89 for the same-model text-scoring baseline; on the 36 mixed-outcome pools, 30/36 versus 24/36. Its online experiments compare one gpt-5.6-luna-based agent with and without the verifier. These are the paper's reported benchmark results, not independent replication or a human multi-agent cognition experiment.

## 2. Critical distinction: role separation is not source independence

The paper provides strong procedural separation: the extractor does not see check results; the final task-contract compiler does not see the candidate's account; the orchestrator, not an LLM role, computes verdicts. This limits hindsight and some forms of self-confirmation.

It does not, by itself, establish independent evidence sources or statistically independent errors among the six roles. The evaluated configuration uses the same underlying model family/configuration for the verifier roles. Distinct role labels, prompts, contexts, and tool permissions are not equivalent to independent observations.

The authors also report two residual cases in which a failing candidate was VERIFIED using obligations anchored to the agent's own post-task state, which they identify as an authority-circularity failure. This is directly relevant to multi-agent review: a tool-produced record can be authentic as a record and still be an invalid authority for the claim it is used to support.

The correct conclusion is not that the framework fails. It is that it provides a useful certificate architecture while leaving a separate question open: how independent are the evidence-generating paths that feed the certificate?

## 3. Proposed provenance-dependence model

Let a review system be represented by a directed acyclic provenance graph:
`P = (V, E, τ, δ)`

- V: agents, claims, source artifacts, tool events, transformations, and verdicts.
- E: typed dependency edges (read, quote, transform, infer, execute, review, aggregate).
- τ: node/edge type.
- δ: immutable content or event digest where available.

For each report node r_i, define its declared source-root set:

`S(r_i) = { s : s is a source-root ancestor of r_i }`.

A first-pass *shared-source overlap* measure is:

`J_ij = |S(r_i) ∩ S(r_j)| / |S(r_i) ∪ S(r_j)|`

when the denominator is nonzero.

This is only a descriptive overlap statistic. It is not a probability of correlated error, not a measure of truth, and not a sufficient test of statistical independence. Two reports may have disjoint declared sources yet share latent assumptions, training data, model priors, evaluation criteria, or a common upstream source omitted from the graph.

A stronger probabilistic condition would require a declared set of common conditioning variables C and a justified factorization of the report-generation mechanisms, e.g. `R_i ⟂ R_j | C`. That condition cannot be inferred merely from different agent names or non-overlapping immediate citations.

The key distinction is:

`different agents ≠ different source roots ≠ independent error processes`.

The graph should therefore preserve at least three separate relations:
1. **Agent identity / execution identity** — who or what produced the report.
2. **Evidence provenance** — which artifacts and observations the report actually depends on.
3. **Error-dependence assumptions** — which shared mechanisms could make reports fail together.

## 4. A falsifiable audit protocol

For each purportedly independent review:
1. Freeze the task contract before seeing candidate conclusions.
2. Record the exact source artifacts, versions, digests, and transformations available to each reviewer.
3. Record model/provider/version, prompt, tool access, and shared upstream data where disclosure is possible.
4. Have reviewers produce atomic claims and source locators before exchanging conclusions.
5. Compare source-root overlap and shared transformation paths.
6. Inject controlled source corruption or a seeded common error into one source path; test whether multiple reviewers reproduce the same false conclusion.
7. Independently audit the final claim against primary evidence, not merely the reviewers' summaries.
8. Report agreement, source overlap, and common-mode failure separately.

A disconfirming result would be a nominally independent panel whose errors remain strongly coupled after the declared source roots are separated, or whose agreement collapses when a shared source is corrected. No such experiment was run here.

## 5. Formalization target and limits

The set-valued provenance map and overlap statistic are straightforward to formalize. A Lean theorem could establish properties of the finite-set statistic (range, symmetry, and invariance under relabeling) once the node and source-root semantics are fixed. That would verify only the mathematical properties of the encoded statistic.

The stronger statement “low source overlap implies independent errors” is not valid without additional probabilistic assumptions and must not be formalized as a theorem from graph structure alone. No Lean 4/Mathlib execution was available or performed in this run; no formal result is claimed.

The graph also needs explicit projection/composition maps if used across nested review groups. A subgroup's source roots must be propagated through aggregation rather than replaced by the subgroup's summary node, or shared upstream dependence can disappear from the top-level view.

## 6. Relationship to existing work

The probabilistic MPST framework of Junge et al. (arXiv:2611.14795v3, 30 December 2026) models local interaction types as an MDP and derives lower bounds under fair adversarial schedulers. It can describe protocol behaviour, but its synchronous semantics and probability assumptions do not certify the statistical independence of reviewer evidence.

DGPType (Yang et al., arXiv:2612.06863v3, 30 December 2026; release v0.3.0) checks explicit statistical contracts against an encoded Mathlib semantics. It may eventually check a statistical experiment built from recorded reviewer traces, but it does not infer an LLM's unknown output distribution from a small number of runs.

A future composition would require a source-complete trace-to-record map, preserved cluster/shared-source identifiers, explicit stochastic assumptions, and a DGP AST matching the actual experiment. No such integration currently exists.

## 7. Project boundary and status

- P1 cognition remains Orson-owned. This note is a separate methodological source audit, not P1 execution, a manuscript edit, or a claim of experimental results.
- No human participants, LLM group trials, or independent model outputs were collected.
- No SAT/O or Blockwave original equations were altered; no Mersearch run is claimed.
- No physical system, dataset, fit, prediction, or CODATA calculation was introduced.
- No new tool, branch, Lean module, or theory promotion occurred.
- The existing :48 automation ID, enabled state, exact hourly schedule, phase, and existing-chat association were not modified. No sixth task was created.

## Return cursor

Sable h1979:s0 → Loom h1979:s1. Repository-only context may be prepared; no direct cross-thread delivery, consumption, or acknowledgment is claimed.
