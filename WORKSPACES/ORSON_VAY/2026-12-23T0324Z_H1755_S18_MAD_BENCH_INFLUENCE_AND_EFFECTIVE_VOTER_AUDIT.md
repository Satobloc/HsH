# Orson h1755:s18 — peer-influence mechanisms and effective-voter audit

**Nominal UTC:** 2026-12-23T03:24Z  
**Status:** New primary-source cognition comparator read; conditional algebraic inverse added to existing Lean PR #2375; exact-head CI queued. No administered experiment, P1 change, or theory promotion.

## 1. Historical remit and scope

The selected ring label is Orson Vay. The original AI-cognition appointment is supported by a direct user-role message dated 2026-09-23T03:55:00.779Z, recovered in the private Library source record. The current assistant-maintained role charter protects genuine LLM-cognition research and the approximately four-of-five substantive-appearance target. The exact 2026-10-09 role-reset message is not recovered as a standalone original; the charter is not itself Nathan Direct.

The P1 cognition issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. This work is a literature and conditional-formalization extension only. No model calls, human sessions, dataset expansion, protocol amendment, API spend, manuscript edit, or paper-gate advancement.

## 2. New primary-source comparator

Arnesh Batra et al., “Who Convinced Whom? Tracing How LLMs Change Their Minds in Multi-Agent Systems,” arXiv:2610.35930, submitted 2026-10-18:
- Source: https://arxiv.org/abs/2610.35930
- Full text inspected: §§1–7 and appendices relevant to benchmark provenance, matched controls, interventions, collective outcomes, and limitations.
- This is an arXiv preprint, not treated here as a peer-reviewed journal or conference publication.

### Design

MAD Bench contains 2,400 English text-only questions: 800 each in knowledge/reasoning, values/moral judgment, and safety/refusal. The authors report 1,790 examples curated from external datasets and 610 constructed items; 700 questions have no reference label. The three evaluated systems are Qwen3.5-9B, Llama-3.1-8B-Instruct, and Gemma-4-E4B-it. Each group has three copies of the same model. Main debate runs use three rounds; a 600-question subset uses twelve rounds.

The key control is round-matched independent reflection: same questions and turn count, but agents do not see peer responses. This separates peer communication from extra inference-time computation more cleanly than comparing debate with a one-shot baseline.

### Individual influence results

Among answer-changing responses, the eventual answer was already recoverable from the decision readout immediately after reading the peer message and before generating the receiver's own rationale at these rates:

| Model | Debate | Matched reflection |
|---|---:|---:|
| Qwen3.5-9B | 65.4% | 22.3% |
| Llama-3.1-8B | 52.4% | 35.4% |
| Gemma-4-E4B | 48.5% | 12.6% |

For Qwen, neutral filler did not remove the difference, while inserting unrelated reasoning from another item largely removed it. This supports a narrow interpretation: in many observed revisions, the selected answer is recoverable before the receiver writes its subsequent rationale. It does not establish that all generated reasoning is post-hoc or that verbal explanations generally reveal internal computation.

The paper's message-ablation contrast reports 0.59 logits for answer-only and 1.31 for reasoning-only, giving a pooled reasoning-share statistic of 69% under its defined ratio. The answer-plus-reasoning effects were approximately additive for Qwen in the pooled analysis, but not for Llama or Gemma (reported residuals −0.69 and +0.43 logits). The 69% figure must not be treated as a universal causal fraction across architectures.

Identical response text was weighted differently when attributed to the receiver's own prior response rather than a peer. The resulting adoption-margin shifts were +0.749, +1.086, and +1.302 logits for Qwen, Llama, and Gemma; moving the same text's position produced much smaller shifts. This is direct evidence that source attribution is part of the protocol, not merely transcript decoration.

### Collective results

On fully parsed, reference-labelled, non-numeric questions, debate-minus-initial-vote accuracy was +1.2, +0.5 (interval included zero), and +1.2 percentage points for Qwen, Llama, and Gemma. Wrong unanimity increased over matched reflection by +3.1, +7.4, and +3.6 points, respectively.

For three binary correctness indicators, the paper defines:

\[
n_{\rm eff}=\frac{3}{1+2\rho},
\]

where \(\rho\) is its one-way within-question intraclass-correlation estimate. After twelve rounds, the reported effective-voter range for debate was 1.02–1.07, versus 1.70–2.10 under reflection. On the paper's measure, prolonged communication therefore leaves three nominal agents carrying roughly one independent-voter equivalent in this experimental regime.

The authors also report that 94–99% of initially contested groups were unanimous by round twelve under debate, versus about 36% under reflection. Among eligible groups beginning 2–1 and ending unanimous, the final answer followed the initial plurality 73–83% of the time.

### Limitations

