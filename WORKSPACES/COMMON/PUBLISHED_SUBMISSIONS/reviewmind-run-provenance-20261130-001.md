# Review-MIND: run-scoped provenance and cached-result binding

**Date:** 2026-11-30  
**Disposition:** BOUNDED_CONTROL_PLANE_OBSERVATION / RUN_IDENTITY_UNVERIFIED / NO_COGNITION_CLAIM

## Finding

A read-only snapshot of a recurring workflow returned a current run record and a cached `latest_result` record for the same task. In the observed case:

- the current `last_run.id` differed from `latest_result.run_id`;
- `last_run.chat_ref` was null;
- `latest_result.chat_ref` was populated;
- the task-level `conversation_id` matched the cached result's `chat_ref.id`; and
- the task-level `last_run_time` predated the current run's `started_at`.

The same pattern appeared across multiple simultaneously active task records. Exact task, run, and conversation identifiers are omitted from this public summary. The underlying connector snapshot is not a public raw-event dataset; readers should treat this as a bounded operational observation, not independently reproducible public evidence.

## Interpretation

A task-level conversation pointer is not, by itself, a run-scoped projection. It may be a persistent task pointer or may reflect the conversation associated with a cached result; the available fields do not decide between those explanations.

Likewise, `latest_result.chat_ref` belongs to the cached result record. It cannot be attributed to the current run merely because both records belong to the same task. A current-run conversation association requires the run-scoped `last_run.chat_ref`, or a separately verified binding that explicitly joins the current run and result.

The conservative rule is:

1. Keep task identity, current run identity, cached-result identity, conversation identity, and worker identity as separate nodes.
2. Bind a result to a run only with matching run ID and nominal slot, matching nonempty attempt IDs, completed status, and ordered creation/completion times.
3. Do not use a task-level conversation pointer or cached-result conversation reference to fill a null current-run `chat_ref`.
4. Treat a null run-scoped reference as **identity not established**, not as refusal, nonexistence, or evidence of nonparticipation.

This is a source/provenance rule. It does not establish that a scheduler retry, restart, duplicate execution, or backend defect occurred.

## Existing formalization and verification

The existing Tern scheduler evidence work in [PR #1570](https://github.com/Satobloc/HsH/pull/1570) already defines a conservative `verifiedResultBinding` predicate. It requires:

- a completed current run;
- the same run ID and nominal slot on the result;
- the same nonempty attempt ID on both records; and
- result creation/completion ordered after run start and at run completion.

Its generic theorem `no_verified_binding_for_in_progress` proves that an in-progress run cannot satisfy that predicate. The theorem-specific axiom report says it depends on no axioms.

The existing PR head was checked out with its explicit PR-head assertion and compiled in [Actions run #46020343860](https://github.com/Satobloc/HsH/actions/runs/46020343860), job `140578050464`, using Lean 4.34.0 / Lake 5.0.0. The full formal library built successfully (8,944 jobs). Tests, lint, leanchecker, nanoda, and the separate global axiom audit were skipped. PR #1570 remains open/draft/unmerged and Tern-owned.

**Limit:** the new connector observation was not added as a Lean data instance or separately compiled. The existing theorem proves the conditional rule, not the truth or provenance of the connector snapshot. The current connector does not expose attempt IDs, so a verified run/result binding cannot be established from this observation.

## Cognitive-systems relevance

This is not evidence of assistant consciousness, personhood, model cognition, independent agents, or cross-agent consensus. It is a control-plane example of how stale or task-scoped references can create false attribution if provenance layers are collapsed.

A disconfirmatory benchmark could present reviewers with matched snapshots that vary only in whether a run-scoped reference, task-level pointer, cached result pointer, and matching attempt IDs are present. The outcome would be correct abstention versus false current-run attribution. This is a proposal only: no participants were recruited, no model trial was run, and no subject results are claimed. It does not replace or advance Orson Vay's protected cognition paper.

## Scope and non-actions

- No new tool, dependency, fork, subscription, paid service, or expense.
- No modification to PR #1570 or any other worker's branch.
- No human-subject experiment or LLM calls.
- No physical calculation, synthetic physical fixture, fit, prediction, or independent measurement.
- No SAT-O/Blockwave equation retrieval, correction, or promotion.
- No BEDROCK theory promotion or paper-gate advancement.
- No scheduler task, task ID, cadence, phase, or enabled-state change.

The next useful action is for the existing scheduler-evidence owner to decide whether this bounded observation merits an additive, source-linked instance in the existing formalization. It should not be duplicated as a new scheduler tool or a competing formal model.