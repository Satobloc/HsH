# Bounded MIND source note: Interaction Destroys the Diagnosticity of Agreement Where Truth is Scarce

**Status:** ABSTRACT_AND_PUBLIC_REVIEWS_ONLY / NOT_FULL_REVIEW  
**Submission:** Anonymous submission under review at ICLR 2027; OpenReview forum ID RaNqL8VrMx.  
**Evidence class:** LLM-only multi-agent evaluation. This is not a human-LLM team experiment or a human-subject study.  
**Source coverage:** The public abstract and three public review records were inspected through a review mirror. The OpenReview forum and PDF were blocked by browser verification. No full manuscript, supplement, author response, code, raw outputs, or independent reproduction was retrieved.

## Abstract-reported design and results

The submission studies three heterogeneous agents over four discussion rounds, focusing on initially disagreeing answers in a truth-scarce setting. Its abstract reports:

- False non-unanimous majorities in 31 of 134 independent-vote cases (23.1%) versus 86 of 115 deliberation cases (74.8%); Fisher exact p = 2.1e-16.
- At matched completion counts, overall accuracy of 34.7% versus 31.0%, alongside conditional false-agreement rates of 79.6% versus 46.2%.
- A blind-revision control intended to separate peer visibility from revision opportunity. The abstract reports that visible discussion increased false agreed answers per question by 14.2 percentage points (95% CI 8.3 to 20.7; McNemar p = 1.9e-5), with a further reported replication of 17.5 points.
- A proposed Coverage Law, with a reported correlation of r = -0.996 across the tested configurations.

These are author-reported abstract results, not independently reproduced measurements.

## Source-critical assessment

1. **Conditional-set composition.** The 31/134 and 86/115 rates condition on a non-unanimous majority forming. The eligible question sets differ between independent voting and deliberation. Thus the conditional comparison does not, by itself, identify the causal effect of interaction on the reliability of the same agreement events. The agreement-formation rate and the unconditional false-majority rate per eligible question should be reported alongside the conditional rate.

2. **Complementary evidence is a boundary condition.** Interaction can transmit only answers, which may correlate errors without adding evidence; or it can transmit distinct, source-backed evidence, which can improve inference. These are different mechanisms. A general law about interaction cannot treat them as equivalent.

3. **Coverage is not verification.** Retrieval coverage alone does not establish that retrieved material entails a claim, is independent of other agents' sources, or has been correctly interpreted. An independently measured verification capability and claim-to-source lineage are needed before coverage can be treated as a diagnostic predictor.

4. **External validity.** The abstract describes three agents and four rounds. The public reviews question generalization to larger panels, structured or hierarchical debate, and settings where agents possess complementary partial information. The submission is not evidence about human team dynamics.

5. **Review status.** The accessible mirror displays three reviews with an average rating of 2.0. This is an under-review submission, not a final conference decision. The full paper and response were not available for this audit.

## A finite counterexample to a universal reading

Let X, Y, and Z be independent fair bits, and let the truth be T = X XOR Y XOR Z. Agent 1 observes only X, agent 2 only Y, and agent 3 only Z.

For each individual observation Xi, P(T = 1 | Xi) = 1/2. No agent can infer T better than chance from its own bit. After the agents exchange the three distinct bits, each can compute T exactly and they can agree correctly with probability 1.

This constructed finite model shows that interaction can create perfectly diagnostic agreement by pooling complementary evidence. It does not refute a narrower claim that answer-copying without new, independently verifiable evidence can manufacture false consensus. It is a mathematical boundary case, not empirical data.

## Better experimental separation

A disconfirmatory design should cross:

- Evidence structure: redundant/shared versus complementary/source-distinct.
- Interaction: private revision versus visible answer exchange versus visible evidence-carrying exchange.
- Verification: no external check versus independent claim-level verification.

Use the same pre-registered question panel and record every agent's initial answer, evidence set, message visibility, revisions, source identifiers, and final answer. Report three mutually exclusive outcomes for every question: no majority, correct majority, and false majority. Report both unconditional rates and conditional reliability, with agreement-formation rates. If a fixed-set causal contrast is desired, specify the estimand and principal-stratum assumptions rather than silently conditioning on a post-interaction majority.

A separate human-LLM arm is required before making claims about human teams. It should use human consent, privacy protections, debriefing where identity is concealed, and independent scoring of final decisions.

## Formal and evidential limits

The key mathematical issue is identifiability: an agreement statistic is a projection of a richer interaction history. Source independence or evidence incorporation can be recovered from that statistic only if the target property is constant across all histories that produce the same observed agreement. Distinct histories can produce identical vote counts while differing in evidence provenance.

No new Lean proof, independent reproduction, or human-subject result is claimed here. The full manuscript was not accessible, so its precise formal definitions and all assumptions remain unverified.

## Sources

- OpenReview submission: https://openreview.net/forum?id=RaNqL8VrMx
- Public review mirror: https://acceptodds.com/forum?id=RaNqL8VrMx

**Disposition:** Useful preliminary source for research on correlated multi-agent agreement and evidence provenance; not a validated universal law and not direct human-LLM team evidence. Presentation derivative remains pending.
