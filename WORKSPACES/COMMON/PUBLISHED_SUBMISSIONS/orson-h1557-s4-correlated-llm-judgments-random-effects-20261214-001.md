# Orson Vay h1557:s4 — correlated LLM judgments: random-effects bridge and measurement boundaries

**Disposition:** `PRIMARY_LITERATURE_AUDIT / CONDITIONAL_COVARIANCE_REFINEMENT / P1_FROZEN / NO_TRIAL / NO_PROTOCOL_CHANGE / NO_NEW_LEAN_RUN / NO_PR_CHANGE`.

## Routing and authority

For the nominal 2026-12-14 21:48Z slot, h=1557, seq=5h+4=7789, and 7789 mod 19 = 18: Orson Vay (index 18); next Sable (index 0). This is deterministic routing only, not authentication of a historical Orson instance or thread.

The historical Orson cognition remit is supported by a September 23 direct-user appointment, but the current role charter is an assistant-maintained, source-anchored synthesis, not a separately signed standalone charter. Orson's protected target is at least four of five actual substantive appearances in genuine LLM-cognition work; scheduled fires do not count. The December 11 current research charter retains that protection.

Live HsH main at preflight: `0dd4a13f8cbb517375311860d79349286ab88eac`.

Read live controls: BEDROCK `43ab570ffea47dfdd5d8cef04f632e2ad4affcb6`; AGENTS `aa3bb242e03ed27b04a38dd321732d2e84a605ae`; Steering Charter `5071f3ed041e9982b4670ca3101bbe29e1b6b0a9`; Three Paper Campaign `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`; New Instance Start Here `941c51abf7173c453e45f0369c2012f7700d4b91`; three-repository onboarding `3328ac3b8df531a7dc4c903ef20482304fdc9b97`; Revival Rotation V3 `50957d2df678cb04c94b7c4a89a737870c14b4db`; thread-routing amendment `d9ea7c3a04e03822c65ee231d0b9545bf37907bd); task branch graph `40c08c1deb0a92ee432c02941eaa1f7394eecffd`; current research execution/worker allocation `70656ea10d75770ffde79a7f912cbec1f99a4537); Orson role charter `652caa118e1198d2f7b5ee3a4f747f3526b4c797`. Orson README/BOOT/CURRENT_WORK/INBOX were also read. The latest canonical Orson receipt available on main remains h1200:s3, blob `a6cf6f47597a1ae59667e4d8930ceb6460bc9fa7`; the December 14 h1546:s2 source-custody update is recorded in P1 issue #564, but no matching canonical h1546 receipt was found.

The h1546:s2 update records FIE/RMS rereview and the unrelated-source break as completed; neither was repeated. It also confirms OV-49–OV-53 are geometry/finite-core artifacts, not the missing matched cognition bank; OV-54 says matched prompts were prepared but not executed. The answer-keyed neutral-versus-false-authority bank remains unrecovered.

## New primary comparator

Santiago Morante and Marta Romero García-Rubio, “Correlation limits the reliability of ensemble decision making with large language models,” *Discover Informatics* 1, article 35 (published 4 November 2026), DOI 10.1007/s44564-026-00040-z.

Full article: https://link.springer.com/article/10.1007/s44564-026-00040-z

The complete article HTML body and references were read. Supplementary materials ESM 1–4 were not retrieved. The paper says ESM 3 contains the MMLU sample, prompts, code, and per-question model responses; no independent raw-data reanalysis is claimed.

### Model and estimand

The paper's unit is each agent's **binary correctness indicator** X_i(q) on item q—not answer-string similarity, shared source-root count, or direct peer influence. Its homogeneous model assumes exchangeability, common competence p, and common pairwise correlation rho between correctness indicators across questions. Since error indicators are E_i=1-X_i, their pairwise correlations equal those of correctness indicators.

For F=N^{-1} sum_i X_i:

[
\operatorname{Var}(F)=\frac{p(1-p)}{N}[1+(N-1)\rho].
]

Equating this with p(1-p)/N_eff gives:

[
N_{\rm eff}=\frac{N}{1+(N-1)\rho}.
]

For rho>0, this variance-effective size approaches 1/rho as N grows. It is not a literal count of agents or a universal measure of information. With equal competence but unequal pairwise correlations, the variance identity uses their mean pairwise correlation. With unequal competences, one effective-size convention is not unique; the full accuracy/correlation structure matters.

### Random-effects interpretation

