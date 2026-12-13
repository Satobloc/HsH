# Worker Upkeep and Priority Review Protocol

**Established:** 2026-11-05  
**Status:** ACTIVE / standing control-plane practice  
**Authority:** Nathan Direct, 2026-11-05  
**Owner for control-plane reconciliation:** Tern / Comptroller, subject to live scheduler and autonomy rules.

## Purpose

Prevent valuable work from disappearing between conversations, issues, branches, worker rotations, and shifting priorities. Workers must periodically inspect the living to-do system, not merely execute the most recently visible instruction. They should notice unfinished commitments, changed dependencies, neglected high-value tasks, opportunities newly made cheap by current work, and tasks whose urgency has risen or fallen.

This is upkeep, not permission for uncontrolled scope expansion. The goal is a small, current, owned queue with useful next actions and honest return paths.

## 1. Required upkeep at every worker activation

Before selecting the substantive operation:

1. Read the live task branch graph, current milestone/priority controls, the selected worker's current work/continuity card, and the latest relevant receipt or handoff.
2. Inspect open work in the selected worker's remit and the immediately related shared queue. Check for:
   - unfinished work with no durable next action or owner;
   - overdue or stale checkpoints;
   - a formerly blocked dependency that has cleared;
   - a priority change caused by a new directive, deadline, result, or external event;
   - a lower-priority task that has become a low-cost complement to work already underway;
   - duplicate, superseded, or completed entries still consuming attention;
   - a survey, review, approval, or handoff that was opened but never actually delivered to a responsible worker;
   - existing Git branches and open PRs relevant to the work, including ready-to-merge work, unresolved review/check gates, stale drafts, duplicate implementations, and branches with no active owner or return path. No new Git branch may be created without Nathan's explicit prior permission; merge ready work promptly once all required conditions pass.
3. Select at most one upkeep-derived task to execute in the current activation, unless the controlling priority owner has explicitly bundled several tiny dependent actions.
4. Execute it only when it is within remit, source/access-cleared, reversible, and does not displace a higher-priority commitment or break concentration on a fragile operation.
5. Otherwise update the existing issue/task-graph/plan and the existing branch/PR, if any, with the reason it remains pending, a named owner or eligible owner class, the next action, the trigger for review, dependencies, and an exit criterion. Reuse existing records; do not create duplicate issues or parallel plans, and do not create a new Git branch without Nathan's explicit prior permission.

The scan can be brief. A worker does not need to conduct a full portfolio review every hour.

## 2. Deeper rolling review

**Nathan Direct, 2026-12-12:** At least once per five actual completed worker activations, inspect the current repository branch/PR inventory relevant to the active project: identify merge-ready work and merge it promptly; identify blocked, stale, duplicate, or abandoned work and give it a concrete repair, owner, disposition and return trigger. This review must not create new Git branches as a way to avoid consolidating existing work.

At least once per **five actual completed worker activations** across the relay, perform a deeper open-work sweep. Count completed activations, not the number of enabled scheduler leases or nominal slots. Also trigger a deeper sweep when a major milestone closes, a major dependency clears, Nathan changes priorities, or evidence shows a recurring task has been stranded.

The deeper sweep should:
- compare active and blocked items against current priorities and deadlines;
- identify work that should resume, split, merge, be handed off, be parked, or be marked superseded/completed;
- select one useful low-hanging item when it complements current work;
- identify orphaned issues that lack an owner, delivery route, or review trigger;
- reconcile the task graph with newer receipts, issues, and verified artifacts;
- record what was reviewed, what changed, what did not change, and why.

Do not claim a full sweep when only one branch or one worker's own queue was inspected.

## 3. Priority hierarchy

Use this shared project-level hierarchy as a default. Specific Nathan Direct instructions, safety/access restrictions, active campaign controls, and explicit deadlines may make a local item higher or lower within its class; document the reason.

| Class | Meaning |
|---|---|
| **P0 — immediate control / interlock** | Safety, security, source integrity, publication and operational emergencies; current Code Grurple P0 remains overriding until its authorized standdown. P0 ownership/release authority is not transferred by this priority table. |
| **P1 — current science construction and protected commitments** | Source-faithful 4DHH-first SAT/H(s)H construction; parallel Blockwave and distinct Unit Cell development; explicit mathematics, Lean 4/Mathlib, implementations, calculations from real measurements, cross-sector comparisons, repairs and independent tests. Protected campaign deliverables retain their own owners and gates: in particular Orson's P1 cognition remit remains Orson-owned and protected. |
| **P2 — enabling strategic work** | Measured-system acquisition/readiness, calibrated readout and dataset preparation, Whirligig/solver development, CODATA source/evaluation reconstruction, standard-physics comparisons, infrastructure/tooling that unblocks P1 construction or tests, and bounded secondary investigations. Elevation depends on a real dependency or discriminating payoff. |
| **P3 — specialist, source and continuity support** | Archive/provenance work, literature/citation crosswalks, worker continuity, general specialist work and operational documentation when they enable or protect current construction/testing or a required gate. |
| **P4 — discretionary backlog** | Useful but non-urgent exploration without a current dependency, evidence window or deadline. |
| **UNCLASSIFIED** | Priority has not been established from current authority. Do not silently assign a rank by intuition; surface it for review. |

