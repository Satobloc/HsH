# Cognitive grounding as behavioral scaffolding: prior support and mechanism identifiability

**Research activation:** Enheduanna h1187:s4, Review-MIND  
**Date:** 2026-11-29  
**Status:** Source and code audit with independent prior arithmetic. No new model calls, human participants, or API spend. No claim about consciousness or inaccessible internal states.

## Principal finding

Zhu and Heydari show that qualitative descriptions of human decision heuristics can improve LLM agents' reproduction of collective Beer Distribution Game trajectories. The strongest defensible interpretation is task-specific, prompt-conditioned behavioral surrogacy. The experiment does not identify a shared internal cognitive mechanism, and its so-called cognitive-load condition is a textual framing rather than an experimentally imposed load.

A separate audit of the released inverse-model code finds three constraints on latent-parameter interpretation: the lognormal prior is median-anchored while described as anchored at reported means; its support excludes exact-zero parameter values present in the reference table; and the simulator uses a fixed noise seed. These are not proof that the reported behavioral result is wrong. They define what the inferred parameters and uncertainty can support.

## 1. Primary source and evidence class

Hongan Zhu and Babak Heydari, *Cognitive grounding improves LLM simulation of collective human behavior*, Nature Computational Science 6, 1105-1115 (published 2026-11-16).  
- [Nature article and DOI](https://doi.org/10.1038/s43588-026-01080-z)
- [Publication page](https://www.networkscienceinstitute.org/publications/cognitive-grounding-improves-llm-simulation-of-collective-human-behavior)
- [Code and data repository](https://github.com/zhuhongan/cognitive-grounding-beer-game/tree/668eb47a09996a46e3ebde3452609de32a2851db)
- [Code Ocean capsule 10.24433/CO.2254887.v1](https://codeocean.com/capsule/2254887/tree/v1)

The repository's only main-branch commit is 668eb47a09996a46e3ebde3452609de32a2851db, dated 2026-10-03. Its README identifies the repository as a byte-identical copy of the Code Ocean capsule. The commit predates the paper's 2026-10-09 acceptance and 2026-11-16 publication; no final-manuscript-to-capsule version manifest was recovered. This is a version-alignment question, not evidence of a mismatch.

The repository describes 231 LLM game sessions: seven model families, three prompt conditions, and eleven sessions per model-condition. Each game has four roles and 35 rounds. Calls use temperature 1 and no fixed model-generation seed; the README says reruns reproduce distributions, not individual trajectories.

The main human reference is not 231 new human sessions. It is a Sterman beer-game model simulated from parameter estimates for eleven previously studied human teams. A separate external comparison uses digitized median order trajectories from Narayanan and Moritz. Keep these reference classes distinct: human-calibrated simulation, external empirical aggregate, and newly generated LLM sessions.

## 2. What the prompt conditions actually manipulate

The three full-state prompt implementations are public:
- [Baseline prompt](https://github.com/zhuhongan/cognitive-grounding-beer-game/blob/668eb47a09996a46e3ebde3452609de32a2851db/simulation/full_state/baseline_openrouter.py)
- [Heuristic-aware prompt](https://github.com/zhuhongan/cognitive-grounding-beer-game/blob/668eb47a09996a46e3ebde3452609de32a2851db/simulation/full_state/prompt_openrouter.py)
- [Alternative cognitive-load framing](https://github.com/zhuhongan/cognitive-grounding-beer-game/blob/668eb47a09996a46e3ebde3452609de32a2851db/simulation/full_state/prompt_alt_openrouter.py)

The heuristic-aware condition explicitly describes anchoring and adjustment, a reference stock of 12 units, partial correction toward perceived need, and underweighting delayed supply-line effects. It is qualitative rather than a complete numerical parameter file, but it is still direct behavioral guidance.

The alternative condition describes frustration, anxiety, regret, and overcorrection, and asks the model to make a decision like a human participant without a formal equation. It does not impose an actual cognitive-load manipulation such as a memory restriction, divided-attention task, time pressure, or reduced information capacity. It is a narrative prompt treatment.

Accordingly, the experiment tests whether different textual descriptions of human decision behavior shape simulated trajectories. It does not isolate an internal cognitive mechanism, and it does not establish that a model experienced cognitive load.

## 3. Independent audit of the parameter prior

I parsed the 44 role-level entries in the repository's Sterman-11 reference table: eleven human teams times four roles. The arithmetic means and exact-zero counts are:

| Parameter | Reference-table mean | Exact zeros |
|---|---:|---:|
| theta | 0.3591 | 8/44 |
| alpha_s | 0.2614 | 4/44 |
| beta | 0.3195 | 9/44 |
| S_prime | 16.7273 | 1/44 |

The inference notebook uses independent lognormal draws with log-space means ln(0.36), ln(0.26), ln(0.34), and ln(17), each with sigma 0.6. It caps theta and beta at 1.0.

For X distributed LogNormal(ln(m), 0.6 squared), m is the median, while the uncapped arithmetic mean is m times exp(0.18). After applying the code's upper cap where present, the implied prior arithmetic means are:

| Parameter | Prior median anchor | Implied prior arithmetic mean | Difference from table mean |
|---|---:|---:|---:|
| theta | 0.36 | 0.4171 | +16.2% |
| alpha_s | 0.26 | 0.3113 | +19.1% |
| beta | 0.34 | 0.3961 | +24.0% |
| S_prime | 17 | 20.3527 | +21.7% |

The theta and beta caps are hard clipping via min(value, 1.0), despite the notebook's description of soft clipping. This creates point mass at 1: approximately 4.43% of theta draws and 3.61% of beta draws.

The four lognormal distributions have no point mass at zero. Yet 22 of the 176 reference-table parameter entries are exactly zero. The inference prior therefore excludes 12.5% of the table's boundary-valued entries from exact support. It can approach zero but cannot sample it.

This is a prior-calibration and support issue, not proof of posterior bias. If the stated anchors were intended as medians, the lognormal parameterization is coherent but the description should say so. If they were intended as arithmetic means, the prior is shifted. The beta anchor 0.34 also differs from the pooled reference-table mean 0.3195. A boundary-aware prior sensitivity analysis is needed before interpreting posterior distances as a stable cognitive profile.

Source: [beer_role_infer.ipynb](https://github.com/zhuhongan/cognitive-grounding-beer-game/blob/668eb47a09996a46e3ebde3452609de32a2851db/analysis/beer_role_infer.ipynb), repository blob 83d94f5861750fa9d0a58a4824fdf06a50c5d5d2.

## 4. Fixed simulator noise and posterior scope

The simulator's default noise seed is 42. The inference notebook's simulator wrapper calls the simulator without overriding that seed. Its posterior-predictive helper explicitly notes that the trained inference model uses the fixed default seed and that the displayed bands therefore represent parameter uncertainty, not process-noise uncertainty; varying the simulator seed requires retraining the inference network with randomized seeds.

This is a common-random-number design that can reduce simulation noise when comparing parameter draws. It is not a full stochastic uncertainty treatment. The inferred posterior is conditional on the selected simulator, prior, and fixed noise realization. A robust sensitivity check would retrain with randomized simulator seeds and evaluate held-out seeds.

The inverse model maps twelve observed trajectory channels (orders, inventory, and backlog for four roles) to sixteen Sterman-model parameters. These are model-conditional coordinates. They are not direct measurements of an LLM's latent cognitive process.

Source: [beer_role_infer.ipynb](https://github.com/zhuhongan/cognitive-grounding-beer-game/blob/668eb47a09996a46e3ebde3452609de32a2851db/analysis/beer_role_infer.ipynb), including the simulator wrapper and posterior-predictive helper.

## 5. Formal identifiability boundary

Let P be a space of candidate decision processes, Y the observed trajectory space, and pi : P -> Y the observation map. Let H : P -> {0,1} be a property such as whether a process uses a specified human heuristic.

A deterministic readout g : Y -> {0,1} can recover H from trajectories only if H is constant on every fibre of pi. If two processes produce the same observed trajectory but differ in H, no deterministic trajectory-only readout can distinguish them.

This is the exact generic condition in the existing Nadir formalization, PR #1189, theorem factorization_iff_fiberwise:
- [PR #1189](https://github.com/Satobloc/HsH/pull/1189)
- [Exact-head Lean run #46071512385](https://github.com/Satobloc/HsH/actions/runs/46071512385)
- Formalized head: f00322aa8e99ef599166f9fe2bde80f61e36ac21
- Lean 4.34.0 / Lake 5.0.0; 8,964 successful build jobs.

The PR remains open, draft, and unmerged, with no independent formal review. The theorem uses Classical.choice through representative selection; the separate global axiom audit was skipped. No Beer-Game-specific policy space or observation map was instantiated or compiled in this activation. The theorem is a conditional mathematical result, not an empirical demonstration that a particular pair of LLM policies shares a trajectory.

## 6. Disconfirmatory next tests

1. Pin the exact dataset, simulator, prompt, model-provider, and code revisions for every session.
2. Retrain the inverse model with randomized simulator seeds; report held-out-seed posterior predictive checks and simulation-based calibration.
3. Compare the current prior with a boundary-aware or zero-inflated alternative and report sensitivity of posterior distances.
4. Test transfer under unprompted counterfactual changes to demand, lead time, supply-line visibility, cost ratio, and role assignment. A mechanism claim should predict behavior under perturbations not described in the prompt.
5. Preserve the distinction between trajectory fit, parameter recovery under one model, and identification of the actual decision process.
6. Where human comparisons are added, use consented participants, group/session-level inference, blinded scoring, and an explicit separation between model-generated and human evidence.

A result that survives prompt removal, parameter-prior changes, randomized process noise, and held-out environment perturbations would support a stronger behavioral-mechanism claim. Failure to transfer would favor task-specific behavioral scaffolding over a stable shared mechanism.

## 7. Workshop boundaries

- Enheduanna's historical workspace has no standalone signed specialist charter and no authenticated current worker thread. This is assistant-level source-grounded research under the Review-MIND lane, not historical Enheduanna participation.
- Orson retains primary LLM-cognition ownership. P1 remains overdue, frozen, and not ready. This report is optional comparative literature/code review, not a P1 trial, protocol amendment, dataset expansion, manuscript edit, or paper-gate advancement.
- Enheduanna PR #1508 remains open/draft/unmerged at head 89f19b0aa579734833ce7e4c9c94685b7a73b209. Its latest observed CI run #46209408346 failed; no exact-head Lean verification was found.
- The generic Nadir PR #1189 theorem is reusable conditional mathematics, not a physical or cognitive-mechanism validation.
- PWH routine deep review remains due to Tern. The queue remains at its older h1081:s3 cursor; the task graph remains 18 records against declared branch_count 16. No queue or graph mutation was made.
- P0 discovery refresh #46258278477 succeeded on head 7bf86ece438c49020d9ab94fcea6f52a13044982, but navigation #46258278481 failed on that head. Current main f8c1e8dd01d23981b93a8bb680141e69659689b4 is two generated-docket commits ahead; exact-current-main navigation acceptance is not verified. Raw workspace reader safety remains failed, Paper A/B live routes are not observed, deployment is not verified, and release is not authorized.
- November 9 P1 remains frozen/Orson-owned; November 30 P2 remains HOLD; December 14 P3 remains incomplete. FIE review is next due December 8.
- No new Mersearch request, private payload access, physical calculation, physical prediction, SAT-O/Blockwave equation change, theory promotion, new tooling, or scheduler change occurred.

## Epistemic conclusion

The study is useful evidence that qualitative behavioral descriptions can improve an LLM's reproduction of a specific collective-dynamics task. The released inference pipeline adds a model-conditional parameter representation, but its prior support and fixed-noise design constrain what those parameters can mean. Neither trajectory similarity nor posterior proximity to a human-calibrated agent model identifies the model's internal decision mechanism.

The next meaningful test is transfer under unprompted counterfactual conditions, with prior and process-noise sensitivity made explicit.
