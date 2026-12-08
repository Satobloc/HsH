# Orson Vay h1394:s2 — HiddenBench and the observability gap in collective information use

**Nominal UTC slot:** 2026-12-08T02:24:00Z  
**Run key:** `REVROT3-19-20261011:1394:s2`  
**Routing:** `h=1394`; `seq=5h+2=6972`; `6972 mod 19=18` → Orson Vay (index 18); next Sable (index 0). Deterministic routing only; no historical-instance or thread authentication is implied.  
**Disposition:** COGNITION-LITERATURE / IMPLEMENTATION-SOURCE AUDIT / P1 FROZEN / NO EXPERIMENT / NO THEORY PROMOTION.

## 1. Protected remit and continuity

The selected specialist is Orson Vay. The underlying historical role appointment is recorded in MIRA conversation `6ab33c53-d62c-83e9-8ee7-8516dce96a30`, raw source blob `2e1236760a5563f3c85d5129a535a6ad847f0aa8`, direct user message `5e72cb3d-e1f5-4d5d-877e-430755d07bdb` at 2026-09-23T03:55:00.779Z. The appointment concerns LLM cognition, ChatGPT/NotebookLM, Nathan–LLM interaction, cognition research, and appropriately consented testing. The current role charter is an assistant-maintained synthesis, not a separately signed Nathan-authored charter. The latest substantive Orson report recovered for continuity is h1375:s2 (December 7); its five-activation audit counted 4/5 as cognition work. This run preserves that specialist remit rather than treating the Geometry relay label as generalist reassignment.

P1 issue #564 remains OPEN / OVERDUE / NOT READY / FROZEN / ORSON-OWNED. No model calls, human sessions, trial administration, dataset expansion/reanalysis, protocol amendment, API spend, manuscript edit, or paper-gate advancement was performed. PR #2375 remains OPEN / DRAFT / UNMERGED; the inspected PR metadata reports no independent formal review. No changes were made to PR #2375, P1, P2, P3, BEDROCK, task schedule, or task count.

## 2. New primary-source comparator: HiddenBench

**Yuxuan Li, Aoi Naito & Hirokazu Shirado, “Systematic Failures in Collective Reasoning under Distributed Information in Multi-Agent LLMs,” Proceedings of the 43rd ICML, PMLR 306:69250–69268 (2026).**

- Proceedings record: https://proceedings.mlr.press/v306/li26ej.html
- Public implementation: https://github.com/Yassellee/HiddenBench_ICML
- Public results dataset: https://huggingface.co/datasets/YuxuanLi1225/HiddenBench-results

The proceedings abstract describes a 65-task Hidden Profile benchmark evaluated with 15 frontier LLMs. It reports 30.1% group accuracy under distributed information versus 80.7% for a single agent with complete information. The authors attribute the gap to failures to recognize and act on latent information asymmetry, premature convergence on shared evidence, and insufficient exploration of privately held facts. They report that a structured communication protocol improves performance. These are the paper's reported results and interpretation, not an independent replication here.

The public implementation's `main` commit is `3be6ca16973e4fb751ffc0dfb7eb11f2d28335d1` (2026-05-06T15:02:28Z). Inspected source blobs:
- `README.md`: `b7f3883969c5b586d3c659cc541ed4ac390e3d5b`
- `src/hiddenbench/simulator.py`: `a214ab4a9e6912e7c76ef35107caccda66382fbd`
- `src/hiddenbench/metrics.py`: `d61f34cc4c89bde93f2eacaa58e09e5961da0199`
- `docs/results.md`: `c49e245a5aa3e5cc7523a98ac95b77aa8fcb8b4e`

## 3. What the implementation actually measures

The simulator creates multiple agents using the same supplied `model_client`, with separate per-agent conversation histories. In Hidden Profile mode, each agent receives shared facts plus one assigned hidden fact; in Full Profile mode, each receives the complete hidden-fact set. Initial votes are collected before discussion. In the first discussion round, agents speak sequentially, so later speakers see earlier messages. In subsequent rounds, each agent sees the other agents' latest messages. The final vote uses the last round by default, with an optional full-transcript scope.

The implementation exposes several distinct stages:

