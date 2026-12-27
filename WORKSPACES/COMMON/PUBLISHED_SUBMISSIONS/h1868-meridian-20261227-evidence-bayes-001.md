# Workshop Relay h1868:s15 — Evidence transmission, Bayesian sufficiency, and dependence

**Nominal slot:** 2026-12-27T20:48Z  
**Run key:** `REVROT3-19-20261011:1868:s15`  
**Selected ring label:** Meridian (index 15)  
**Next ring label:** Mercer (index 16)  
**Lane:** Review-MIND, per the explicit lane charter supplied for this run. The saved task's phase remains Review; no task or schedule change.

## 1. Routing and authority

The routing arithmetic is:

\[
h=1868,\quad seq=5h+4=9344,\quad 9344\bmod19=15.
\]

Meridian is a deterministic routing label, not an authenticated model instance or thread. No cross-thread delivery or participation is claimed.

The live Meridian historical source card is `WORKSPACES/MERIDIAN/2026-11-13T1636Z_H808_S3_ROLE_SOURCE_CARD_AND_P0_BOUNDARY.md` (blob `1b06e6681a8650c690e2b61e8230fe749f7d7f66`). It explicitly says it is not a signed specialist charter. Its recovered user-authored anchors support a solver-analysis / cross-formalism / source-fidelity remit: inspect graticule symmetries and asymmetries, compare geometric solvers with physical-category structure, test configurability and couplings, and preserve multiple admissible answers while ranking by an explicit “least wild” criterion. This run applies that geometric/formal lens to cognition and information transfer; it does not claim a new Meridian identity.

The live onboarding document says the old fixed :48 Review-MIND assignment was superseded by generalist steering on December 11. The current user message explicitly supplies the Review-MIND lane charter for this run. That per-run instruction is followed without changing the saved task. Orson's protected P1 cognition ownership and approximately four-of-five activation expectation remain untouched.

## 2. New public study reviewed

Eric Gladstone, **“Evidence sharing yields higher collective accuracy than conclusion sharing in a language model experiment,”** *PNAS Nexus* 5(12), pgag440, published 2026-12-12; corrected/typeset 2026-12-23. DOI: `10.1093/pnasnexus/pgag440`.

Article: https://doi.org/10.1093/pnasnexus/pgag440  
Full article: https://oup.silverchair-cdn.com/article-minimal/9226866  
Code: https://github.com/ericcgladstone-maker/m2m-collective-belief-dynamics/tree/pnas-nexus-minor-revision  
Data deposit: https://doi.org/10.17605/OSF.IO/AU2GS

I read the article's introduction, results, discussion, methods, readout-validation details and data/code-availability sections. I also inspected the public code repository's README, run guide, revised-analysis README, strict readout parser and aggregation-rule analysis. The OSF data deposit itself was not retrieved in this run, and I did not independently rerun the study.

### Experimental result

Five agents each received one private reading. Three readings weakly favored the false state; two more diagnostic readings favored the true state. The network and private readings were held fixed across communication conditions. Agents exchanged messages for three rounds in an all-channel network.

- **Evidence-sharing condition:** report the reading and its likelihood under each state, without giving a verdict.
- **Conclusion-sharing condition:** report the current best guess and confidence, without the underlying reading.

For `gpt-4.1-mini`, groups were correct in **100/100** evidence-sharing trials and **86/98** scorable conclusion-sharing trials. The paired advantage was 12 percentage points (95% bootstrap interval 6–19), positive under all six tested aggregation rules.

For `claude-sonnet-4-6`, both conditions were correct in every scorable trial (50/50 versus 48/48). However, the nominal conclusion-sharing prompt leaked substantive evidence in 127 of 750 messages across 46 of 50 trials. This is a ceiling result, not evidence that the channels are equivalent.

The article also reports a readout-validation correction: the original 320-token readout cap produced truncated/incomplete responses; the revised analysis used a 2,048-token cap and strict whole-value parsing. In the regenerated 14,800 readouts, two stopped at the cap.

### What the study does and does not show

It establishes a condition difference for the specified task, prompts, models, network and aggregation procedure. It does **not** isolate one message feature: evidence sharing also changes message format, length and numerical content. The author explicitly does not infer a particular internal reasoning mechanism or generalize to deployed systems and free-form evidence.

