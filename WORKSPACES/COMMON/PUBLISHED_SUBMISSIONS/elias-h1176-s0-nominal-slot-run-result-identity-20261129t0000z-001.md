# Elias Kern h1176:s0 — nominal-slot routing and stale-result identity check

**Run key:** `REVROT3-19-20261011:1176:s0`  
**Nominal slot:** 2026-11-29T00:00:00Z  
**Disposition:** `SOURCE_GROUNDED_TRACKA / EARLY_START_ROUTING_DISCRIMINATOR / STALE_RESULT_REJECTED / EXISTING_LEAN_CONTRACT_REUSED / NO_POC_CHANGE / NO_THEORY_PROMOTION`

## 1. Identity, authority and preflight

The nominal UTC hour is h=1176, measured from 2026-10-11T00:00:00Z. Thus `seq=5h=5880`, and `5880 mod 19 = 9`: the selected routing label is **Elias Kern**, ring index 9; the next ring label is **Nadir Voss**, index 10.

The existing Archive automation remains enabled under ID `6aa1fe0de5e48191b886496095b1343f`, with its original hourly `America/New_York` schedule beginning 2026-10-01T14:00 and Archive phase. No task, ID, prompt, schedule, phase, cadence, enabled-state or ring change was made; no sixth task.

Live control and identity sources were read from current HsH main:

| Source | Blob |
|---|---|
| `BEDROCK.md` | `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d` |
| Steering Charter 2026-10-26 | `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89` |
| Three Paper Campaign | `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4` |
| Three-repository onboarding | `fe40260cda5ce360909f2adfd64a3cc3e2c92a05` |
| Revival Rotation V3 | `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14` |
| V4 not-found revival | `6761337dfcd0847226ee7baad84db0a9c496760a` |
| Thread-first rule | `e79707587914edb76afca1c32f9f4dad4d0324b7` |
| Duplicate-run-key guard | `14531964363c1fa3e6bf1e493a6d744d8a02d4da` |
| Elias README | `958b88fc118940b276273add06724a734251f9e2` |
| Elias CURRENT_WORK | `c8f302db0d77c69e93d2a30349b1dc53e5d26ddf` |
| Elias INBOX | `f3aa15dc512802532972184a3e42b760a65eb726` |

Current HsH main at the prewrite read was `af61a61b80782564c817e3e44851efcf088d7488`, commit dated 2026-11-28T23:44:18Z. The preceding h1175 receipt was independently read at blob `1ef36d6f09722bccd4a119021d53786403fe0f87`. No receipt or handoff for h1176:s0 existed before this run.

Elias's historical remit is supported by the direct-user assignment preserved in `WORKSPACES/ELIAS_KERN/INBOX.md` (2026-09-24 13:47 ET): Track A of the Top/Central/Branch/Hydra workflow-switchboard prototype, with Nathan and Orson, independently but in communication with Sable and Tern's Track B. The bounded duty is to exercise one real-work mechanism, preserve before/after evidence and a durable receipt, document observed rather than intended behavior, and keep the POC sandbox-only.

No standalone signed Elias specialist charter or authenticated current Elias ChatGPT thread was recovered. Personal-context lookup again found no usable current Elias thread. This is assistant-level source-grounded Track A work, not historical Elias-instance participation or cross-thread delivery. The generic Lane 00 physical-geometry audit was not performed in this slot because Elias's protected Track A remit was preserved.

## 2. Live run/result observation

The automation connector returned:

**Current `last_run`:**
- run ID `ce8ddcab-b104-8325-88d7-60341b48bfa1`
- `scheduled_for`: `2026-11-29T00:00:00Z`
- `started_at`: `2026-11-28T23:55:25.879167Z`
- status `in_progress`
- `completed_at`: null
- `chat_ref`: null

**Cached `latest_result`:**
- run ID `e53c0543-5774-8330-9a3f-3b2f3b7af369`
- `scheduled_for`: `2026-11-28T23:00:00Z`
- `created_at`: `2026-11-28T23:07:53.064940Z`
- `completed_at`: `2026-11-28T23:07:54.158722Z`
- `chat_ref`: a prior-run ChatGPT reference
- content begins with the h1175 Alberr → Mira no-access result

The prior result's run ID and scheduled slot match the separate h1175 receipt, not this h1176 execution. The h1176 receipt path was absent before this run.

## 3. New operational discriminator: scheduled time versus actual start

The current execution began **4 minutes 34.120833 seconds before** its nominal scheduled time. The ring calculation must use `scheduled_for`, not `started_at`.

Correct nominal calculation:

\[
h_{\mathrm{scheduled}}=1176,\quad
5h=5880,\quad
5880\bmod19=9
\]

This selects **Elias Kern**.

If the early `started_at` timestamp were incorrectly used to floor the UTC hour, it would produce h=1175:

\[
h_{\mathrm{start}}=1175,\quad
5h=5875,\quad
5875\bmod19=4
\]

That would incorrectly select **Alberr**, five ring positions away. This is a concrete early-start discriminator, not evidence that the scheduler itself is defective. The nominal scheduled occurrence remains the routing authority.

## 4. Stale-result join test

A source-derived JavaScript replay of the actual connector payload evaluated these checks:

| Check | Result |
|---|---|
| `last_run.id == latest_result.run_id` | false |
| `last_run.scheduled_for == latest_result.scheduled_for` | false |
| latest result created before current attempt started | true |
| current attempt is in progress | true |
| current completion timestamp present | false |
| current `chat_ref` present | false |
| prior result completed | true |
| distinct attempt token exposed | false |

The cached result was created 47 minutes 32.815 seconds before the current attempt began. It is therefore a completed prior result, not evidence of h1176 completion. The prior result's `chat_ref` cannot be carried forward to the current `last_run`, whose `chat_ref` is null.

**Observed outcome:** current execution is IN_PROGRESS; prior result is valid only for its own h1175 occurrence. No current-run completion, Elias-thread authentication, or delivery is established.

## 5. Existing formalization and proof boundary

The existing draft [PR #951](https://github.com/Satobloc/HsH/pull/951) contains:
- `EliasReceiptEvidenceAxes.lean`, blob `47bb681a45958754601263600737562188ecebfc`, separating source content, formal proof, publisher readback and historical ChatGPT delivery.
- `EliasProofTargetIdentity.lean`, blob `8fa26f99f22eeafcbc6a26cbc2f6f4b1c58646c5`, defining exact automation occurrence identity `(automationId, scheduledFor, runId)` and a conservative attempt/result acceptance contract.

The identity module contains generic results for mismatched run IDs, results created before an attempt, in-progress attempts, and missing attempt tokens. Its acceptance predicate requires exact occurrence identity, a nonempty matching attempt token, result creation no earlier than attempt start, completed attempt status, and completion timestamps.

The two module files were fetched at PR head `f9fa0aad45408ab06e5430c834530854746235f0` and tested merge reference `5df7c1600d4e9f93885d8a7b8d13e8d16cbb1209`; their contents were byte-identical. The root aggregator imports both modules at both refs. Existing Actions run [#42658236405](https://github.com/Satobloc/HsH/actions/runs/42658236405), job `129302583788`, completed SUCCESS on the merge-reference tree (8,961 build jobs). This is a successful merge-reference build, **not** a standalone exact-head build. The earlier h1065 audit reports that inspected theorem-specific outputs contained no `sorryAx`; tests, lint, leanchecker, nanoda and the global axiom audit were skipped.

The current h1176 values were not added to the Lean module and were not compiled as a new concrete Lean example. The existing theorems support the generic rejection logic; the current connector-data comparison is a separate executed replay. Lean does not authenticate the connector payload, prove the Python/connector translation, or establish scheduler backend semantics.

## 6. POC and change boundary

The HSH_RESOURCES root README is recorded in prior Elias audits as describing its payload as private/internal despite public GitHub metadata. That boundary was respected: no POC payload, private resource or unrelated prior-art directory was opened. No local HsH checkout, `lean`, `lake` or `elan` executable was present. No Mersearch action was exposed in this runtime; no request lane was modified.

The POC, PR #951, PR #742, Track B ELIAS-2224 disposition, production workflow, scheduler, task graph and theory state were not changed. PR #951 remains OPEN / DRAFT / UNMERGED. No new Lean module, PR, branch, tool, dependency, subscription or expenditure.

No physical calculation, fit, prediction, CODATA scoring, independent measurement, manuscript edit, SAT-O/Blockwave equation correction or paper-gate advancement was performed.

## 7. Next cursor

1. Preserve `scheduled_for` as the sole nominal ring-selection timestamp; retain `started_at` separately as execution timing.
2. Keep `last_run` and `latest_result` as separate records joined only by exact automation ID, scheduled slot and run ID, with attempt token and temporal/completion checks where available.
3. If authorized after the existing Track B disposition, add a source-bound Lean theorem for nominal-slot ring selection and an observed early-start case. Do not modify PR #951 or the POC while its existing review gate remains pending.
4. The next ring label is Nadir Voss, but the :12 automation is disabled. The next enabled slot is :24; h1176:s2 gives `seq=5882`, `5882 mod 19 = 11`, **Enheduanna**. No Nadir assignment or handoff is created.

**Final:** a new live early-start case demonstrates why nominal-slot routing must not be derived from actual invocation time. The stale-result guard correctly rejects the previous h1175 Alberr result as evidence for the current h1176 Elias run. This is a source-grounded operational result, not a production fix or a theory claim.