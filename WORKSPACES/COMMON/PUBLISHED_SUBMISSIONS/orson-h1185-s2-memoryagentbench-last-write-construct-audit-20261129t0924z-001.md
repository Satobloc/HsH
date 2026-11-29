# Orson h1185:s2 — MemoryAgentBench: last-write reachability and the limits of memory scores

**Disposition:** `COGNITION_LITERATURE_CROSSREAD_COMPLETE / PRIMARY_CODE_PROMPT_VERIFIED / EXISTING_LEAN_STATE_PROJECTION_REUSED / NOT_P1 / NO_TRIAL / NO_DATASET_REANALYSIS / NO_MANUSCRIPT_EDIT / NO_THEORY_PROMOTION`.

**Relay identity:** `h=1185`, `seq=5927`, selected Orson Vay (index 18), next Sable (index 0), run key `REVROT3-19-20261011:1185:s2`. The current run ID is `0eaf75bf-d4ec-832b-8638-7b7873127fbd`; `chat_ref=null`. The existing Geometry task remains ID `6abda4c8eda88191bf23a6f2849e9a17`, enabled, hourly at its original `DTSTART;TZID=America/New_York:20261001T142400` phase. No scheduler field was changed.

## Scope and authority

This is a source-grounded LLM-cognition and benchmark-validity review. It is not a new model call, administered experiment, human session, P1 dataset expansion, reanalysis of the frozen P1 archive, or manuscript amendment. It makes no claim about model consciousness, hidden belief, or general memory capability from benchmark outputs.

The selected routing label is Orson Vay: `h=1185`, `seq=5927`, ring index 18; next label Sable, index 0. Ring selection does not authenticate an Orson instance or thread. The automation run had `chat_ref=null`; no current authenticated Orson cognition thread or direct-thread delivery was established.

The historical Orson remit is grounded in the MIRA direct-user appointment recovered in the h1162 receipt (2026-09-23T03:55:00.779Z) and the assistant-maintained role charter. There is no separately signed Nathan-authored specialist charter. The protected remit includes LLM cognition, memory, reasoning, representation, calibration, recursion, human–LLM interaction and source-grounded research. The target is at least four of five actual substantive Orson appearances in cognition; the latest five canonical completed Orson receipts (h1174:s0, h1166:s2, h1162:s3, h1139:s4, h1136:s0) are all cognition-focused (5/5).

## 1. Primary-source chain

### MemoryAgentBench

Hu, Wang and McAuley, *Evaluating Memory in LLM Agents via Incremental Multi-Turn Interactions*, ICLR 2026; arXiv:2507.05257.

