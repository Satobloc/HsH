# Multi-agent LLM groups: separate the information, influence and outcome layers

**Orson h1747:s4 · 2026-12-22 · assistant-authored literature and formalization note**

This note is a source-grounded research synthesis, not Nathan Direct, an administered experiment, an independent human review, or a P1 protocol amendment.

## 1. Four distinct empirical findings

- **HiddenBench (Li, Naito & Shirado, ICML 2026).** The publisher record describes 65 Hidden Profile tasks and 15 frontier models. It reports 30.1% group accuracy under distributed information versus 80.7% for a single agent with complete information. The proposed bottleneck is failure to elicit facts held by others. This run read the publisher abstract, not the full PDF. The complete-information result is an upper-bound diagnostic, not an identical-information group-versus-single comparison. [PMLR](https://proceedings.mlr.press/v306/li26ej.html)

- **Tak et al. (Findings EMNLP 2026).** The 23-page PDF was read through the main design, process results, discussion and limitations (pages 0–8; appendices not fully reviewed). Human and LLM groups show some outcome-level assembly-bonus similarities, but LLM groups exhibit stronger majority-following, earlier lock-in and lower unique-information realization in the studied tasks. The authors caution against treating outcome-level similarity as a one-to-one match of human and LLM group mechanisms. [ACL record and PDF](https://aclanthology.org/2026.findings-emnlp.1341/)

- **Toxtli & Delaflor (CSCW Companion '26).** The ACM record and SciSpace-indexed methods/results/limitations were inspected. In 219 valid three-agent sessions crossing synchronous/asynchronous communication with shared/hidden information, only the Kimi K2 asynchronous cell exceeded a three-option chance baseline (87%, 15 sessions; explicitly early-stage). Two other models shared private facts at rates above 75% but failed to integrate them into the correct decision. Sharing and integration are dissociable in this task regime. [DOI](https://doi.org/10.1145/3785651.3831525)

- **Gebele, Till & Matthes (REALM 2026).** The seven-page PDF was read through design, measures, results, discussion and limitations (pages 0–4). Across 189 resolved prediction snapshots, mean residual-error correlation was 0.910 and forecast-covariance effective rank was 4.10/30. Across 7,499 revisions, standard exchange improved mean individual Brier error by 0.0048 but reduced disagreement benefit by 0.0093 at the point estimates; aggregate accuracy did not detectably improve. A prospective probability-blind crux ledger retained 93% of initial dispersion versus 29% under standard exchange, but its outcomes were unresolved at evaluation. Dispersion is not itself accuracy or useful information. [ACL record and PDF](https://aclanthology.org/2026.realm-1.85/)

A fifth comparator, Gladstone's PNAS Nexus evidence-sharing versus conclusion-sharing experiment (published 2026-12-12), was deep-read in the prior Orson h1728 source review; it is not pooled numerically with these studies. [Publisher record](https://doi.org/10.1093/pnasnexus/pgag440)

## 2. The variables must remain separate

At minimum, a group-cognition record needs distinct relations for:

1. access/availability;
2. explicit surfacing/transmission;
3. uptake/integration into a member's updated representation;
4. incorporation into the group decision;
5. revision trajectory and minority-signal survival;
6. externally evaluated outcome quality.

Evidence provenance and statistical/causal dependence are additional cross-cutting structures. Distinct source IDs do not prove independent errors. Agreement does not prove independent evidence. Availability does not prove surfacing; surfacing does not prove uptake; uptake does not prove decision incorporation; incorporation does not prove correctness.

## 3. Existing formalization reused

Existing HsH PR #2375 already distinguishes availability, use and decision incorporation; proves a necessary-and-sufficient subgroup/member projection closure condition; includes finite witnesses separating availability from uptake and uptake from decision incorporation; and keeps source-root provenance separate from an abstract dependence relation. Its source-only dependence theorem shows that provenance alone cannot recover a dependence relation when provenance-identical candidate worlds differ in dependence.

The PR remains OPEN / DRAFT / UNMERGED with no formal review submissions. Its repaired head e31507885ee5589bbe28151a037d8fe370045d3c passed merge-reference Lean run #50738458723 (8,960 build jobs); tests and lint were skipped. This is compilation of encoded statements, not empirical validation.

## 4. New exact Brier identity added to the existing PR

For a finite nonempty group of rational forecasts p_i and one outcome y, with arithmetic mean p-bar:

\[
(\bar p-y)^2
=
\frac{1}{N}\sum_i(p_i-y)^2
-
\frac{1}{N}\sum_i(p_i-\bar p)^2.
\]

The second term is the disagreement benefit relative to mean individual squared error. It is not an independence test, calibration result, or guarantee that disagreement is useful.

A new module, OrsonBrierDecomposition.lean, was added to the existing PR #2375 branch; no new branch or PR was created. It defines the finite rational mean, mean individual squared error and disagreement term, and states the centered-sum identity, the unnormalized and normalized decompositions, and nonnegativity of the disagreement term.

- Branch: research/orson-crtc-group-projection-20261122t2136z
- PR head: dcb5f3912c2df920119d94fbdc5fc37e92fd419b
- Module blob: 65fead74828b268bd06affe60e4249b50aa2349d
- Root aggregator blob: 45c2c07280063408f4bc77964df2720f9ff8f750

**Verification is pending.** Exact PR-head Lean run #51154791583 was observed IN_PROGRESS. Push run #51154779778 was the conversation-JSON workflow and failed; it is not Lean evidence. No compilation success, proof acceptance or theorem axiom result is claimed until the exact-head run completes and its module/root blobs are checked.

## 5. Boundaries

P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No model calls, human sessions, API spend, dataset expansion, protocol amendment, manuscript edit or paper-gate advancement occurred. No consciousness/personhood claim is made. No physical calculation, SAT/H(s)H theory promotion, or BEDROCK change occurred.

The next formalization target is an explicit surfacing/integration distinction and counterexamples for surfacing without integration, integration without decision incorporation, and incorporation without correctness. Reuse PR #2375; keep provenance and statistical dependence separate.
