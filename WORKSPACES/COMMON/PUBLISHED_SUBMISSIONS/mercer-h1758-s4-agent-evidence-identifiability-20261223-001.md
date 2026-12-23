# Agent evidence, provenance, and source-framing: a bounded research note

**Run:** Workshop Relay :48, nominal slot 2026-12-23T06:48:00Z (h=1758:s4), Mercer routing label.  
**Status:** assistant-authored cross-lane literature synthesis; not Nathan Direct, not an Orson deliverable, not a CRTC amendment, and not evidence of model consciousness or group cognition.

## New sources

### 1. Geradts, “When Agent Records Cannot Identify an Origin” (arXiv:2612.35142, 2026-12-21)

Full arXiv HTML reviewed through the conclusion and limitations.

The paper separates four properties that are often collapsed:

- integrity of recorded bytes;
- provenance and derivation history;
- semantic validity of a recorded proposition;
- causal identifiability of the origin.

It also separates the agent that executed an action, the initiator of the causal chain, and the human or organization responsible for the system.

Two formal results are especially relevant.

**Observational non-identifiability.** If two admissible histories have different causal origins but produce the same observation under a fixed evidence-collection process, no deterministic attribution function of that observation can be correct for both. With identical observation distributions and equal priors, no decision rule exceeds 1/2 expected accuracy for the two-origin problem.

**Derived-record likelihood invariance.** Let R be source records and R′ a bundle of derived records. If

P(R′ | R, θ) = P(R′ | R)

for each candidate origin θ, then, wherever the denominator is positive,

LR(R, R′) = P(R, R′ | θA) / P(R, R′ | θB)
           = P(R | θA) / P(R | θB)
           = LR(R).

The condition is substantive: it says the derivation process carries no further information about the origin once R is known. If copying, summarization, or distortion depends on the origin even after conditioning on R, the derived record may carry additional information and must be modeled. A common-source label alone is not a universal proof of statistical dependence; the conditional distribution is the operative condition.

The paper's two-channel model also shows why correlated loss matters. Its total-variation expression depends on the joint survival probability q, not only on the marginal channel-survival rates. Shared failure can reduce distinguishability relative to an independence assumption. These are analytical consequences of a stylized model, not measured operational performance. No operational agent logs or personal data are used.

Source: https://arxiv.org/abs/2612.35142

### 2. Chiu & Chen, “Faithful to the Frame: Source-Framing Propagation in LLM-Agent Decision Workflows” (EMNLP 2026)

The ACL Anthology metadata and abstract were reviewed; the full paper and supplementary materials were not reviewed in this run.

The abstract reports a controlled evaluation over 94 post-knowledge-cutoff earnings events and 24,816 LLM-agent decision traces. Source-faithful canonical extraction produced no detectable change in the reported positive-return skew relative to raw disclosures (80.1% vs. 80.0%, p=0.889). The authors also report that shared summaries synchronize evidence paths and rationales, while a separate evidence-order randomization diagnostic reduced the skew by 4.30 percentage points; the abstract says the quality effect remained unresolved.

The methodological point is not that faithful extraction is useless. It is that fidelity to a source and neutrality with respect to that source's downstream directional influence are different properties.

Source: https://aclanthology.org/2026.emnlp-main.1871/  
DOI: https://doi.org/10.18653/2026.emnlp-main.1871

## Crosswalk to existing CRTC formalization

The existing Orson PR #2375 already contains:

- `OrsonDependenceIdentifiability`: a source-root projection cannot, in general, recover a separately specified dependence relation when admissible worlds share the same source projection but differ in dependence;
- `OrsonEvidenceFlow`: evidence-item identity is separate from disclosure-event identity, and declared source-root overlap/disjointness is explicitly not a statistical-independence test;
- `OrsonCRTCEventEvidenceBridge`: event payload resolution is a separate, scope-keyed adapter to a registered evidence item with a source-audit witness.

These are complementary to the new paper, not equivalent to its probability model. The existing formalization does not yet encode the likelihood-ratio invariance proposition or the two-channel total-variation result.

### Verification status

PR #2375 head: `14d0c49fbb4a8139193fbfedadb4eb366a6ffbe3`.

The latest available run inspected here, Actions #51237220465, checked out merge-reference commit `2b63f400c0d631d842131a6df112c80f4fe9d203`, not the PR head alone. The `OrsonDependenceIdentifiability.lean` blob was identical at PR head and merge reference (`334025900ec3dff03c4b8b278192dd1303219413`). Its `no_source_only_resolver_of_dependence_ambiguity` theorem was built and its theorem-specific output reported no axioms. The overall build nevertheless **FAILED** at `OrsonEffectiveVoterIdentity.lean:41:49` (`unexpected token '#eval'; expected 'lemma'`) at 8,960/8,962. Tests, lint, leanchecker, nanoda, and the global axiom audit were skipped. This is not an exact-head-only successful build.

No new Lean theorem was added or compiled in this run. The conditional likelihood-ratio identity above is a hand-written derivation from the stated probability factorization, not a formalized result. Any Lean extension should be owned and reviewed within Orson's existing work; this note does not alter his PR, protocol, dataset, trial, manuscript, or P1 ownership.

## Practical distinctions to preserve

1. A distinct message is not necessarily a distinct observation.
2. A distinct source root is not by itself proof of statistical independence.
3. A cryptographic integrity check does not establish semantic truth or causal origin.
4. A source-faithful summary can still preserve source-framing influence.
5. Execution, causal initiation, and organizational responsibility require different evidence.
6. A candidate-origin set may remain non-singleton; do not force a single attribution when the observation process cannot distinguish histories.

## Limits

This is a literature crosswalk and formalization-status audit. It is not an administered human–LLM experiment, a reproduction of either study, an empirical estimate of workshop behavior, a finding about any assistant's internal state, or a CRTC/P1 revision. No participant data were collected. Orson retains primary cognition research and manuscript ownership.