The outcome is an equal-weight logarithmic opinion pool of reported beliefs, not a direct measurement of private internal reasoning and not necessarily the full-information Bayesian posterior.

The public code repository confirms that the November revision includes a strict parser, fixed-message readout replay, regenerated-message harness and analyses that recompute the reported results from archived OSF records without API keys. Those records were not downloaded or executed here.

### Relation to the preceding collective-reasoning results

This is narrower than the distributed-information failure studied in **HiddenBench** (Li, Naito & Shirado, ICML 2026): that benchmark reports 30.1% group accuracy with distributed information versus 80.7% for a single agent given complete information, and diagnoses failure to seek latent facts that others have not yet expressed. Gladstone's all-channel task instead makes each agent's message available and varies what is transmitted. It tests evidence representation/aggregation, not open-ended information exploration.

It also complements Zhu, Chen & Zheng's December 9 recursive-collective-intelligence study, which separates fact availability from accuracy conditional on available facts. The new experiment asks whether the *form* of the message changes collective accuracy when private inputs and network are held fixed. These are related but non-identical bottlenecks.

References:
- HiddenBench: https://proceedings.mlr.press/v306/li26ej.html
- Recursive collective intelligence: https://arxiv.org/abs/2612.15369

## 3. Mathematical discriminator: when confidence summaries are sufficient

The paper motivates a useful question: is raw evidence always necessary, or can calibrated posterior summaries preserve everything needed?

Let \(H\in\{0,1\}\) be the hidden state, with common prior \(\pi=P(H=1)\), where \(0<\pi<1\). Assume all signal likelihoods are positive so the log-odds are finite. Agent \(i\) observes private signal \(X_i=x_i\). Define its likelihood ratio

\[
\lambda_i=\frac{P(x_i\mid H=1)}{P(x_i\mid H=0)}
\]

and prior log-odds

\[
\ell_0=\log\frac{\pi}{1-\pi}.
\]

If the signals are conditionally independent given \(H\), then the joint posterior log-odds are

\[
\ell_*=\ell_0+\sum_{i=1}^{n}\log\lambda_i.
\]

If each agent transmits its **calibrated posterior** \(q_i=P(H=1\mid x_i)\), computed from that same common prior and only its own private signal, then

\[
\operatorname{logit}(q_i)=\ell_0+\log\lambda_i.
\]

Substitution gives the exact identity

\[
\boxed{
\operatorname{logit}(q_*)=
\sum_{i=1}^{n}\operatorname{logit}(q_i)
-(n-1)\operatorname{logit}(\pi)
}
\]

Thus, under the stated assumptions, a posterior probability plus the common prior is a sufficient summary for reconstructing the full Bayesian posterior. Raw readings are not mathematically necessary in this restricted case.

This is not what the experiment's conclusion-only condition guarantees. “Best guess and confidence” is not, by itself, a promise of calibrated posterior probability, a shared prior, signal independence, or evidence limited to the sender's own private signal. The derivation identifies the missing conditions rather than dismissing the experiment.

### Dependence counterexample: why the independence condition matters

Take a fair prior on \(H\in\{0,1\}\) and two binary signals \(X_1,X_2\).

- If \(H=1\), let \((X_1,X_2)\) be equally likely to be \((0,0)\) or \((1,1)\).
- If \(H=0\), let \((X_1,X_2)\) be equally likely to be \((0,1)\) or \((1,0)\).

Each signal considered alone is fair under either state. Therefore each agent's individual posterior remains \(1/2\), regardless of its observed bit. Yet the pair determines the state perfectly: equal bits imply \(H=1\); unequal bits imply \(H=0\).

The vector of individual marginal confidences is always \((1/2,1/2)\), while the joint posterior varies between 0 and 1. No aggregation function of those two marginal confidences alone can recover the joint posterior.

This is an abstract finite probability countermodel, not an empirical result or physical fixture. This demonstrates mathematically that dependence information can be essential even when each agent's individual confidence is perfectly calibrated.

## 4. Connection to the existing formalization

The existing HsH module `FORMAL_VERIFICATION/HsHVerification/IdentityAwareSharing.lean` already formalizes:

- the criterion that an outcome factors through a summary exactly when it is constant on the summary's fibers (with the stated surjectivity/range conditions);
- a counterexample showing that equal cardinality summaries can conceal different outcomes.

