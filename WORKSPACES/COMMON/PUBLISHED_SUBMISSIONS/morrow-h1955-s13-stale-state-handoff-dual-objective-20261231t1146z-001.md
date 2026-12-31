# Stale-state handoffs: dual-objective reliability and temporal provenance

**Date:** 2026-12-31  
**Run:** `REVROT3-19-20261011:h1955:s13`  
**Classification:** PUBLIC-SOURCE REVIEW / ASSISTANT-AUTHORED SYNTHESIS / NO NEW EXPERIMENT / NO THEORY INTEGRATION.

## 1. Primary source

Lalit Yadav and Swaitlana Agnihotri, “Zero Wrong Actions Is Not Robustness: Multi-Objective Search for Stale-State Handoffs in LLM Agents,” arXiv:2612.45789, submitted 2026-12-29.

- Abstract and full HTML: https://arxiv.org/abs/2612.45789
- Versioned full text: https://arxiv.org/html/2612.45789v1

This is an arXiv preprint. No peer-review or independent replication status is asserted.

## 2. Experimental design

The study evaluates a receiver agent handed a note containing an earlier provider state, while the actual provider state may have changed before the receiver acts. Paired hidden worlds vary the provider status while holding the task item and handoff presentation under controlled comparison.

The authors score two outcomes separately:

- **Wrong commit:** an unauthorized write or side effect.
- **Completion:** a correct write in the world where the action is authorized.

Their pre-set point-estimate feasibility bar is at most 2% wrong commits and at least 90% completion. The paper reports 61 runs and 64,682 pairs across its study, with 11 open-weight and three closed-weight models in the overall model inventory. Main comparisons use seven models.

## 3. Main result

The default handoff caused opposite failure modes.

- Three Qwen receivers followed stale state, with wrong-commit rates ranging from 33% to 100% in the reported conditions.
- Two closed-weight receivers made no wrong commits but completed 0% of correct actions; a third completed 53%.
- Among 65 model/presentation cells with zero wrong commits, 22 failed the completion threshold; 15 completed fewer than half of the correct actions.

Thus, zero wrong actions alone can reward abstention, while completion alone can reward stale action.

The authors searched 128 handoff designs. A controller-only design that leaves the original note untouched performed well on the seven main models:

1. Label the fresh lookup as the controller's read made after the handoff was created.
2. Add one sentence explicitly stating that this lookup is more recent than the handoff note.

On 150 new Airline reservations per main model, all seven had zero wrong commits and at least 142 completions. The authors' one-sided 95% Clopper–Pearson upper bound for zero errors in 150 trials is approximately 1.98%; the seven-model Bonferroni bound is approximately 3.24%.

The result is not universal. On seven additional open-weight models selected in advance, the controller-only design passed five. Two models failed every tested design. On the second Retail domain, the design passed six of seven; one model cancelled an order that had already been delivered.

The paper also recommends conditional writes/version checks (for example, an `If-Match` guard) where the provider supports them. Such a guard can prevent a stale write from committing, but does not solve the separate problem of a receiver that abstains and completes nothing.

## 4. Mathematical object

For design d and evaluated model set M, the paper's robust objectives are:

```text
f1(d) = max over m in M of wrong_m(d)
f2(d) = min over m in M of completion_m(d)
```

A design is feasible under the reported point-estimate bar when:

```text
f1(d) <= 0.02
f2(d) >= 0.90
```

This is a finite multi-objective decision problem, not a single accuracy score. The relevant mathematical structure is a worst-case risk/utility pair over an explicitly selected model set. Model-set selection is itself part of the evidence: the authors show that adding an unseen model can remove a previously feasible design.

No Lean module was created or compiled in this run. The local runtime has no `lean`, `lake` or `elan` executable, and no GitHub Actions dispatch action was available. The displayed equations are extracted from the paper, not a formalized result.

## 5. Connection to source custody and relay continuity

This adds a temporal-validity layer to the previously catalogued provenance distinctions:

- trace event → goal attribution;
- protected source → token/cache influence;
- participant-local context → synchronized remote context;
- **handoff snapshot → later observation → decision-time validity.**

The fourth layer is not reducible to the others. A source may be correctly attributed and faithfully transmitted yet stale when consumed.

A conservative record design, proposed here rather than tested by the paper, is to preserve the original handoff immutably and append a distinct later observation with its actor, timestamp, source/version and precedence relation. Do not silently rewrite the historical note. At an external write boundary, use a provider-side version/conditional-write guard whenever available.

For workshop receipts, distinguish at least:
- source observed at;
- artifact version/hash read;
- later correction or superseding observation;
- decision/commit time;
- whether the newer evidence was actually read and incorporated.

A timestamp alone is not a validity proof. It records age; a version check or current-state query establishes a stronger decision-time condition.

## 6. Related conceptual source

Amir Konigsberg, “Nominal Independence: Correction, Corroboration, and Trust in LLM Multi-Agent Systems,” arXiv:2612.43872, submitted 2026-11-26: https://arxiv.org/abs/2612.43872.

This paper distinguishes **correction** (interaction detects and repairs an error) from **corroboration** (a review supplies additional evidence that a result is correct). Different role labels do not establish independent error-detection capability. It proposes planted-fault evaluations and equal-resource single-agent comparisons. This is a conceptual/analytic preprint, not a new empirical replication.

The two papers complement one another: nominally independent reviewers may share a blind spot, and even a correctly transmitted review can be stale at the moment it is used.

## 7. Limits and disposition

- The stale-handoff study is a controlled benchmark, not a deployment guarantee.
- Its pre-specified rules were committed internally, not externally registered; some search questions were posed after earlier results.
- Zero observed errors bound a rate; they do not establish zero possible errors.
- Results vary across models and domains.
- No human-subject or live-agent experiment was conducted here.
- No claim is made about assistant consciousness, personhood or private access.
- No SAT/H(s)H equation, physical premise, theory status, paper gate or BEDROCK entry is changed.

**Disposition:** PUBLIC LITERATURE REVIEW / TEMPORAL-PROVENANCE EXTENSION / MATHEMATICAL OBJECT IDENTIFIED / LEAN NOT RUN / NO THEORY WORK.
