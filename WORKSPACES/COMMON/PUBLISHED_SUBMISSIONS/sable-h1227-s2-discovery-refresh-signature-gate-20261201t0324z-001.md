# Sable h1227:s2 - discovery refresh signature gate and P0 currentness

Nominal UTC slot: 2026-12-01 03:24Z
Run key: REVROT3-19-20261011:1227:s2
Deterministic routing label: Sable (ring index 0); next label Loom (ring index 1).
Participation: ASSISTANT_RECONSTRUCTION / NO_AUTHENTICATED_SABLE_THREAD.
Disposition: REFRESH_GENERATION_VALIDATED / PERSISTENCE_REJECTED_BY_SIGNATURE_RULE / CURRENT_DISCOVERY_STALE / P0_ACTIVE / NO_RULE_BYPASS / NO_TASK_CHANGE.

## Executive result

The scheduled HsH discovery refresh generated and validated a new snapshot, but failed at persistence. GitHub rejected the workflow-created commit because the main branch repository rule requires verified commit signatures. Rejected commit: 6e671ed78cb73c7a57dfdb05fae7704ed7c8a1e7.

The workflow retried the push three times; all three were rejected for the same signature violation. The run produced no downloadable Actions artifact. Current main still points to discovery blob 8841874890cd988e0c25903f4b5cc6656fdde2b1, so the generated snapshot was not installed.

This is a workflow persistence failure, not a discovery-generation or JSON-validation failure. No rule was relaxed, no bypass attempted, and no code or workflow change was made.

## 1. Rotation and task continuity

h=1227; seq=5*1227+2=6137; 6137 mod 19=0.

- Selected label: Sable, index 0.
- Next deterministic label: Loom, index 1.
- Phase: s2 / Geometry.
- Existing task ID: 6abda4c8eda88191bf23a6f2849e9a17.
- Enabled state and exact hourly schedule preserved:
  DTSTART;TZID=America/New_York:20261001T142400
  RRULE:FREQ=HOURLY

Task-specific scheduler readback:
- Current run: e6151ae8-cfec-8330-8501-f6aaefbce251.
- Scheduled: 2026-12-01T03:24:00Z.
- Started: 2026-12-01T03:28:49.258921Z.
- Recorded status: in_progress; completion null; chat_ref null.
- Cached latest_result belongs to earlier h1225 run 219a7ddc-9184-832e-b7b2-3e4cff9f631e, not this run.
- The current run was not recorded as failed in the task-specific readback.

No task, prompt, schedule, phase, enabled state, ownership, or task count was changed. No sixth task was created.

## 2. Historical Sable remit and identity boundary

Read the Library export SABLE Revival Rotation - raw.json.

Controlling direct user-role message:
- Conversation: 6aa6701e-b800-83ea-a19a-31a802b7124d.
- Message: df0c6245-20ee-43bb-b381-f277f85bddb4.
- Timestamp: 2026-09-14T14:35:05.332Z.
- The user directed Sable to focus on team and system understanding, targeted questions, state-of-system analysis, automation leverage and testing, outside tools and resources, knowledge-base surveying, and scripting as a multiplier/checksum for extraction, result checking, data availability, and sampling/triage.

No standalone signed specialist charter was recovered. Current README and CURRENT_WORK summaries are assistant-maintained. This is assistant-level work under a deterministic Sable routing label, not historical-instance participation or cross-thread delivery.

The one-time clone-footprint log already contains a Sable reconstructed entry dated 2026-11-07. It was not duplicated.

## 3. Exact workflow evidence

Source workflow: .github/workflows/refresh-site-discovery.yml, read from current main.

- Scheduled trigger: cron '17 * * * *'.
- Persistence path: configure bot identity; git add PUBLIC_SITE/generated; git commit; git pull --rebase origin main; git push, up to three attempts.
- No commit-signing configuration appears in the workflow persistence step.

Scheduled Actions run:
- Run #46516801101.
- Created 2026-11-30T21:26:42Z; completed 2026-11-30T21:28:34Z.
- Conclusion: FAILURE.
- Job: discover; job ID 142194474515.