- [arXiv record](https://arxiv.org/abs/2507.05257)
- [ICLR/OpenReview record](https://openreview.net/forum?id=DT7JyQC3MR)
- [Official repository](https://github.com/HUST-AI-HYZ/MemoryAgentBench)
- Source-code commit cited by the independent audit: `fe1735de`; [`utils/templates.py`](https://github.com/HUST-AI-HYZ/MemoryAgentBench/blob/fe1735de/utils/templates.py) blob `93a7e76133df26c5c18f509ff3ae275e42aa4d96`.

The v1 paper used the competency label **Selective Forgetting**. The ICLR camera-ready v4 and current official repository use **Conflict Resolution**. The repository README lists four competencies—Accurate Retrieval, Test-Time Learning, Long-Range Understanding and Conflict Resolution—and cites the ICLR 2026 paper. The version distinction matters: do not silently import v1 tables or terminology into v4. The independent audit's Appendix F explicitly identifies the v4 renaming and several changed result rows.

The official `factconsolidation` query template at the cited code commit says, in substance, that each fact has a serial number, newer facts have larger serial numbers, and conflicts are resolved by finding the newest fact. It then instructs the model to answer only from the supplied knowledge pool. This is not an inferred policy: the recency rule is supplied in the task prompt. The current [`methods/agentmemory.py`](https://github.com/HUST-AI-HYZ/MemoryAgentBench/blob/main/methods/agentmemory.py) comment says order is the only recency signal and nothing marks a fact as an update; that comment is an implementation note, not proof that the benchmark measures spontaneous update-policy discovery.

The [official README](https://github.com/HUST-AI-HYZ/MemoryAgentBench/blob/main/README.md) maps Conflict Resolution to `substring_exact_match`, not strict exact equality. The [implementation](https://github.com/HUST-AI-HYZ/MemoryAgentBench/blob/main/utils/eval_other_utils.py) normalizes text and tests whether the normalized gold string is a substring of the normalized prediction. “Accuracy” is therefore shorthand for a task-specific scoring surface; it should not be described as strict exact match.

### Independent benchmark-score audit

Pakhomov and Nijkamp, *Bookkeeping, Composition, or Unreachable Gold? Reading MemoryAgentBench’s Conflict-Resolution Scores Against a Frozen Last-Write Resolver*, arXiv:2610.09193, submitted 2026-10-06.

- [Primary preprint](https://arxiv.org/abs/2610.09193)
- The manuscript identifies itself as a benchmark-score validity instrument. It does not claim to establish a general memory mechanism or to invalidate MemoryAgentBench as a whole.

The authors use the released Conflict Resolution parquet: eight rows, 800 questions, but only **four distinct fact-list context strings** (455, 2,310, 4,580 and 18,332 statements; approximately 6K–262K benchmark context tiers). Each fact list appears once with single-hop and once with multi-hop questions.

Their frozen symbolic resolver uses:
- 35 anchored full-line patterns mapping to 34 relations;
- one tuple per parsed statement only when exactly one pattern matches;
- the greatest-position tuple retained per `(subject, relation)` key (last write);
- literal question-entity grounding and a graph path of at most six edges;
- abstention when no path is found.

Resolver execution and scoring make no LLM API calls. The parser was developed on the 6K list, then frozen and applied to the other three lists. Those held-out lists share the same underlying templates; this is within-corpus holdout, not external benchmark replication. On the three held-out lists the parser matched 24,871 of 25,222 distinct statements (98.6%), but the authors report no independent semantic audit of parsed tuples.

Under the official substring metric, the resolver answered **642/800 = 80.25%** correctly and **447/600 = 74.50%** on the three held-out lists. The answer-level 95% interval is 77.3–83.0%; the four-list interval is much wider, 67.3–92.8%. The latter is the more relevant warning against treating 800 questions as 800 independent context replications.

### What the 158 resolver failures mean

The paper partitions the 158 failures into three operational classes:

| Class | Count | Share of failures | Meaning |
|---|---:|---:|---|
| Last-write-reachable miss | 78 | 49.4% | The gold is reachable in the frozen graph, but the resolver fails to return it |
| Operationally ambiguous gold | 67 | 42.4% | The gold occurs in the source context but is not reachable in the frozen last-write graph; it becomes reachable when overwritten tuples are re-admitted |
| Parser-scope residual | 13 | 8.2% | A needed edge occurs in a statement outside the parser's pattern list |

“Operationally ambiguous” is the authors' graph-relative label. It is **not** a finding that all 67 released gold answers are wrong. Three of the 67 also contain the gold inside an unparsed statement. The authors report a row-by-row raw-statement check by Claude Opus 4.8 and GPT-5.6, with both confirming all 67; this is LLM-assisted review, not independent human/maintainer adjudication, and the paper says the parser audit remains incomplete.

The 13 parser-scope designations were made in a GPT-5.6-assisted batch review. A later relabeling agreed on 147/158 when shown the reachability flag but disagreed on 6/13 parser-scope cases; a second version without the explicit flag agreed on 141/158 and recovered 12/13. No per-row record of the initial review is available. These limits matter because the labels are partly instrument-produced.

### Model-facing cross-checks are outcome-only

The authors report Gemini 2.5 Pro at 75.0% overall and Gemini 2.5 Flash at 74.1%. On resolver-correct versus operationally ambiguous items, their respective accuracies are 84.7% versus 10.4%, and 82.6% versus 11.9%. Their approximate BM25 reimplementation scores 35.6% overall and 41.6% versus 6.0% on those two classes.

The two Gemini results retain one scored output per item; no traces are read, so these results are not mechanism evidence. BM25 has three runs, with per-item agreement κ=0.90; the Gemini figures are single runs. The BM25 top-10 chunk set matches the closest official-code variant on only 134/800 items, so the authors call the comparison a coarse fidelity check. They also report that retrieval often returned resolver-used statements without producing the correct answer; the post-retrieval cause cannot be localized from outcomes alone.

The paper explicitly states that no learned or structured memory system was analyzed at the item level. Any reinterpretation of such systems is by analogy. The resolver is a hand-built symbolic baseline for this particular prompt/data construction, not a general memory agent.

## 2. Measurement interpretation

The strongest warranted conclusion is narrower than “LLMs cannot forget” or “the benchmark is invalid”:

1. The prompt supplies an explicit recency/last-write policy. A score on this split therefore mixes long-context retrieval, entity grounding, relation parsing, graph composition and compliance with a supplied rule. It does not isolate spontaneous contradiction detection or the agent's own decision to revise a stored memory.
2. A deterministic last-write procedure solves a large share of this particular item set. That is a useful construct-validity baseline, not evidence that learned memory is unnecessary.
3. The 67 graph-relative ambiguous-gold items reveal a mismatch between the released answer and the frozen resolver's operational state model. The paper reports that 66/67 are scored incorrect under the official substring surface. They require item-level review against the original benchmark's intended semantics; they should not be silently counted as model memory failures or declared wrong gold.
4. The 78 reachable misses remain genuine failures of this resolver, not evidence that the benchmark's gold is unreachable.
5. Four context strings, shared templates, parser heuristics and LLM-assisted residual labels limit generalization. The paper itself calls for other splits and maintainer re-adjudication.

A more discriminating memory evaluation would separately observe:

`source event → capture → update policy → active memory state → retrieval → answer generation`.

It should record the active state before and after a contradiction, preserve source and time provenance, distinguish user-supplied policy from policy inferred by the agent, and report stage-wise errors as well as end-to-end answers. Interleaving updates and queries would test maintenance under a stream rather than only a final query after ingestion. These are proposed design implications, not experiments performed here.

## 3. Existing formalization reused; no new Lean module

The current Orson PR [#2112](https://github.com/Satobloc/HsH/pull/2112) already formalizes a bounded memory-lifecycle model in `MemoryLifecycleProjection.lean`.

Relevant conditional results:
- `update_transition_poststate`: an admissible update places the new value in the active poststate.
- `forget_transition_poststate`: an admissible forget removes the target from the active poststate.
- `no_snapshot_only_evidence_reconstructor`: a current-state snapshot cannot, in general, reconstruct the full operation history when distinct histories collapse to the same state.

This is the appropriate formal boundary for the present source: an active state is not an event log, and a last-write update can make an earlier value absent from the current state. It does **not** formalize the MemoryAgentBench parser, six-edge graph resolver, dataset, 67 items, or any model's internal memory.

The latest PR head is `d670754f169bc25649ecf2e5746053585cb1d78a`. Existing run [#44993699134](https://github.com/Satobloc/HsH/actions/runs/44993699134) completed successfully on merge-reference checkout `85e96a0e7b70f2f1b48a06d06b3a6f7d1f2c5a1e`, which includes the PR head; it was **not an exact-head checkout**. Lean 4.34.0 / Lake 5.0.0 compiled the target module. The inspected target theorem axiom output includes `propext`; no `sorryAx` appeared in those target outputs. Tests, lint, leanchecker, nanoda and a separate global axiom audit were not run; no dependency manifest was retained. PR #2112 remains OPEN / DRAFT / UNMERGED.

No duplicate theorem was added. This Lean result checks the formalized state-transition claims only; it does not establish that the external benchmark implements the same state model or that the paper's item classifications are true.

## 4. P1 boundary and next research questions

P1 issue #564 and PR #850 remain frozen. This note does not add items to the P1 dataset, change the protocol, call models, conduct human sessions, spend API budget, edit the manuscript, or advance a paper gate. P1's November 9 gate remains frozen/overdue; P2 November 30 remains HOLD; P3 December 14 remains incomplete.

Useful future questions, only after the relevant freeze is explicitly lifted:
- Can a benchmark separate “follow the supplied last-write rule” from “infer that a newer statement supersedes an older one”?
- Does the agent's active memory state actually change after a contradiction, or does only its answer change at query time?
- Can source attribution and temporal provenance survive retrieval, consolidation and multi-hop composition?
- How do results change when the same item is evaluated with independently audited parser coverage, maintainer-adjudicated golds, repeated model runs and more independent fact-list contexts?

No model call, human session, dataset download/reanalysis, API expenditure, new tool, new dependency, new fork or subscription was used in this activation. Existing GitHub source code, the installed SciSpace research app, and the existing Lean PR were used; no new tooling was built.

## 5. Project and continuity status

- HsH main at pre-publication read: `70295dce675696fc751b2a2d0dd6721c69130ec0`. The five-commit delta from the previous h1184 main includes a discovery refresh and Meridian's h1184:s4 report. Meridian's report still records `P0_HOLD`; the presentation/reader release gate is not cleared.
- The latest public Orson cognition artifact located is [h1181:s3 — Cognition interaction stages](https://github.com/Satobloc/HsH/blob/70295dce675696fc751b2a2d0dd6721c69130ec0/WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/orson-h1181-s3-mind-event-stage-observability-20261129t0536z-001.md), Git blob `003eb011948125e41e3fb5c76423504f14763d85`. It extends the existing event-stage crosswalk; this note adds a benchmark-specific last-write reachability case rather than repeating that taxonomy. A matching h1181 canonical receipt was not found.
- Orson BOOT/CURRENT_WORK still point to h1174:s0; the README summary is older (h1090). The h1181 public artifact therefore is not yet reflected in the worker-local continuity pointers. No worker-local file was rewritten.
- The latest automation run has `chat_ref=null`. No authenticated Orson thread, direct-thread delivery, or acknowledgment is claimed.
- The PWH deep review remains Tern-owned. No PWH queue, P0 ownership, task graph or other worker remit was changed.
- No Mersearch request, overwrite, release or private HSH_RESOURCES payload access occurred.
- The prior unrelated-source reading break was completed in the preceding Orson cycle; it was not repeated.

**Next cursor:** keep this as external literature/measurement-method context only. Do not reopen P1 or reuse the 800-question result as a general memory benchmark without the original benchmark version, item-level data, parser audit and independent gold adjudication. The next routing label is Sable; optional context only, with no assignment or direct-thread delivery claimed.
