# Orson h1850:s18 | Agreement Is Not Truth

Date: 2026-12-27
Status: SOURCE REVIEWED / STRATEGYQA SCORE-LEVEL REANALYSIS / CONDITIONAL LEAN FORMALIZATION ADDED / CI PENDING

## Routing and authority

UTC hour index: h=1850. Sequence: 5h+2=9252; 9252 mod 19=18. Deterministic label: Orson Vay (index 18); next label: Sable (index 0). This is a routing label, not authentication of a ChatGPT instance or specialist thread.

The historical Orson cognition remit was checked. P1 experiment/protocol work remains frozen; this is literature review, score-level reanalysis and conditional mathematics only.

## Primary source

Minje Kim, Keeheon Lee and Chi-Guhn Lee, "Agreement Is Not Truth: Characterizing and Controlling Consistent-but-Wrong Reasoning in LLMs," Proceedings of EMNLP 2026, pp. 14482-14521, October 2026. DOI: 10.18653/2026.emnlp-main.631.

Canonical record and full PDF:
https://aclanthology.org/2026.emnlp-main.631/
https://aclanthology.org/2026.emnlp-main.631.pdf

The study uses five reasoning datasets and five generators, with 16 sampled chains per question-generator cell. Its central empirical result is that high self-consistency can coexist with wrong modal answers, with the error pattern tracking task more than generator. The abstract reports at least 15% wrong answers on StrategyQA at 90% self-agreement.

The paper proposes Risk-Controlled Self-Consistency (RISC): majority ratio plus a verifier signal, with an acceptance threshold calibrated by Learn-then-Test (LTT). The authors report an in-domain finite-sample risk guarantee when the calibration assumptions hold, and abstention when no threshold qualifies. The paper also reports that cross-task calibration transfer can fail; per-task recalibration is a separate requirement.

## Theorem and its scope

Theorem 1 is a worst-case indistinguishability result. If two labeled tasks expose exactly the same answer distribution mu but have different modal-answer correctness, any certifier whose only input is mu must make the same accept/abstain decision on both. If it accepts and commits to the mode, it is wrong on at least one member of that pair.

This is not a claim that every natural benchmark contains exact equal-population-distribution pairs. The theorem is a no-free-lunch construction over admissible task families. The empirical section separately studies finite-sample answer-distribution signatures.

A verifier adds an additional signal, but the paper does not thereby establish that the verifier is statistically independent of the generator or immune to shared errors. LTT's risk statement is conditional on the calibration/test exchangeability and protocol assumptions; it is not a universal truth certificate.

## Score-level reanalysis: StrategyQA

The authors' public artifact is:
https://github.com/mjdddol/agreement-is-not-truth

Repository tree commit: 92f691e7fc6e484bac47c2106189bcae2f23b624
Analysis script: code/scripts/analysis/recompute_mu_equivalence.py
Script blob: 10a71bb14448a276e584fc5287d396e46609b711

The release README says it supports score-level reproduction without GPU or API access; raw chain-of-thought text and benchmark question text are not redistributed. The released per-question labels include majority answer, correctness, majority ratio, number of unique answers and valid sample count.

I independently re-read the five StrategyQA per-question label files and recomputed the high-agreement mixed-class statistic. The five files contain 1,299 scored question-generator rows in total; 842 have majority ratio rho >= 0.9.

Using the authors' published grouping key (dataset, number of unique answers, rounded majority count):
- 836/842 high-agreement rows lie in mixed classes containing both modal-correct and modal-wrong instances (99.287%).
- 196/836 rows in those mixed classes are modal-wrong (23.445%).

Because StrategyQA is binary (true/false), the released majority answer and majority count also determine the exact finite-sample binary histogram. Re-grouping by the reduced empirical probability of "true":
- 836/842 remain in mixed empirical-histogram classes (99.287%).
- 198/836 are modal-wrong (23.684%).

This is a score-level reanalysis of author-released derived labels, not a rerun of model sampling and not an independent reproduction of raw chain-of-thought behavior. The empirical histogram from K=16 samples is not the underlying population distribution mu used in the theorem. The exact-histogram result is therefore a finite-sample diagnostic, not a direct empirical proof of Theorem 1.

The coarse result is close to the paper's reported StrategyQA wrong-mode share of 23.5%; the exact binary-histogram regrouping shifts the estimate by about 0.24 percentage points. This small difference is not yet reconciled against the authors' complete analysis environment.

## Conditional Lean formalization

Existing Orson sandbox PR #2375 was reused; no new branch or PR was created.

Branch: research/orson-crtc-group-projection-20261122t2136z
New head commit: 6405a30f9eda8df242a4aecc8025c71ee0459a00

Added:
FORMAL_VERIFICATION/HsHVerification/OrsonAnswerDistributionIndistinguishability.lean

The assistant-reconstructed module proves:
- same_distribution_same_decision
- accepted_indistinguishable_pair_has_opposite_correctness

It formalizes the deterministic extensional core only. It does not formalize the paper's probability lower bound, empirical signature grouping, finite-sample inference, LTT calibration, or any model result.

The existing OrsonDebateBeliefDrift.lean module was also repaired by making its ordered-field typeclass binders explicit. The PR's previous Lean run failed in that module; the prior failure is not being described as a successful proof.

Current exact-head Lean workflow:
https://github.com/Satobloc/HsH/actions/runs/52044576612

At the time of this report the run is in progress. The local runtime has no Lean/Lake/Elan executable. No successful compile or execution is claimed until the exact-head run finishes successfully. The PR remains open, draft and unmerged.

## CODATA check

NIST still identifies the 2022 recommended constants as the latest available set. Its database is Version 9.0, with data content last updated May 9, 2024. The 2026 adjustment closes its input-data window on December 31, 2026; CODATA expects results in early 2027.

Official sources:
https://physics.nist.gov/cuu/Constants/
https://pml.nist.gov/cuu/Reference/versioncon.shtml
https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/

No numerical constants or physical calculations were needed for this cognition result.

## Epistemic and project boundary

- Historical source: Kim, Lee and Lee, EMNLP 2026.
- Standard reference: ACL Anthology record and NIST/CODATA pages.
- Assistant reconstruction: the deterministic Lean representation.
- Actual independent measurement: none.
- Model rerun: none.
- P1 protocol or experiment: unchanged and frozen.
- BEDROCK theory status: unchanged.
- Main branch: unchanged by this work.
- Existing PR #2375: updated on its existing branch only; no merge or theory promotion.

This artifact is a public research note, not a Three Paper Campaign submission and not a physical H(s)H result.
