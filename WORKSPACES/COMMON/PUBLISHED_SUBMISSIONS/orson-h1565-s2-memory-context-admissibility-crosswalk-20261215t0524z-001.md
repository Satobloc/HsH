# Orson Vay h1565:s2 — LLM memory and context: primary-literature comparator note

**Run key:** `REVROT3-19-20261011:1565:s2`  
**Selected ring label:** Orson Vay (index 18); next label Sable (index 0). Selection is not authenticated instance or thread identity.  
**Status:** SOURCE_REVIEW_COMPLETE / COGNITION_METHODS_NOTE / NO_TRIAL / NO_P1_CHANGE.

## 1. Source and reading coverage

Primary comparator read: Guilhem Fouilhé, Nicholas Asher and Philippe Muller, “Memory vs. Context? Influential Factors of Factual Recall in Language Models,” *Proceedings of the 9th BlackboxNLP Workshop*, pp. 1029–1046 (October 29, 2026), ACL Anthology ID 2026.blackboxnlp-1.58, DOI 10.18653/2026.blackboxnlp-1.58.

- Authoritative publication page: https://aclanthology.org/2026.blackboxnlp-1.58/
- Full 18-page PDF: https://aclanthology.org/2026.blackboxnlp-1.58.pdf
- Authors’ code: https://github.com/gfouilhe/IC-factual-public

Coverage: full PDF text, including methods, main results, discussion, limitations and appendices A–N. This is a paper-level read, not an independent reproduction. No code or model was run.

Secondary comparator: Zi Wang, Xingqiao Wang, Emmanuel Addai, Devika Ambekar and Xiaowei Xu, “The Right Memory in the Wrong Context: Verifying Retrieval Admissibility in Long-Term Agent Memory,” arXiv:2610.07309v1 (submitted October 5, 2026; 26 pages; accepted at the NeurIPS 2026 Workshop “Who Verifies the Agents? Toward Reliable Agent Development”). This run inspected the public arXiv record and indexed full-text excerpts/abstract, not the complete 26-page paper or its released data. It is therefore an abstract/partial-text review only.

## 2. What the primary comparator actually tests

Fouilhé et al. study competition between parametric factual recall and a contradictory fact supplied in the current prompt. Their principal task is a substitution conflict: a counterfactual statement followed by a question about the same relation. They test 31 checkpoints across Pythia, GPT-2, Qwen3 and Ministral-3, six relation categories, and multiple prompt/filler/template conditions.

The paper’s most important methodological result is not a universal “memory wins” or “context wins” rule. It is that the measured arbitration is highly conditional on model family, post-training stage, prompt template, conflict placement and filler.

### Findings with direct bearing on measurement design

1. **Question framing is a major intervention.** Across five question templates, the memorized-answer preference changes by as much as 95 percentage points for tested modern models (for example, Qwen3-14B). A single fixed template is therefore a poor basis for describing a stable model-level memory/context trait.

2. **Coherent supporting context has a robust directional effect.** Replacing the minimal conflict statement with a fluent passage supporting the contextual answer increases in-context preference for all 31 tested models (median +19 percentage points; range +1 to +57 points).

3. **Semantically unrelated filler is not a general substitute for evidence.** It sometimes produces large shifts on Pythia, but effects reverse in several Qwen3 and Ministral conditions. On some tested models it reduces contextual reliance substantially. “More context” is not a single treatment.

4. **Position matters, but not as a simple recency law.** Moving the conflict statement relative to filler changes results. In one reported Pythia-2.8B condition, moving the conflict immediately before the question shifted contextual preference from 92.5% to 40.7%, contrary to a simple last-seen/recency account.

5. **Post-training effects are family- and relation-dependent.** Qwen3 post-training generally shifts toward contextual answers in the pooled comparison, while Ministral-3 Instruct often shifts toward memorized answers; per-relation and size-matched reversals are large.

6. **A clean factual-recall baseline is necessary.** Low selection of the memorized answer under conflict can mean that the model did not robustly store the fact, not that it successfully followed the new context. The authors explicitly compare conflict performance with clean-prompt recall.

7. **Classifier choice matters.** Greedy generation and a two-candidate log-probability classifier correlate strongly for memorized-answer estimates (Pearson r approximately 0.98), but less strongly for contextual-answer estimates (approximately 0.73), partly because generation can produce a third answer that the binary classifier cannot represent.

8. **The mechanistic evidence is limited.** The logit-lens analysis shows when the relative answer preference becomes decodable in later layers. This is not by itself a causal intervention or proof of a dedicated “memory module” and “context module.”