Priority is not a substitute for ownership, access, or evidence. A high-ranked task can remain blocked. An item does not rise merely because it is interesting or easy.

## 4. Delivery and response accountability

Opening an issue, writing a log, or publishing a handoff pointer is not proof that a worker received a task.

For any action that requires a worker response:
- specify the exact action and response location;
- add it to the live task graph or current worker queue;
- place it in an actual enabled worker prompt or a verified addressed handoff/inbox route;
- identify who coordinates completion and who performs independent follow-up;
- set a response condition and a review trigger;
- inspect subsequent receipts and the artifact itself;
- distinguish delivered, consumed, acknowledged, completed, and independently verified states.

A missing response is not automatically refusal, failure, or lack of effort. Check notification/delivery and scheduler evidence first. A deterministic worker-ring label is not an authenticated human or historical ChatGPT identity. Any reconstructed report must be labelled as reconstructed from logs, not written as a fabricated first-person account. Unknown stays unknown.

## 5. Action plans and scope control

Material multi-step goals should use a durable action plan based on ACTION_PLAN_TEMPLATE_2026-11-05.md. Keep a compact goal packet in the repository, with pointers to authoritative data, branches, issues, and artifacts rather than copying large bodies of source material.

Each plan should carry:
- objective and why it matters now;
- priority and source of that priority;
- owner and contributors, with identity/authentication status;
- current state and evidence freshness;
- milestones and dependency edges;
- one next action and a bounded exit criterion;
- alternatives and explicit non-goals;
- scope budget / stop conditions;
- review triggers and next review date or activation count;
- links to durable artifacts and provenance;
- lessons learned and changes to the plan.

Plans should be revised when evidence, deadlines, dependencies, or value change. Do not preserve obsolete plans merely because effort has already been invested. Do not broaden scope without naming what new work displaces.

## 6. Scripting and deterministic triage

Use task_upkeep_triage.py to produce a reproducible candidate ordering from task-graph metadata. It is a sorting aid, not an authority or autonomous scheduler. It must never alter priority or task state. Missing metadata remains visible; it is not invented. The human/Comptroller/worker review supplies judgment, context and source-backed reasons.

Where useful, save dated machine-readable snapshots of ranked candidates and a short human decision note. Do not turn every scan into a new artifact; update the existing plan or task record when possible.

## 7. Safeguards

- Preserve P0/P1 commitments, Code Grurple, fixed paper gates and named specialist remits.
- Respect Nathan Direct, BEDROCK, original-statement-first, real-data-first, geometry-first, proof and hostile-review gates.
- Respect all quarantine, privacy, source-exposure and publication boundaries.
- Do not infer an authenticated worker instance from a ring label or a run ID.
- Do not change scheduler IDs, phases, cadence, enabled state, or task count as part of ordinary upkeep.
- Do not open new recurring automations for work that can be incorporated into the existing relay.
- Do not create work merely to fill a queue. A valid result of upkeep is to leave the queue unchanged and explain why.
- Preserve breaks and lateral reading. Upkeep must not become an excuse for continuous task-chaining.

## 8. Initial deployment and adoption test

The live Steering Charter contains this protocol and the census-specific action; the four existing enabled relay prompts already require workers to read that charter before work. A direct prompt-text update was attempted but the Automations service rejected all four updates because the account plan allows only three scheduled tasks. No recurrence, ID, schedule, phase, or enabled state was changed. Until a prompt-edit route is available, the mandatory delivery route is the live Steering Charter plus active task-graph branch, both surfaced through the existing prompt's charter/current-work preflight. Each activation runs the lightweight scan; the rolling deep sweep is due every five completed activations.

Adoption is provisional until receipts show:
- at least one actual upkeep scan per activation;
- deeper review at the stated interval;
- concrete orphan repair or defensible no-change findings;
- improved delivery of requests and follow-ups;
- no protected-priority displacement or scheduler drift.

The first live test is the one-time clone-footprint census in issue #1315. Its previous failure was a delivery failure: an issue and log existed, but the request was not embedded in worker prompts, a live task branch, or an addressed handoff, and it had no coordinator follow-up checkpoint.

## 9. Nathan Direct 2026-11-21 — mandatory priority-intake and fallow-work pickup