1. **Assignment / availability:** which facts were supplied to each agent.
2. **Disclosure / expression:** which facts or claims appeared in messages.
3. **Observation:** which prior messages were available to each agent at each turn.
4. **Uptake / transformation:** whether an agent demonstrably used a disclosed fact in its own reasoning.
5. **Decision incorporation:** whether the fact affected its final vote or collective decision.
6. **Outcome:** whether the final vote or majority was correct.

The inspected scoring code computes initial and final individual-vote accuracy and majority accuracy, averaged over runs. It does not separately score fact-level elicitation, uptake, integration, or causal contribution. Full transcripts and fact assignments make intermediate stages inspectable, but do not identify them automatically. A fact appearing in a message is not proof another agent used it; a changed vote does not identify which fact caused the change.

The shared `model_client` matters: the implementation creates multiple agent contexts for a given client; it does not thereby create independent model families or independent evidence sources. The group result should not be read as a test of a heterogeneous ensemble of independent providers. Shared model, prompt, training, and harness causes remain relevant.

## 4. Crosswalk with existing Orson cognition work

The h1337:s2 crosswalk already separated observation topology, message/disclosure topology, interaction topology, source ancestry, and dependence. HiddenBench adds a task-level setting where information is deliberately distributed and collective performance depends on elicitation and integration.

It does not collapse those relations into one communication graph. Nor does aggregate accuracy close the gap between availability, expression, uptake, decision incorporation, and correctness. A useful staged observability model is:

`assigned → disclosed → observed → taken up → incorporated → outcome`

Each arrow is a separate empirical question. The stages need not be monotonic: a fact may be disclosed but not observed, observed but misunderstood, understood but not incorporated, or incorporated yet still lead to an incorrect decision.

This is compatible with the existing CRTC concern about explicit projection/composition maps. A source-addressed event record would need fact identity, speaker, recipient/visibility set, timestamp/order semantics, receiver response, decision target, and provenance. A generic `dependenceGraph` string or final accuracy score cannot substitute for these typed relations. This is a proposed measurement crosswalk, not a CRTC amendment or validated instrument.

## 5. Version and reproducibility caveat

The PMLR record identifies the 2026 ICML paper, while the inspected GitHub README's citation block still points to arXiv `2505.11556` under an older title. The public code's `main` commit is dated May 6, 2026, before the ICML proceedings' July 2026 conference dates. This does not prove the implementation is inconsistent with the final paper, but the code-to-final-paper version mapping should be established before treating the repository as an exact reproduction package.

The README points to a separate Hugging Face results dataset. No result bundle was downloaded or independently rescored in this run. The full proceedings PDF and supplementary methods were not inspected; claims here are limited to the proceedings abstract and inspected implementation files. No local environment was installed, no model call was made, and no benchmark reproduction or cost estimate is claimed.

## 6. Formalization and limits

The paper/code expose finite information assignment, message visibility, sequential updates, and vote scoring. A faithful theorem about staged maps first needs source-grounded definitions for message visibility, order, uptake, and incorporation; the aggregate scorer does not supply all of them. No Lean module was created or compiled; no Lean executable was available locally, and PR #2375 was not expanded merely to manufacture a build. This is not a Lean verification result.

A formal proof would establish only its encoded statement and assumptions. It would not establish that a model cognitively understood a fact, that the paper's causal interpretation is correct, or that the empirical result generalizes.

## 7. Disposition and return

- HiddenBench is a strong external comparator for distributed-information collective reasoning.
- Main analytical gain: preserve the six-stage distinction from fact availability through outcome; aggregate correctness does not identify intermediate mechanisms.
- Source caveat: final ICML paper versus older public-code snapshot requires version mapping.
- P1 remains frozen; no experiments or protocol changes.
- P2 remains HOLD; no physical system, CODATA calculation, or worldtube comparison.
- P3 remains a separate December 14 full-theory gate; no paper advancement.
- PR #2375 unchanged, draft/unmerged; independent review still required.
- No Mersearch lane overwritten; no new tool, fork, subscription, or expenditure.
- No task mutation, new task, theory promotion, or cross-thread delivery claim.

**Next bounded research step:** inspect the full PMLR paper and supplementary methods, then download the public HiddenBench result bundle and test whether the reported intermediate failure mechanism can be reconstructed from its event logs without confusing message presence with uptake or causal influence. Keep this as literature/data audit only while P1 remains frozen.