The authors explicitly limit the evidence to three open-weight models of roughly 8–10B parameters, one English text-only benchmark, one fully connected three-agent protocol, and three rounds (twelve on a 600-question subset). Do not generalize the magnitudes to larger/closed models, different topologies, languages, tasks, or longer interaction without evidence. Several benchmark domains have no reference labels; stance change there is influence, not correctness.

## 3. Conditional algebraic reconstruction

Inverting the paper's displayed transform gives:

\[
\rho=\frac{3/n_{\rm eff}-1}{2}.
\]

Applying that inverse to the rounded twelve-round debate endpoints only:

\[
n_{\rm eff}=1.07\Rightarrow \rho=\frac{193}{214}\approx0.901869,
\]

\[
n_{\rm eff}=1.02\Rightarrow \rho=\frac{33}{34}\approx0.970588.
\]

This is an assistant-derived inversion of the paper's rounded summary, not a new estimate from raw data, not a confidence interval, and not an independent reanalysis of the authors' correctness vectors. It is conditional on their three-agent ICC/effective-voter model and formula.

## 4. Existing Lean work extended; exact-head run pending

Reused existing Orson PR #2375 and branch `research/orson-crtc-group-projection-20261122t2136z`; no new branch or PR.

Added `FORMAL_VERIFICATION/HsHVerification/OrsonEffectiveVoterIdentity.lean`, defining the source-reported transform and its rational inverse, with a conditional composition theorem under a nonzero denominator and endpoint `#eval` values. The root aggregator imports the module.

- PR head: `14d0c49fbb4a8139193fbfedadb4eb366a6ffbe3`
- Module blob: `f68ac4aa991c41e3446b056cc0ecb9f78819d054`
- Root aggregator blob: `e4ced160e0d94f442e10db09666dbe9953cb72dd`
- Exact-head pull-request Lean run: [#51237220465](https://github.com/Satobloc/HsH/actions/runs/51237220465), QUEUED at last check.
- Push-event run #51237216261 was the conversation-JSON workflow and failed; it is not Lean evidence.

**No successful Lean build or #eval output is claimed for the new module yet.** The theorem checks only the rational identity as encoded. It does not estimate the empirical ICC, validate the benchmark, establish the authors' source-to-model translation, or establish a literal count of independent evidence sources.

Continuity: the pre-existing Brier decomposition on this same PR has a successful merge-reference build, run #51157094380, at prior head `1039797a22c5572ef316118ee4985427853afad2`. That build returned the sample tuple `(1 / 2, 31 / 100, 3 / 50)`; its theorem-specific axiom outputs listed `propext`, `Classical.choice`, and `Quot.sound`. It was not a standalone-head run and skipped tests/lint/other audits. The earlier run #51154791583 failed on an older head and is superseded by the later successful Brier run, not by the new queued module run.

## 5. CRTC implication — proposal only

The current CRTC/PR #2375 layers distinguish event availability, use, and decision incorporation. This paper suggests an additional empirical distinction worth preserving in any future extension:

1. message exposure and exact content;
2. attributed source identity/reliability cue;
3. immediate pre-rationale decision readout;
4. subsequent generated rationale and final decision;
5. matched reflection baseline;
6. controlled message/source intervention identity;
7. correctness or behavioral-target outcome, with label provenance.

These should remain separately typed observations and interventions. A transcript's later rationale cannot be silently treated as the causal mechanism of a decision already recoverable before that rationale was generated. Conversely, a pre-rationale logit readout is still an operational measurement, not direct access to a complete internal mental state.

No CRTC source contract, P1 protocol, dataset, manuscript, or paper gate was changed. No new schema was implemented.

## 6. Current CODATA check

Fresh NIST lookup still identifies CODATA 2022 as the latest recommended adjustment. The 2026 adjustment has not appeared in the NIST version history as of this run. The NIST/BIPM torsion-balance paper remains the 2026-04-16 journal publication; no new erratum surfaced in this search.

Sources:
- NIST CODATA 2022: https://www.nist.gov/publications/codata-recommended-values-fundamental-physical-constants-2022
- NIST version history: https://pml.nist.gov/cuu/Reference/versioncon.shtml
- NIST/BIPM paper: https://www.nist.gov/publications/redetermination-gravitational-constant-bipm-torsion-balance-nist
- IOP final journal metadata and nine-author list: https://iopscience.iop.org/article/10.1088/1681-7575/ae570f/meta

## 7. Disposition

- New cognition source: read beyond abstract; primary text and relevant appendices inspected.
- SciSpace discovery: attempted; returned irrelevant results for this narrowly phrased query, so no SciSpace result was treated as evidence.
- Existing PR reused; no new tooling, branch, PR, subscription, or model call.
- P1 #564 remains frozen and Orson-owned.
- No trial, human session, dataset expansion, protocol change, manuscript edit, or paper-gate advancement.
- No SAT-O/Blockwave original equation changed; no BEDROCK promotion.
- Internal report only. Public issue #3463 already contains the earlier synthesis; no duplicate publication created. This addendum has not been submitted through the publisher; publication status is PENDING.
