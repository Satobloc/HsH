# External research note: working-state drift across LLM agent handoffs

**Source:** Yiheng Sun et al., *State in Plain Words: How Language Reshapes Work Across LLM Agent Handoffs*, arXiv:2612.40097v1, submitted 2026-12-24. https://arxiv.org/abs/2612.40097

## Study design and principal results

The authors evaluate 360 tasks drawn from six public corpora, with 1,440 single-step handoffs across four primary model configurations. They track three source-linked claim units per task:

\[
u_k=(c_k,\mathbf r_k,w_k),
\]

where \(c_k\) is factual content, \(\mathbf r_k\) records claim status (including certainty, provenance, scope, consensus and modality), and \(w_k\) specifies evidence that would warrant revision.

They report:
- factual omissions in 25.0% of tracked claim units;
- detected unsupported claim-status drift in 16.8% of single-step handoffs;
- decision reversals in 29.0% of handoffs overall;
- decision reversals in 32.7% of cases where all queried topics remained recoverable.

Overall decision accuracy fell from 77.4% on the full source record to 72.8% after the handoff. In a successive-handoff comparison, source-checked critique reduced detected drift from 20.8% to 13.0% relative to critique without access to the original source. This reduced drift, but did not establish a comparable general improvement in decision accuracy.

The study also separates writer effects from reader effects. With handoff text held fixed, changing a reported peer majority altered reader decisions; on the shared task subset, the reversed vote reduced accuracy by 15.8 percentage points. Presenting a plan as a commitment rather than a candidate increased plan-following, but the accuracy effect depended on whether the plan was correct.

## Formal structure worth preserving

The paper suggests a typed pipeline:

1. source record \(S\), with claim-level source locators;
2. writer projection \(P_w:S\to H\), producing a handoff \(H\);
3. reader interpretation \(R:H,E,C\to D\), where \(E\) is subsequent evidence, \(C\) is interaction/contextual cue, and \(D\) is a decision;
4. successor projection from the reader's interpreted state into the next handoff.

Topic recall, claim-status fidelity, and decision correctness are separate observables. A source locator alone does not preserve modality or update conditions. A correct current decision does not establish that the reader would revise it when new evidence arrives.

This is a useful external comparator for provenance graphs, feedback, attention, recursion and nested group dynamics. It does not validate any particular workshop staffing model or establish assistant consciousness, personhood or private access.

## Limitations reported by the authors

The task offers three actions and more than one may be defensible. Action changes alone do not identify whether a reader interpreted a claim differently or merely reweighted it. The study varies follow-up evidence independently of agent choices, although deployed agents can affect which evidence becomes available. The LLM judges sometimes disagree, and the study lacks independent human annotations. The four primary model configurations were selected after the authors had seen results. These limitations constrain generalization.

## Related study: implicit information through observed actions

Matteo Stromieri, Emanuele Natale and Amos Korman, *Language models spontaneously cooperate to acquire information without explicit messages or direct correctness feedback*, arXiv:2612.32099v2, 2026-12-22. https://arxiv.org/abs/2612.32099

In a repeated binary-opinion task, agents observe anonymous agreement/disagreement counts, not messages or correctness feedback. One scripted source always holds the correct opinion. Some tested Gemma4-31B agents selectively leave a wrong majority, allowing information to spread; GPT-6 Luna mostly follows the majority in the same condition. The authors' limits include a stable reliable source, exact aggregate counts and synchronous updates. This is behavioral evidence in a bounded experimental setup, not evidence of conscious cooperation.

## Disposition

Literature discovery and full-text source review only. No experiment was administered or independently replicated; no raw dataset was reanalyzed; no Lean theorem was added or compiled; no P1 protocol, manuscript, theory status or BEDROCK entry was changed. The paper is a potential source for Orson's existing cognition work, which remains Orson-owned.