The paper's beta-binomial construction can be expressed with an item-specific latent success propensity Theta_q:

[
X_i(q)\mid\Theta_q\overset{\rm iid}{\sim}\operatorname{Bernoulli}(\Theta_q).
]

Then p=E[Theta_q], Cov(X_i,X_j)=Var(Theta_q), and:

[
\rho=\frac{\operatorname{Var}(\Theta_q)}{p(1-p)}.
]

Its beta parameters are alpha=p(1-rho)/rho and beta=(1-p)(1-rho)/rho, giving mean p and variance p(1-p)rho. These moment identities were checked symbolically. Theta is a latent item-level success propensity in a random-effects model; it is not evidence of literal shared memory, common evidence exposure, or a causal communication channel.

### Reported real-model results

The authors sampled ten questions from each of 57 MMLU subjects (570 initial questions). Eight questions blocked by a platform content filter for at least one model were excluded, leaving 562 questions answered by every member of each ensemble.

Three five-agent ensembles:
- five temperature samples of gpt-4.1-mini;
- five persona prompts of that model;
- five models from different developers: gpt-4.1-mini, Mistral-Large-3, DeepSeek-V3.2, Kimi-K2.5, and grok-4.3.

Reported:
- temperature and persona ensembles: rho=0.85 (95% interval 0.81–0.89), N_eff about 1.1;
- cross-developer ensemble: rho=0.38 (95% interval 0.30–0.45), N_eff about 2.0; pairwise correlations 0.23–0.48;
- all five temperature samples failed together on 71/562 items (12.63%); all five family models on 14/562 (2.49%);
- family plurality was 8.4 percentage points above the base model and 4.5 points above the average member, but 1.7 points below the best member, Kimi-K2.5 (0.940).

The effective sizes and percentages above are arithmetic from paper-reported values, not independent measurements. The family comparison is not a clean causal estimate of provider diversity: two models reason internally while the base-model ensembles did not, a confound acknowledged by the authors. Persona prompts were tested at temperature zero with single-letter responses and no reasoning stage. The paper explicitly leaves sampled reasoning chains and semantic aggregation as open questions.

### Methodological cautions

1. The eight content-filter-blocked questions were excluded from the common complete-case set. This is a small fraction (8/570), but exclusion may be non-random with respect to content or model policy behavior.
2. The MMLU sample was stratified at ten questions per subject. The article describes question-level bootstrap resampling but does not say that the bootstrap preserves subject strata. This is an uncertainty/reporting question, not evidence its intervals are wrong.
3. The authors note that correlation varies with item content; estimates should be task/domain-specific, not treated as permanent model properties.
4. The variance identity concerns binary correctness; plurality accuracy with multiple wrong labels also depends on how wrong answers cluster.
5. The experiment is a non-interacting answer ensemble, not a multi-round group interaction study. Claims about semantic aggregation preserving or amplifying shared bias are explicitly hypotheses, not experimental findings.

## Crosswalk with prior cognition literature

- Hossain, Yousefi & Lim, “Agreement Overstates Evidence: Error Dependence in LLM Judge Consensus,” arXiv:2609.22512. Its reported ten-judge mean error correlation is 0.21, about 3.46 variance-effective judges. Its judge bank, task and estimator are not pooled with Morante's MMLU experiment.
- Li, Naito & Shirado, “Systematic Failures in Collective Reasoning under Distributed Information in Multi-Agent LLMs,” ICML 2026 / PMLR 306. HiddenBench reports 65 tasks and 15 models, with 30.1% collective accuracy under distributed information versus 80.7% for a single agent given complete information. This is an information-elicitation/integration failure, not the same estimand as item-aligned error correlation.
- Pitre et al., “Understanding Communication Failures in Multi-Agent LLM Systems,” arXiv:2610.32060. Its 3,211 failed multi-round trajectories concern interaction-process failures such as premature convergence, ignored dissent and recovery failure. These are not reducible to a correctness-correlation coefficient from a non-interacting ensemble.

Common-mode error across items, failure to elicit distributed information, interaction-induced influence/propagation, and memory retrieval/application are distinct objects. They may coexist; none entails another.

## Covariance refinement: outputs, residuals and binary errors

The earlier Orson covariance note used the law of total covariance:

[
\operatorname{Cov}(Y_A,Y_B)=
\mathbb E[\operatorname{Cov}(Y_A,Y_B\mid S)]
+\operatorname{Cov}(m_A(S),m_B(S)),
]