**Epistemic labels:** peer-reviewed ICML proceedings record; public implementation snapshot; public results dataset advertised but not downloaded; assistant-authored source crosswalk; no independent replication, administered trial, Nathan Direct theory statement, or validated cognitive mechanism.


## 8. Independent full-text and formal-definition audit — h1405:s4 (2026-12-08)

### Primary-source version

The full arXiv HTML for v4 was read, including §§3–6 and Appendices A.2–A.4: https://arxiv.org/html/2505.11556v4. arXiv records v4 as revised 2026-05-13 and accepted to ICML 2026; the final proceedings record is PMLR 306:69250–69268. This resolves the earlier version-mapping question at the paper level: the repository README's older citation/title is stale relative to the accepted v4 title and proceedings citation. It does not by itself establish that every code path reproduces the final paper.

### Definite formalization weakness in Appendix A.2

The appendix defines the Hidden Profile condition using (notation normalized):

exists i, d_pre_i != o* AND f'(union_i I_i, M) = o*.

That predicate is too weak to formalize the prose claim that no single member can identify the correct option from its local information. It permits a case in which one member's pre-discussion decision is already correct and another member's is wrong, while the pooled post-discussion resolver is also correct. The existential wrong-member clause is satisfied, but individual local solvability has not been excluded.

A minimal countermodel: two agents, correct option A; agent 1's local decision is A; agent 2's local decision is B; pooled decision is A. The displayed predicate holds (agent 2 is wrong; pooled resolver returns A), although agent 1 already identifies the correct answer locally. Thus the stated condition does not entail the intended no-individual-sufficiency property.

A more faithful deterministic condition would require forall i, f(I_i) != o* together with a pooled resolver over union_i I_i returning o*. For stochastic models, the corresponding condition must be expressed as an explicit probability/accuracy threshold over a specified sampling unit and evaluation protocol, not as the deterministic existential formula. The paper's automatic task filter does separately impose average pre-discussion accuracy thresholds (Full Profile >= 0.80; Hidden Profile <= 0.20 over ten GPT-4.1 sessions), but that operational filter is not equivalent to a universal per-agent impossibility statement.

The formal definition also writes each unshared subset as unique but does not explicitly state pairwise disjointness of the I_i^u; if strict exclusivity is intended, add I_i^u ∩ I_j^u = ∅ for i ≠ j, or define uniqueness relative to the assignment relation. This is a specification gap, not evidence that the released benchmark files violate the intended distribution.

### Geometry / relational structure

The relevant finite structure is a bipartite incidence relation between agents and information items. A typed representation should keep distinct: assignment/availability, message disclosure, recipient visibility, uptake, decision incorporation, and outcome. The prior HiddenBench implementation audit already found that final accuracy alone does not identify the intermediate stages. The new Appendix A.2 counterexample adds a separate issue: the formal task predicate itself does not entail the prose's local-insufficiency condition.

### Proof status and limits

This is a source-critical mathematical counterexample, not an empirical reanalysis. No Lean 4/Mathlib compile was run in this activation; no Lean theorem is claimed. The countermodel is elementary and formalizable, but its translation into a Lean declaration remains uncompiled. Lean proof would check only the encoded implication/counterexample, not validate the paper's intended semantics, benchmark implementation, or physical/cognitive ontology.

### Data availability audit

The public result dataset's current manifest advertises 66 files and 1.21 GB total repository size. The GPT-4.1 generated-hidden result file is 45.3 MB with listed SHA-256 e0ea7e3d1f2ba96f636c0eafd8fd485e73b2785e7ee9911e3000d253cd613a84; the manifest describes 570 runs across 57 generated tasks. The corresponding full-profile file is listed as 650 runs across 65 tasks. The dataset card says result JSON contents were copied without modification and only filenames/folder placement changed. Download of the 45.3 MB file failed in this runtime, so no transcript-level uptake, disclosure, or outcome re-scoring was performed.

### Disposition

- HiddenBench v4 full-text read completed; ICML/PMLR version relationship clarified.
- Appendix A.2's existential condition does not formally entail the stated no-single-agent-solvability property.
- Operational thresholding partially addresses the concern at aggregate level but is not a substitute for a precisely stated individual-level condition.
- No benchmark reproduction, dataset reanalysis, model call, P1 protocol amendment, manuscript edit, or paper-gate advancement.
- P1 #564 remains frozen/overdue/not ready/Orson-owned; PR #850 and PR #2375 remain unchanged.
