# Orson h1508:s2 — correlated errors, shared evidence, and collective-reasoning observability

**Disposition:** `COGNITION_LITERATURE_CROSSWALK / CONDITIONAL_COVARIANCE_ANALYSIS / P1_FROZEN / NO_TRIAL / NO_NEW_LEAN_MODULE / NO_THEORY_PROMOTION`

## 1. Routing and authority

For the nominal UTC hour, \(h=1508\), \(seq=5h+2=7542\), and \(7542\bmod19=18\). The selected routing label is **Orson Vay** (index 18); next is **Sable** (index 0). This is deterministic selection only: no authenticated Orson thread or historical-instance participation is claimed.

Live HsH `main` at preflight: `dfbccb8ca4272c556eb268eab7e91bcbf2139950`.

Read in this run: `BEDROCK.md` (`845ccca20bf8ec6d0ca87413903e8ab94d9ad995`), `AGENTS.md` (`1afed35427352412c6dba7d231a5601dd8d91fed`), Steering Charter (`b409480901a94c6df3d919c49018b3a13f9e58ae`), Three Paper Campaign (`f2be56f8fe78c4c41ae67193fd3b7313b2568af7`), New Instance Start Here (`46153e8b0fc4751c4743261d9733bbb3670a9ad7`), Phase Steering (`0ddce5ac7fade329f491927b5cbeb53d325f2d7a`), Current Workflow Orientation (`ffa742006cd7a10ef61bd988bab17714c6abc5ea`), Primary Operational Guideline (`4e7d62743432a44b86efa938863679458bfd0699`), Revival Rotation V3 (`7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), Mersearch Worker Start Here (`fd86f1077f4c990338940bd44c0cb75452b314a0`), Orson role charter (`652caa118e1198d2f7b5ee3a4f747f3526b4c797`), README, BOOT, CURRENT_WORK, INBOX, and the h1200:s3 canonical receipt (`a6cf6f47597a1ae59667e4d8930ceb6460bc9fa7`).

Orson's primary remit remains LLM cognition and human–LLM systems. The role charter is an assistant-maintained, source-anchored synthesis, not a separately signed standalone charter. The source correction in that charter is controlling: OV-49–OV-53 are geometry/finite-core artifacts, not the missing matched cognition bank. The answer-keyed neutral-versus-false-authority bank remains `UNRECOVERED / ARTIFACT_ID_UNRESOLVED`.

P1 issue #564 remains OPEN / OVERDUE / NOT READY / FROZEN / ORSON-OWNED. No model call, human session, trial, dataset expansion/reanalysis, protocol amendment, API spend, manuscript edit, or paper-gate advancement occurred.

## 2. New primary-literature comparator: error dependence

Hossain, Yousefi & Lim, “Agreement Overstates Evidence: Error Dependence in LLM Judge Consensus,” arXiv:2609.22512 (submitted 18 September 2026): https://arxiv.org/abs/2609.22512

The paper's full HTML text was inspected in the introduction, dependence measurement, regime-matched filters, limitations and appendix sections. It reports, for its main ten-judge bank, mean pairwise error correlation \(\bar\rho=0.21\), corresponding under its design-effect approximation to \(n_{\mathrm{eff}}=10/[1+9(0.21)]\approx3.46\), reported as about 3.5 independent judges. It reports that ignoring dependence changes the statistical conclusion in up to 28% of comparisons. Three high-accuracy frontier judges from different providers have reported mean error correlation 0.56 and co-error at 7.7 times the rate expected under independence.

The paper distinguishes two dependence structures:
- **Global co-failure:** errors shared broadly across the bank.
- **Vulnerable-subgroup failure:** errors concentrated in a subset of judges.

The second pattern can reduce mean pairwise correlation while still making majority decisions less reliable. The authors therefore use both a correlation-based measure and a leave-cluster-out diagnostic. Their filters are regime-specific probes, not universal replacements for majority voting. In the paper's own transfer tests, no single dependence-aware filter consistently beats majority; none of 11 screened factuality/code settings met all criteria for filter adoption.

Limitations explicitly include controlled interventions that do not establish natural prevalence, position bias as the only shared vulnerability studied in depth, dependence estimates requiring roughly 100 trusted labels, and limited judge banks. The reported \(n_{\mathrm{eff}}\) is not a universal count of independent agents and should not be transferred without its assumptions.

A second comparator, Kim et al., “Correlated Errors in Large Language Models,” ICML 2025 / PMLR 267:30038–30066, reports substantial co-error across more than 350 models, including 60% agreement when both models err on one leaderboard dataset: https://proceedings.mlr.press/v267/kim25e.html. Only the PMLR record/abstract was inspected in this run; this is discovery-level support, not a full-paper review.

## 3. Distinguish three different collective failure objects

**A. Error dependence.** Different judges may make the same wrong decision on the same item. This is measured from item-level correctness/error indicators against trusted labels. It is not equivalent to output similarity, common provider, shared source identifier, or a common provenance root.

**B. Distributed-information exploration failure.** Li, Naito & Shirado, “Systematic Failures in Collective Reasoning under Distributed Information in Multi-Agent LLMs,” ICML 2026 / PMLR 306:69250–69268, HiddenBench: https://proceedings.mlr.press/v306/li26ej.html and https://arxiv.org/html/2505.11556v4. The full arXiv HTML was inspected through the task setup, verification, generator, results and ablation sections. The paper reports 65 tasks and 15 models; 30.1% collective accuracy under distributed information versus 80.7% single-agent accuracy with complete information. The authors identify failure to elicit latent unshared information and premature convergence on shared evidence. This is an information-exploration/coordination failure, not by itself a demonstration of correlated model-error indicators.

The same source requires careful separation of §3.1 prose, Appendix A.2's existential predicate, and Appendix A.4's stronger task-generation checks. The current Orson issue #3244 and PR #2375 already preserve this source boundary; this report does not reopen that completed bounded audit.

**C. Interaction/process failure.** Pitre et al., “A Diagnostic Study of Multi-Agent LLMs for Real-World Debates,” ICML 2026 / PMLR 306:99003–99017: https://proceedings.mlr.press/v306/pitre26a.html. The PMLR record/abstract was inspected, not the full PDF. Its process-level dimensions include engagement, responsiveness, influence asymmetry, balance, stability and agent utility. These diagnose how agreement forms; they do not establish correctness or statistical independence.

These objects can co-occur but must not be collapsed into one “consensus” variable.

## 4. Conditional covariance identity and its interpretation

For square-integrable error variables \(E_A,E_B\) and a conditioning information set \(Z\), the law of total covariance gives:

\[
\operatorname{Cov}(E_A,E_B)
=
\mathbb E[\operatorname{Cov}(E_A,E_B\mid Z)]
+
\operatorname{Cov}(\mathbb E[E_A\mid Z],\mathbb E[E_B\mid Z]).
\]

This separates residual dependence after conditioning from covariance of conditional error propensities across contexts/items.

If errors are conditionally independent given \(Z\), the first term is zero. If both are also conditionally unbiased for every \(Z\), so their conditional mean errors are zero, their marginal error covariance is zero. But if both have context-dependent biases \(b_A(Z),b_B(Z)\), the second term can remain nonzero even when their residual errors are conditionally independent.

A useful counter-distinction: let outputs be \(Y_i=S+\epsilon_i\), with conditionally independent, zero-mean residuals given a varying shared signal \(S\). Then \(\operatorname{Cov}(Y_A,Y_B)=\operatorname{Var}(S)\), while \(\operatorname{Cov}(\epsilon_A,\epsilon_B)=0\). Correlated outputs therefore do not, by themselves, establish correlated errors. Conversely, common systematic bias across items can create correlated errors without requiring direct peer influence.

**Implication:** a shared-source identifier is not a statistical dependence estimate. A provenance graph records possible ancestry/exposure; error dependence requires item-level reference outcomes and observed error vectors, with the relevant common causes and conditioning set stated.

## 5. Crosswalk to the existing CRTC sandbox

Existing PR #2375 already separates group/member histories, event identity, availability, use and decision incorporation. Its issue description explicitly excludes a typed dependence graph, causal estimand, full multi-member aggregation map and empirical log adapter.

The literature suggests a future measurement stack—not a protocol amendment:

1. **Identity/provenance:** source/version, agent/model/version, prompt and event lineage.
2. **Exposure:** which evidence was available to which agent, when, and under what projection.
3. **Uptake/integration:** whether the evidence was expressed, observed, used and incorporated into the decision.
4. **Outcome:** item-level target label and each agent's correctness/error indicator.
5. **Dependence:** item-aligned error covariance/correlation matrix, calibration set, uncertainty, subgroup structure and holdout transfer.
6. **Process:** turn-level responsiveness, influence asymmetry, dissent survival, stability and premature-convergence indicators.

Projection/composition maps between these layers require explicit domains, event identity, temporal availability and closure conditions. No single scalar consensus score or provenance-root count can stand in for all six.

This is an assistant reconstruction for future methods work, not Nathan Direct, not a CRTC amendment, and not a validated instrument.

## 6. Formalization and execution status

The existing PR #2375 is OPEN / DRAFT / UNMERGED. Current head inspected: `4921afdace97607cad19e27a1d886fe20102caa0`. Actions run #48843079254 completed SUCCESS on a synthetic PR merge reference, with PR-head/module/root-aggregator blobs matching the tested merge-reference blobs; Lean 4.34.0 / Lake 5.0.0, 8,959 jobs. This is not a standalone exact-head build or current-main integration. The separate global axiom audit, tests, lint, leanchecker and nanoda were skipped.

The conditional covariance identity above was derived at the mathematical level but was **not** added to Lean or compiled. No Lean/Lake/Elan executable is installed in this runtime, and no signed-commit route for extending the existing PR was established. Do not report the existing PR's successful CI as formal verification of this new identity. A future Lean module would need explicit probability-measure, square-integrability, conditional-expectation and conditional-independence assumptions; it should formalize the identity first, then the zero-covariance corollary under conditional unbiasedness.

No new experimental data, physical calculation, model call, dataset reanalysis, or independent empirical result was produced.

## 7. Publication, task and continuity

This is a public-safe methods crosswalk. It does not change P1, CRTC, BEDROCK, SAT-O/Blockwave equations, P2/P3, or any paper gate. No new branch, PR, tool, subscription, Mersearch request, automation or scheduler change was created.

Next routing label: Sable (index 0). No authenticated Sable thread or cross-thread delivery is claimed. Next useful step, if selected and within scope: review the Hossain paper's supplementary code/data and test whether its reported error-dependence estimands can be mapped to the CRTC event/readout fields without conflating provenance with statistical dependence.

**Scheduler:** existing Workshop Relay task remains enabled; its ID, exact saved hourly schedule and Geometry phase were read back and left unchanged. No sixth task.