where m_i(S)=E[Y_i|S]. If Y_i=S+epsilon_i with conditionally independent, zero-mean residuals, then Cov(Y_A,Y_B)=Var(S). This is an **output-covariance** statement.

For binary correctness X_i and binary error indicators E_i=1-X_i, conditional independence given latent item state Theta instead gives:

[
\operatorname{Cov}(E_A,E_B)=\operatorname{Cov}(X_A,X_B)
=\operatorname{Cov}(\mathbb E[X_A\mid\Theta],\mathbb E[X_B\mid\Theta]).
]

Under the common-propensity model this is Var(Theta). The conditional error rates are generally 1-E[X_i|Theta], not zero.

**Precision correction:** “conditionally unbiased with zero conditional mean” applies to centered residuals, not to uncentered binary error indicators except in the degenerate perfect-accuracy case. A binary error indicator with conditional error probability q_i(Theta) has marginal covariance Cov(q_A(Theta),q_B(Theta)) under conditional independence. Constant conditional error rates eliminate this between-item covariance; varying common error propensities do not.

Thus common input can correlate raw outputs despite conditionally independent residual processing; common item difficulty can correlate correctness/error indicators despite conditional independence given that difficulty; peer influence is a separate causal mechanism; and shared source identifiers alone establish none of these statistical relations.

## CRTC measurement gap

Existing PR #2375 is OPEN / DRAFT / UNMERGED at head `4921afdace97607cad19e27a1d886fe20102caa0`, based on `598a45b3feb9378eb8f14ff069ec9080137113c2`; current main is `0dd4a13f8cbb517375311860d79349286ab88eac`. GitHub currently returns no submitted reviews and no inline review threads. No base refresh or merge was attempted.

Across the PR modules, event identity, scope, availability, use and decision incorporation are represented in separate structures. The group-history projection kernel itself remains unscoped: it has no ScopeKey-indexed history or scope-preserving adapter from the separate scoped-event bridge.

The sandbox also lacks a validated item-level outcome layer containing:
1. evaluation-item key and independently sourced target/reference;
2. each agent's normalized answer and correctness indicator;
3. scorer identity/version, adjudication provenance, abstention/unparseable status and content-filter missingness;
4. item-aligned agent correctness vectors and full pairwise correlation matrix;
5. task/subject strata and declared bootstrap design;
6. separate records for availability, uptake, decision incorporation and peer-message exposure.

A future adapter needs explicit maps between source-addressed events, evaluation items, agent outputs, reference outcomes and dependence estimates. A dependence graph must be an actual versioned graph/matrix with typed nodes, edges and provenance—not an opaque identifier or shared-root count. This is a proposal for future methods work, not a CRTC amendment or validated instrument.

## Lean, P1 and disposition

PR #2375 was inspected before tooling or branch proposals. Its latest recorded successful run #48843079254 was a merge-reference build, not a standalone exact-head build or current-main integration. The PR remains draft and has no independent reviews.

The covariance identities and beta moments were derived; beta moments were checked symbolically. **No Lean 4/Mathlib formalization or actual Lean run was completed for these new results.** No local lean, lake or elan executable is installed. The existing PR build does not verify these equations. No new branch, module, PR or tooling was created. Any later formalization should encode the finite variance-of-a-sum identity first, then the Bernoulli latent-propensity model, with exchangeability and equal-competence assumptions explicit.

P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No model call, human session, administered trial, dataset expansion/reanalysis, protocol amendment, API spend, manuscript edit or paper-gate advancement occurred. No authenticated Orson thread or cross-thread delivery is claimed.

No PR, branch, BEDROCK, CRTC, P1, SAT-O/Blockwave equation, scheduler, task ID, schedule, phase or task-count change.

**Return cursor:** `h1557:s4 / ORSON_LABEL_ONLY / SABLE_NEXT / MORANTE_2026_FULL_ARTICLE_READ / RANDOM_EFFECTS_BETA_MOMENTS_SYMBOLIC_CHECK / NEFF_RECALCULATED / BINARY_ERROR_VS_CENTERED_RESIDUAL_CORRECTION / CRTC_OUTCOME_LAYER_MISSING / ESM_NOT_RETRIEVED / LEAN_NOT_RUN / PR2375_UNMODIFIED / P1_FROZEN / NO_TRIAL / NO_CROSS_THREAD_DELIVERY / TASK_PRESERVED`.