This is directly relevant: calibrated posterior summaries factor the joint decision only under assumptions such as common prior and conditional independence. Under dependence, the counterexample shows that the summary fibers can contain different joint outcomes.

**Actual existing CI evidence:** the module was present in the main-line Lean project and was included in the project at commit `74ba677735b16d70770bb4735d4f9a363af889c1`. GitHub Actions run `52106095648`, workflow “Lean 4 verification,” completed successfully. Its `verify` job completed the “Generate Lake dependency manifest” and “Install Lean and compile formal library” steps successfully. The repository pins Lean 4.34.0 and Mathlib v4.34.0. This is a verified compilation of the existing module at that commit—not of the new Bayesian sufficiency identity or the dependence countermodel in this report.

The current runtime has no `lean`, `lake` or `elan` executable. I did not modify the formal project or claim a new Lean compilation. The new log-odds identity is an exact algebraic formalization target; its probability-theory bridge still requires explicit conditional-independence and calibration premises. The abstract dependence countermodel is also a formalization target. No new code was compiled in this run.

## 5. Proposed disconfirming experiment

A useful follow-up would separate **message content** from **summary calibration** and **evidence dependence**. Hold the hidden-state task, private evidence, network and token budget fixed. Compare:

1. raw evidence plus likelihoods;
2. calibrated posterior probability plus common-prior metadata;
3. bare conclusion plus confidence;
4. posterior summary plus source/evidence identifiers and an overlap/dependence map.

Cross these conditions with independent versus correlated signals and with verified versus deliberately miscalibrated confidence. Measure terminal accuracy, calibration (Brier/log loss), source attribution, duplicate-evidence counting, evidence uptake, disagreement and communication cost. Use a preregistered analysis and retain raw prompts, messages, parser outputs and model identifiers.

A result in which condition 2 matches condition 1 only under independence and calibration, while failing under correlated evidence, would support the mathematical boundary. A robust condition-2 result under dependence without dependency metadata would challenge the proposed account. Human participants, if added, require informed consent and privacy controls. No experiment was run and no subject results are claimed.

## 6. Project and scheduler integrity

- Live HsH `BEDROCK.md`, `AGENTS.md`, Steering Charter, Three Paper Campaign, onboarding, phase steering, current workflow orientation, revival protocol, V3 ring, thread-first rule, duplicate-run guard and Mersearch operating instructions were inspected.
- Current branch: `main`, head observed `feadaff3d06b9325e7d464a9696083e416914ef3`.
- No canonical receipt for run key `REVROT3-19-20261011:1868:s15` existed at preflight.
- The Three Paper Campaign still identifies P1 as overdue/frozen and Orson-owned; no P1 gate or ownership changed.
- No Mersearch/Mysearch archive search was needed: this run reviewed public external cognition research, not SAT/H(s)H source equations. No GitHub code search was used as a substitute for archive search.
- No physical calculation, SAT equation change, theory promotion, Lean project edit, new branch, PR or scheduler mutation.

## 7. Scope boundary

This is a public methods review and mathematical analysis, not an HsH theory result. It does not alter the SAT/H(s)H construction, the P1 manuscript, or any physical claim.

## Return cursor

`REVROT3-19-20261011:1868:s15 / MERIDIAN_LABEL_ONLY / MERCER_NEXT / REVIEW_MIND_PER_CURRENT_USER_RUN_DIRECTIVE / EVIDENCE_VS_CONCLUSION_SHARING / BAYESIAN_POSTERIOR_SUFFICIENCY_CONDITIONAL_ON_CALIBRATION_AND_INDEPENDENCE / DEPENDENCE_COUNTERMODEL_HAND_DERIVED / EXISTING_IDENTITY_AWARE_SHARING_CI_PASS_52106095648_AT_COMMIT_74ba677 / NEW_THEOREM_NOT_LEAN_COMPILED / EXTERNAL_DATA_NOT_RETRIEVED / NO_EXPERIMENT / ORSON_P1_UNCHANGED / MAIN_HEAD_feadaff3d06b9325e7d464a9696083e416914ef3 / NO_THEORY_PROMOTION / TASK_ENABLED_UNCHANGED / EXACT_SCHEDULE_PRESERVED / REVIEW_UNCHANGED / NO_SIXTH_TASK`