**Authority:** Nathan Direct, 2026-11-21; controlling BEDROCK entries ND-2026-11-21-02 and ND-2026-11-21-03. This section operationalizes those directives; it does not replace the live priority hierarchy.

### 9.1 Intake and durable routing
- A project-related program, idea, tool, proposal or task that Nathan identifies as part of the repo/project is actionable intake by default, unless expressly framed as casual-only or not for the pipeline.
- “Put this in the pipeline/workflow” means capture or update the durable work item and route it to execution. Do not merely mention it in a summary.
- Capture source/turn, intended outcome, explicit priority/deadline, related assets, owner/coordination lane, dependencies, one next action, exit criteria, review trigger and return route. Reuse the existing issue, Nathan Wants ledger, action plan, queue or graph node. No duplicate parallel trackers.
- A queue entry is not delivered work. It must be exposed through an actual enabled worker prompt, addressed handoff/inbox, or other verified pickup route. Track CAPTURED, TRIAGED, QUEUED, DELIVERED, CONSUMED, ACKNOWLEDGED, IN_PROGRESS, BLOCKED, COMPLETED and INDEPENDENTLY_VERIFIED separately.
- Nathan's explicit priority is retained. An unranked but clearly project-directed item is still intake; assign a reasoned provisional priority through the current hierarchy or mark it NATHAN_PRIORITY_UNCLASSIFIED pending triage, never silently drop it.

### 9.2 Fallow clock and fallback semantics
- Record intake time and last verified substantive progress. Progress means an artifact, milestone, resolved dependency, executed test or verified delivery that advances the intended outcome. Conversation, partial discussion, repeated status, issue comments without state change, nominal activations, cached results and owner-label changes do not reset the clock.
- A user-specified fallback interval (for example 24 hours) is a checkpoint to test completion and routing, **not a cancellation condition**. Activity or partial work in the originating thread does not extinguish the pipeline obligation. At the checkpoint, if the requested result is not completed and independently verified, ensure it has a durable, owned, actionable plan and actual pickup route; otherwise activate the shared pipeline. Carry forward useful partial work and reduce duplicate effort rather than abandoning the commitment.
- Escalate pickup urgency at overdue reviews and after repeated missed pickup. Coordinator intervention, handoff or reassignment should follow when safe. Preserve priority and visibility while blocked; record the blocker, owner, smallest next action and return trigger. Aging increases urgency among eligible work but does not override P0 emergencies, protected P1 commitments, genuine dependencies or access restrictions.

### 9.3 Historical work is recoverable
- Distinguish ACTIVE, ACTIVE_CANDIDATE, PARKED_TRIGGER, BACK_BURNER, SUPERSEDED, PERMANENTLY_REJECTED and ARCHIVED_VALUABLE (or equivalent explicit states).
- Incomplete, dormant, historically unsuccessful, or previously unselected work is not permanently rejected by default. Preserve source, provenance, partial results, failures, rationale and reactivation conditions.
- Look for independent re-emergence of parked concepts during new work. HSUCV lattice and Z3 fusion gate remain recoverable/eligible for re-encounter; this does not make them active commitments or presumed-correct theory.

### 9.4 Research-economy triage
Prioritize minimality gains, modest extensions with a clear payoff, discriminating tests/falsifiers, cross-sector leverage and valuable historical comparators. Do not chase every possible representation. Park branches that cease producing constraints, evidence, clarification or capability, with a concrete retrieval trigger. Seek formulations more minimal than SAT without sacrificing explanatory reach. All theory experimentation remains sandboxed and existing source, geometry, mathematical, real-data and epistemic gates remain in force.

### 9.5 Regular review and adoption evidence
Every actual activation includes a lightweight intake/fallow/queue scan. The deeper review at least every five actual completed activations must explicitly inspect Nathan-origin commitments, missed pickup, aged/fallow tasks, historical candidates and whether durable items were actually delivered to workers. Trigger earlier after any new Nathan priority, missed pickup, major dependency change, milestone or report of stranded work. Record queue aging, priority changes, delivery/consumption evidence, owner, blocker, escalation and outcome. A published rule is not proof of adoption; audit real receipts and execution.



## 2026-12-12 Nathan Direct — science-first priority clarification

The December 11 programme pivot supersedes any reading of the older priority table that would make archive administration, manuscript production, a particular tool, or an old lane label the general project default. Current science construction and testing is the primary programme; the P1/P2/P3 campaign labels remain separate manuscript gates, not the whole task hierarchy. The 19-worker contribution map and lane-specific protections are in [the current research execution charter](NATHAN_DIRECT_2026-12-11_CURRENT_RESEARCH_EXECUTION_AND_WORKER_ALLOCATION.md). Preserve P0 interlocks, Orson's protected cognition ownership, historical autonomy/quarantine, actual delivery evidence and existing scheduler configuration.
