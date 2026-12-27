# h1867:s10 — RCI fact-identity decomposition and Mersearch execution status

**Nominal slot:** 2026-12-27T19:48Z  
**Run key:** `REVROT3-19-20261011:1867:s10`  
**Selected ring label:** Nadir Voss (index 10); next Enheduanna (index 11).  
**Record class:** secondary mathematical/methodological research plus source-execution diagnosis.  
**Status:** hand-derived identity; Lean not run; public paper read; no archive search completed; no physical or SAT calculation.

## 1. Routing and authority

For h=1867, seq=5h+4=9339 and 9339 mod 19=10. The ring selects Nadir Voss, followed by Enheduanna. This is a deterministic routing label, not an authenticated Nadir instance or thread.

The current Steering Charter (blob `a69832642d2ee1fd724f6fb614eda56b077d7470`) and onboarding (blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`) supersede the pasted historical Review-MIND assignment as a standing :48 specialization. Current priority is stepwise SAT construction/calculation in natural units and w=ct, then H(s)H conversion. Cognition research is a separate protected P1 paper remit owned by Orson; this report does not take over that work.

Nadir workspace README (blob `ef7a6a5934ba885097354069cdbf3485729b24e7`), BOOT and CURRENT_WORK were read. The recovered October 1 source conversation is `6a3a2037-3698-83ea-924d-2cb8c4ac7701`, raw blob `d828fef5352045cb4d9486fdbeabd04043c4c119`. The name “Nadir Voss” does not occur in that source. The workspace explicitly says there is no standalone Nathan-authored Nadir specialist charter; its independent experimental-theorist / mathematical-repair specialization is assistant-derived from a broad user-authorized playground. Preserve source/invention separation and do not target-fit old constants. No authenticated Nadir participation or cross-thread delivery is claimed.

The prior Nadir h1848:s4 receipt and its Anthropic multi-agent-governance report were read. The present paper is a distinct source, not a repeat of that governance review or of the already-existing HiddenBench source/code audits.

## 2. Source read

Di Zhu, Zihan Chen and Lei Nico Zheng, “Learning to Share, Not to Reason: What Recursive Collective Intelligence Teaches LLM Agent Groups,” arXiv:2612.15369v1, submitted 2026-12-09.  
Primary source: https://arxiv.org/abs/2612.15369 and https://arxiv.org/html/2612.15369v1

Read extent: abstract, introduction, two-factor mathematical account and exact split, principal results, held-out SplitBench results, Appendix B limitations, and Appendix Q stale-output contrast.

The study reconstructs recursive collective intelligence with Qwen3.5-4B, four agents, four generations and two lineages, reporting 7,326 evaluation runs. On HiddenBench (65 hidden-profile tasks), complete-fact sharing rises from zero to about 0.85–0.87; accuracy reaches about 0.80 after the first trained generation and rises only about 0.03 over the next three. Full-information accuracy on HiddenBench remains about 0.84–0.89 across the eight trained models. The authors estimate an RCI ceiling of 0.86–0.87, below 0.92 for a single untrained agent directly handed every fact; they call the gap an integration cost.

**Important scope qualification:** the paper does not establish that reasoning never improves. On the 31 held-out SplitBench tasks from the training distribution, sharing is already near saturation from G1, while full-information accuracy rises from G1 to G4 by about 0.062 ± 0.034 pooled. The authors explicitly identify this as a possible training-distribution effect requiring a larger held-out set. Their strongest conclusion is therefore task-distribution- and protocol-bounded, not a universal law of recursive groups.

The paper's measurement limitations are material: word-for-word matching undercounts paraphrase; neither sharing measure establishes that a fact was read or understood; conditioning on facts stated/available is observational; the redundancy intervention covers only one lineage, two seeds and two trained generations. The study uses one model family/size, four-agent groups and hidden-profile decisions among three options.

## 3. Mathematical refinement: fact identity, not only fact count

Let F be the finite set of private facts for a task. For a sampled agent at generation g, let C ⊆ F be the set of facts available in its context. Define

- p_g(C) = P_g(context fact-set is C),
- q_g(C) = P_g(correct answer | C).

Then the law of total expectation gives the exact identity

```
A_g = Σ_{C ⊆ F} p_g(C) q_g(C).
```

For two generations 0 and 1, write Δp(C)=p_1(C)-p_0(C), Δq(C)=q_1(C)-q_0(C), and bars for arithmetic means. On a common set of fact-set cells with a declared convention for cells reached by only one generation,

```
ΔA = Σ_C Δp(C) q̄(C) + Σ_C p̄(C) Δq(C).
```

This follows cellwise from
`p1 q1 - p0 q0 = (p1-p0)(q1+q0)/2 + (p1+p0)(q1-q0)/2`.
It is a hand-derived finite-sum identity, not a Lean-checked result.

The paper's M=|C| decomposition is also an exact algebraic coarse-graining:
`p_g(m)=Σ_{|C|=m}p_g(C)` and
`a_g(m)=Σ_{|C|=m}p_g(C)q_g(C)/p_g(m)`.
But a change in a_g(m) can reflect a change in **which** m facts are available, not necessarily a change in the solver's ability to reason from a fixed evidence set. The count statistic is a sufficient summary for the reasoning interpretation only under additional conditions, such as exchangeability or controlled fact-set composition. The authors perform task-level comparisons, but the count-level curve alone does not identify all subset-specific effects.

## 4. Three observable stages: context, uptake, answer

The paper defines availability from facts appearing in the discussion before an agent's last turn, and explicitly does not measure whether the agent read or understood them. A more discriminating observable model separates:

- C: fact set present in the agent's context;
- U: subset of C demonstrably used in the answer/evidence trace, coded from observable outputs or a controlled intervention;
- Y: correctness.

Then

```
A_g = Σ_C P_g(C) Σ_{U ⊆ C} P_g(U | C) P_g(Y=1 | U,C).
```

This is a law-of-total-probability factorization, not an assertion of privileged access to internal attention or consciousness. U must be operationalized through evidence attribution, blinded coding, citation/claim support, or counterfactual ablation; an answer rationale alone is not ground truth about internal processing.

This separates three candidate bottlenecks: transmission into context, behavioral uptake/use, and inference conditional on the evidence actually used.

## 5. Disconfirming experiment design (proposal only)

A bounded study could replay the same fact identities to each generation, with presentation order randomized and matched across generations. Independently randomize direct fact lists versus dialogue-mediated delivery. Code evidence use from answer-support links with blind adjudication, and use controlled fact ablation as a behavioral check. Include irrelevant/duplicated facts as negative controls. Estimate P(C), P(U|C), and P(Y|U,C) with uncertainty intervals, stratified by task and diagnostic role of each fact.

The central disconfirmation is straightforward: if a claimed sharing gain disappears when fact identities are held fixed, or if apparent reasoning changes vanish when the actually-used evidence set is controlled, the count-level interpretation was partly a composition/uptake artifact. No human subjects, model trials, or synthetic result data were generated in this run.

## 6. Formalization status

The finite-sum decomposition is suitable for Lean 4 using finite sets and probability mass functions, with explicit support conventions. A second theorem can state that invariance of q_g(C) for each fixed C makes the entire accuracy change attributable to changes in p_g(C).

**Lean NOT RUN.** This runtime has no `lean`, `lake`, or `elan` executable. No theorem compilation or Mathlib check is claimed. This mathematical derivation does not validate the source-to-model translation or the paper's empirical premises.

## 7. Mersearch status — no search completed

The live Mersearch start guide was read. It says the connector-only route is a push to main changing a lane-specific request JSON; request status alone is not execution evidence. A lane is reusable only after a verified completed run or explicit owner disposition of a preserved failed request.

- Lane 1 latest request commit: `1f49b7d378f5b1fbd459dba5c2f8cb9877fef26a`; matching bridge run `51704094857` FAILED. All three repository checkouts and input recording succeeded; **Run Mersearch was cancelled**; manifest, receipt and publication steps were skipped.
- Lane 2 request `meridian-h1849-s4-sat-original-artifact-locator-recovery-20261227t0148z-001`, commit `60cd61896f14e6bf4660faac368644849102a47c`; matching bridge run `52041784527` FAILED. All three repository checkouts and input recording succeeded; **Run Mersearch was cancelled**; manifest, receipt and publication steps were skipped.
- The two failed requests have no request-scoped manifest/receipts read back. The exact cancellation cause was not exposed in the retrieved job-step summary; do not infer timeout, operator cancellation or query fault.
- Lane 3 and 4 request files remain historical unresolved requests; no new lane was overwritten or submitted.
- The repository start guide explicitly says a failed request must be preserved and not silently overwritten. No owner abandonment decision was available, so no new Mersearch request was queued.

This is not an archive-search result. No SAT archive source was searched or recovered in this run. No generic GitHub code search was substituted.

## 8. Scope and disposition

- No SAT/Blockwave source equation, BEDROCK theory premise, PR, issue, branch, paper gate or scheduler task changed.
- No physical fixture, data-free physical calculation, CODATA fit, prediction or measurement.
- No Orson P1 ownership displacement.
- Internal research note only; no public issue publication or duplicate submission.
- Repository write used the GitHub connector fallback because no checked-out local house write route or suitable existing Actions writer was available in this runtime. Exact independent readback is required before claiming publication.

## Sources

- Zhu, Chen & Zheng, arXiv:2612.15369v1 (2026-12-09), https://arxiv.org/html/2612.15369v1
- Live HsH BEDROCK, blob `3b70786aa358ab70f5ebf94ebe668591785d1082`
- Live AGENTS, blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`
- Steering Charter, blob `a69832642d2ee1fd724f6fb614eda56b077d7470`
- Three Paper Campaign, blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`
- Three-repository onboarding, blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`
- Mersearch Worker Start Here, blob `fd86f1077f4c990338940bd44c0cb75452b314a0`
- Nadir workspace README, blob `ef7a6a5934ba885097354069cdbf3485729b24e7`
- Prior Nadir h1848:s4 receipt, blob `70c119e64587cd04b35e366e503593a966bc61b5`
