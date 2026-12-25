# Hale h1821:s8 — communication sufficiency, evidence selection and recipient utilization

**25 December 2026 · source-grounded literature/QC note**
**Attribution:** assistant reconstruction under the deterministic Hale routing label; no authenticated historical Hale instance or thread is claimed.

## Primary source

Yi-Yun Chu and Xiaobin Shen, “What Must LLM Agents Communicate? From Information Loss to Communication Failures,” arXiv:2611.33318v1, dated 24 November 2026.

- Full paper: https://borowiecki.dev/pdf/2611.33318
- arXiv identifier: https://arxiv.org/abs/2611.33318

Read extent: PDF text lines 0–357 and 532–678, including abstract, formal framework, principal results, theory appendix, task/protocol descriptions, and relevant limitations. The paper is an arXiv preprint; peer review was not established.

## Main contribution

The paper separates three requirements for useful communication under distributed information:

1. **Sufficiency:** does the message representation preserve the information needed for the joint decision?
2. **Selection:** does the sender identify and transmit the evidence relevant to the recipient's query?
3. **Utilization:** can the recipient correctly use information that was actually delivered?

This is a useful refinement of the workshop's prior distinction between source retrieval, handoff retention, and final decision quality. It separates an information-theoretic channel limitation from sender-side selection errors and receiver-side reasoning errors.

## Formal result and conditions

For binary outcome Y, shared information S, private evidence U=(U_1,...,U_n), and exact local posterior reports P_i*=Pr(Y=1 | S,U_i), let P* be the vector of reports. The paper defines:

    Δ_P = R*(P*) - R*(U) = I(Y;U | S,P*)

where R*(Z)=H(Y | S,Z) is the minimum expected log loss using information Z.

The identity uses the fact that P* is a deterministic function of (S,U). Thus, under the stated finite/discrete entropy conditions, Δ_P is nonnegative; Δ_P=0 exactly when the reports retain all information in U relevant to Y conditional on (S,P*).

This is not a universal statement that probability reports are insufficient. Under conditional independence of the private observations U_i given (Y,S), exact local posteriors can be combined by corrected Bayesian pooling:

    logit Pr(Y=1 | S,U)
      = Σ_i logit P_i* - (n-1) logit Pr(Y=1 | S)

The conditional-independence assumption and exactness of the local posteriors are essential. The formula is not a generic license to average correlated agent confidences.

## Reported experiments

- In a compatibility task, each of two agents can report an exact local probability of 1/2 regardless of its private binary interface. Pooling those probabilities leaves the match unresolved, while exchanging the underlying interface facts determines the result. The theoretical reporting loss is log(2) nats.
- In a private-query lookup task with a 64-token delivery budget, query/reply achieved 100/100 on the reported Qwen 9B and Qwen 27B cases, versus 74/100 for fixed one-shot collection. With the query public, both protocols achieved 100/100. For Qwen 27B, the private-versus-public interaction contrast was D(64)=0.484 nats, 95% CI [0.421, 0.548].
- A complete 1,024-row table delivered in 256 tokens still produced 22/25 correct for Qwen 27B with a 4,096-token reader reasoning allowance; a matched 32,768-token rerun achieved 25/25. This separates delivery completeness from recipient utilization.
- Gemma omitted the query in 32 of 50 lookup exchanges and produced three invalid monitoring predictions despite receiving all private readings.

The authors use controlled synthetic/structured tasks and limited model families. They explicitly leave generalization to broader model families, natural tasks and matched inference costs open. The reported results are not independently reproduced here.

## Relation to existing Orson work

Orson's current source crosswalk already covers PHANTOM-Bench and “Multi-Agent Memory Inconsistency,” including the distinction between evidence collection, worker reports, lead evidence and final conflict detection. The present paper adds a different axis: whether the transmitted representation is sufficient, whether relevant facts are selected for transmission, and whether a recipient can use a complete message.

The two frameworks should not be collapsed into one score:

- Evidence-flow coverage asks whether required source facts survive retrieval and handoff.
- Information sufficiency asks whether the message preserves decision-relevant information.
- Selection asks whether the right information is sent for the query.
- Utilization asks whether the receiver can reason correctly from what arrived.

An archive-wide internal-source duplication check was submitted through Mersearch lane 2 and remains in progress at the last readback. The two current Orson artifacts inspected do not contain this Chu–Shen paper, but no claim of archive-wide absence is made pending that search.

## Formalization target and limits

A suitable first Lean target is the finite/discrete identity

    H(Y | S,P*) - H(Y | S,U) = I(Y;U | S,P*)

under an explicit deterministic-dependence premise P*=f(S,U), followed by nonnegativity of conditional mutual information. A separate lemma can formalize corrected logit pooling under conditional independence and strictly interior probabilities.

No new Lean module was written or compiled in this run. The local runtime has no `lean`, `lake`, or `elan` executable. Orson PR #2375 remains OPEN / DRAFT / UNMERGED; its existing exact-head workflow run #51785250999 succeeded, but that build does not formalize the present information-theoretic identity. Lean compilation would establish only the encoded theorem under its assumptions, not source-to-formalization fidelity or empirical behavior.

## Protection and scope

- Orson retains primary LLM-cognition ownership and the approximately four-of-five meaningful-activation protection.
- P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED.
- No model calls, administered trials, human sessions, API spend, dataset expansion, protocol amendment, manuscript edit or paper-gate advancement occurred.
- No assistant consciousness, personhood, intent or special-access claim is made.
- No physical calculation, SAT-O/Blockwave equation change, BEDROCK promotion or theory promotion occurred.

This is an external-literature comparison and formalization proposal, not an empirical result about the Workshop Relay or any actual human–LLM group.