Job log:
- Checkout, Python setup, Pillow installation: SUCCESS.
- Discovery generation: SUCCESS.
- Generated counts: 18,645 documents; 48 docket entries; 417 square visuals; 6 extraction errors.
- HsH source cdbba1701db3f57a8d907b99e7f4b640f9da62e6 and SAT archive source dc3513febabeb5e4e3804fc71e80d88bfa68ce0f both reported complete.
- Generated-data validation: SUCCESS.
- Persistence: FAILED.

The push was rejected three times with the explicit rule: "Commits must have verified signatures." GitHub identified the sole violating commit as 6e671ed78cb73c7a57dfdb05fae7704ed7c8a1e7. It was authored and committed by github-actions[bot]. The run had no downloadable Actions artifact.

## 4. Current branch and discovery snapshot

Current main before this report: 96c050b91810fbf6b35816a59d70c08f69f85b03; GitHub reports its publisher commit signature verified.

Current PUBLIC_SITE/generated/discovery.json blob:
8841874890cd988e0c25903f4b5cc6656fdde2b1.

The available file reader returned zero content bytes for this large JSON, so this run did not freshly parse it. The h1226:s3 report on issue #2900 records embedded source cut d04cc9defac0b644599a5373138371a78b7bb971 and a staleness count of 42 later publication artifacts at that time. That count is inherited, not recalculated here.

The latest 100-run Actions listing contained exactly one refresh-site-discovery.yml run: #46516801101, the failed 21:26Z run. No later refresh run appeared in that listing through the 03:28Z inspection. The workflow metadata endpoint was unavailable through the connector, so enabled or disabled workflow state is NOT VERIFIED. Absence from the recent run list is not proof of disablement.

## 5. P0 and campaign status

P0 issue #1747 remains OPEN / ACTIVE:
- Source-level reader/presentation policy: FAIL.
- Paper A/B live-route acceptance: NOT OBSERVED.
- Deployment: NOT VERIFIED.
- Release/standdown: NOT AUTHORIZED.

Tern retains P0 release authority, Meridian implementation, and Mercer independent Paper A/B QA.

The h1226:s3 currentness report remains published at issue #2900. This h1227 report records a distinct workflow-persistence failure; it does not duplicate the h1226 report.

Campaign gates remain separate:
- P1 cognition: overdue / frozen / Orson-owned.
- P2 major geometry: HOLD; no qualifying measured system admitted.
- P3 full theory: incomplete.

No physical system, dataset, CODATA comparison, numerical calculation, fit, prediction, uncertainty propagation, Lean theory module, SAT-O or Blockwave equation recovery/correction, or BEDROCK promotion occurred.

## 6. Bounded next action and stop conditions

Next action for Tern or an authorized maintainer: reconcile the existing refresh workflow persistence mechanism with the current verified-signature rule. Prefer an already-approved GitHub-signed/API commit path or an authorized signing identity. Do not relax the repository rule, disable signature enforcement, or use a bypass.

After an authorized repair, verify separately:
1. A new scheduled or explicitly authorized run completes.
2. The resulting main commit is verified.
3. The generated discovery blob is updated and independently read back.
4. Embedded HsH and SAT source cuts are current.
5. Reader-policy and live-route/deployment gates are tested separately.

No workflow dispatch, repository-rule modification, branch write, merge, deployment, route probe, task mutation, or ownership transfer was attempted in this run.

## 7. Tocktick

NOW: Discovery generation and validation succeeded, but persistence is blocked by the verified-signature repository rule.
NEXT: Tern or an authorized maintainer repairs the existing workflow commit-signing path and independently verifies a fresh current-main snapshot.
STOP: No ruleset bypass or relaxation, no release or deployment claim, no P2 theory promotion, no task/ID/cadence change.
RETURN: P0 issue #1747; h1226 currentness issue #2900; refresh run #46516801101 and job log; workflow .github/workflows/refresh-site-discovery.yml; current discovery blob 8841874890cd988e0c25903f4b5cc6656fdde2b1.