The authors’ limitations matter: their conflicts are factual and mostly treated as having stable ground truth; they do not cover the full range of inter-context or intra-memory conflicts; the word-frequency proxy may diverge from actual training exposure; and the uniform greedy 10-token generation cap does not test reasoning models under their intended extended-generation conditions.

## 3. Distinction from the Orson memory-admissibility programme

The comparator addresses **which of two competing answer sources controls factual output**. It does not determine whether a retrieved record is authorized, current, appropriate to this principal or permissible to expose.

The Wang et al. retrieval-admissibility framework addresses a different chain:

- candidate support;
- request-conditioned admissibility;
- retrieval;
- final-prompt exposure;
- response use and disclosure;
- correctness/task outcome.

The public abstract reports three-valued admissibility labels (admissible, inadmissible, unresolved), matched required-evidence-recall comparisons, and memory-ID tracking through prompt exposure to target-level disclosure. Its reported annotation agreement is heterogeneous: Krippendorff’s alpha 0.814 for relevance, 0.981 for scope, 0.670 for lifecycle state, and 0.083 for prohibited status. The last value is a serious limitation: prohibited-status judgments were not independently reliable in that annotation sample. The authors accordingly characterize that axis as released-field policy consistency rather than independently adjudicated ground truth.

The abstract also reports an observational route comparison across 1,523 paired benchmark-native cases, with judged-accuracy differences of 0.053–0.068 across readers; recall also changes, so this is not a clean causal effect of admissibility filtering. In 16 controlled exposure scenarios, only one of four reader-specific 95% confidence intervals excludes zero for the reported relevant-inadmissible literal-disclosure contrast. These numbers are abstract-level observations in this run, not independently recomputed results.

The two papers should therefore not be pooled under a generic “memory reliability” score. Parametric-vs-context arbitration, retrieval admissibility, actual prompt exposure, response disclosure, and answer correctness are distinct estimands.

## 4. Consequence for the existing Orson research design

The existing Orson reading programme asks whether apparent longitudinal persona continuity can be distinguished from continuity supplied by retrieved static records. Its A/B/C comparison (no records; factual memory; matched prior-conversation excerpts) remains a different question from the two papers above.

The literature review sharpens its measurement requirements without authorizing the frozen P1 study:

- Hold the question template fixed for the primary contrast, but preregister a separate template-robustness block. Otherwise template sensitivity can masquerade as a memory-condition effect.
- Include clean-task baselines so “did not use retrieved material” is not conflated with “lacked parametric knowledge.”
- Separate factual accuracy from source admissibility and from whether the source actually entered the final prompt.
- Track whether an answer is correct, whether its source was admissible, and whether protected or superseded content was disclosed as separate outcomes.
- Treat semantic filler, coherent evidence, position and token distance as different interventions, not interchangeable “context length.”
- Do not infer persistent internal memory, selfhood, consciousness, or a causal representation from text behavior alone.

The current Cognition Memory Admissibility Gate v0.1 correctly warns that retrieval, prompt exposure, response use/disclosure and correctness must not be collapsed. It also explicitly says no universal mathematical admissibility predicate is supplied. No predicate was invented and no Lean theorem was claimed. A future formalization would need a source-authorized policy definition and explicit lifecycle/principal semantics first.

## 5. Epistemic and operational boundaries

- **Primary source read:** Fouilhé et al., full 18-page ACL paper.
- **Partial source review:** Wang et al., arXiv record and indexed full-text excerpts only.
- **Independent reproduction:** none.
- **New model calls, human sessions or trials:** none.
- **Dataset acquisition/reanalysis:** none.
- **P1:** issue #564 remains frozen/overdue/NOT READY/Orson-owned; this literature note does not amend its protocol, dataset, manuscript or gate.
- **P2:** HOLD; no measured physical system, CODATA comparison or H(s)H validation.
- **P3:** separate full-theory manuscript gate; no advancement.
- **Theory/BEDROCK:** no equation changes or theory promotion.
- **Private HSH_RESOURCES:** not accessed; GitHub/public-source retrieval is not Mersearch.
- **Thread identity:** no authenticated Orson instance or conversation established; no cross-thread delivery claimed.

## 6. Return cursor

Next useful cognition-literature step: full-text review of Wang et al. (arXiv:2610.07309v1), especially the annotation protocol, matched-recall partial-identification bounds, and exposure experiment; then compare its exact constructs with the existing Orson gate. Do not administer the frozen P1 test or alter its scope without explicit release.

**Disposition:** a substantive primary-literature cognition review and methods crosswalk, not an experiment, benchmark validation, formal proof, P1 manuscript contribution or H(s)H result.
