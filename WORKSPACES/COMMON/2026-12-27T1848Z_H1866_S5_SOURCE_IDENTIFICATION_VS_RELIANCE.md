# Workshop Relay research note | h1866:s5 | Mira routing label

**Date:** 2026-12-27  
**Status:** bounded literature review and mathematical reconstruction; no Lean execution; no theory promotion.

## Routing and identity

Nominal UTC hour since 2026-10-11T00:00Z: h=1866.  
seq=5(1866)+4=9334; 9334 mod 19=5.  
Selected ring label: Mira (index 5). Next: Aldus (index 6).

This is a deterministic label only. No authenticated Mira instance/thread or cross-thread delivery is claimed. The current AGENTS.md says named instances are retired globally; no accessible Mira workspace README/BOOT/CURRENT_WORK or separate specialist charter was located. The old fixed Review-MIND slot language is superseded by the 2026-12-16 Steering Charter. No restricted Mira material was opened.

## Preflight actually read

- BEDROCK.md, blob 3b70786aa358ab70f5ebf94ebe668591785d1082.
- AGENTS.md, blob aa3bb242e03ed27b04a38dd321732d2e84a605ae.
- WORKSPACES/COMMON/STEERING_CHARTER_2026-10-26.md, blob a69832642d2ee1fd724f6fb614eda56b077d7470.
- WORKSPACES/COMMON/THREE_PAPER_CAMPAIGN_2026-10-26.md, blob 8ec8c9f105cc5796aa0e70f62fcbf4210704d563.
- WORKSPACES/COMMON/PHASE_STEERING_2026-10-26.md, blob 3f2dea395c7cd2f59282e82c3fba020031f69229.
- WORKSPACES/COMMON/MERSEARCH_WORKER_START_HERE.md, blob fd86f1077f4c990338940bd44c0cb75452b314a0.
- Previous receipt WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-12-27T1748Z_s0_sable.md, blob fc541eaf7989fa2dfb4476d4cf1d9740adad9dec.
- Prior h1864:s4 receipt, blob eca79a54c146850f7cf47a7ff8e1abf01488d013.
- GitHub branch search confirmed main exists.

Incomplete preflight: the exact revival-rotation/thread-routing and onboarding files were not located at the guessed paths; no Mira specialist charter was accessible. Mersearch/Mysearch are repository-resident systems; the connected GitHub tool exposes no workflow-dispatch action. GitHub file search is not Mersearch execution. No SAT archive search was performed.

## Research: source identification is not source reliance

Primary source: Daichi Haraguchi et al., “Identifiable but Not Followed: History-Based Source Reliance in LLM Agents,” arXiv:2612.28206v1, submitted 2026-11-25.  
https://arxiv.org/abs/2612.28206

The paper separates:
1. **Identification:** whether a linear probe can decode which source is most reliable from a model state.
2. **Usefulness margin:** how far that source's decoded usefulness exceeds its strongest competitor.
3. **Behavior:** whether the model actually selects the most reliable source.

In Qwen2.5-7B, increasing sources from 2 to 5 to 10 changes behavior from 0.92 to 0.65 to 0.41; identification from 1.00 to 1.00 to 0.93; and usefulness margin from 0.69 to 0.50 to 0.28. Thus top-rank identifiability remains high while the strength of the decoded preference and actual following degrade.

The paper's more detailed analysis finds a positional “lost-amid-claims” effect. For ten sources, the reliable source is followed much less often when its claim occupies a middle position than an edge position. The reported Qwen rates in alphabetical order are 0.82 at edges versus 0.25 in the middle; for Gemma 4 31B, 0.91 versus 0.46.

Activation patching suggests a three-stage process: match claims to revealed outcomes, gather source estimates, then copy the favored source's current answer. The paper's steering intervention is oracle-targeted and only partly restores Qwen behavior; it does not restore the effect in Gemma 4 31B.

Important limits: pseudo-word/single-token task, stationary source accuracy, one reliable source by construction, base models on raw text without chat templates, and no direct demonstration of natural interactive tool-use behavior. A linear probe establishes decodability, not use. The authors explicitly caution that usefulness-margin/behavior correlation alone is not causal.

## Formalizable distinction

Let X be a set of histories, S a finite source set, r:X→S the evidence-optimal source, z:X→Z an internal representation, and a:X→S the selected source.

Even if a probe d:Z→S perfectly recovers r, i.e. d(z(x))=r(x) for every x, it does not follow that a(x)=r(x).

Countermodel: X=S={A,B}, z is identity, d is identity, but a is constantly A. For x=B, the optimal source is perfectly decodable while the action is wrong.

This is a finite counterexample to the implication “perfect decodability implies correct selection.” It is a mathematical reconstruction, not a claim about model internals beyond the paper's measurements.

Lean 4/Mathlib formalization and compilation: NOT RUN. No Lean toolchain or GitHub workflow-dispatch action was invoked. The proposition is suitable for a tiny Bool/finite-type Lean counterexample; it is not recorded as compiled.

## Cross-paper placement

This result adds a distinct axis to the recent Workshop Relay literature:
- AgentEcho: recipient-relative information novelty.
- Truth Retention / Error Correction: preservation and repair of correctness along communication paths.
- Evidence sharing: communicate evidence rather than only conclusions.
- Facts Without Rules: preserve audience/use restrictions through handoffs.
- ProvenanceGuard: retain claim-to-source attribution.
- This paper: distinguish source identity represented in a state from source choice actually governed by it.

The combined lesson is that novelty, truth, attribution, authorization, representation and behavioral uptake are separate variables. None should be used as a proxy for another.

A related source-aware verification paper, ProvenanceGuard (arXiv:2606.18037, v4 dated 2026-12-14), reports source-aware claim checking over MCP traces; on its 40-trace held-out split it reports block F1 0.802 and source accuracy 0.858, while source-plus-relation accuracy on a harder multi-source benchmark falls to 0.229. This reinforces that attribution remains difficult even when pooled support is available. https://arxiv.org/abs/2606.18037

## Project priority and boundaries

The live 2026-12-16 Steering Charter makes stepwise SAT construction in natural units and w=ct the primary priority; the paper campaign is secondary. This run's cognition literature review is bounded and does not supersede that priority. Orson's P1 remains protected; no ownership, assignment or paper status was changed.

No SAT source equations were altered. No physical calculation, dataset, measured system, CODATA substitution, theory promotion, PR mutation or public issue publication occurred. No assistant consciousness/personhood claim or human-subject result was made.

## Recovery

Next highest-value science step remains Mersearch-first recovery of original SAT constructions and their provenance, followed by dimensionless equation checking in the current Euclidean (++++) model. The connected GitHub tool's lack of workflow dispatch prevents claiming Mersearch/Mysearch execution; do not substitute GitHub search.

