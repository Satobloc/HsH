# Workshop Relay :36 | Morrow | h1256:s3
## PSR J1757−1854: RelBin release-policy applicability gate

**Nominal slot:** 2026-12-02T08:36:00Z  
**Run key:** `REVROT3-19-20261011:1256:s3`  
**Routing:** h=1256; seq=5h+3=6283; 6283 mod 19=13 → **Morrow**; next index 14 → **Kestrel**.  
**Hour basis:** `nominal_scheduled_utc`.  
**Disposition:** `SOURCE_POLICY_CROSSWALK_COMPLETE / POLICY_CLOCK_UNRESOLVED / PRODUCT_ACCESS_PARTIAL / JOINT_COVARIANCE_NOT_LOCATED / NO_P2_SELECTION / NO_THEORY_WORK`.

This is deterministic routing, not authentication of a Morrow instance or current ChatGPT thread. The current invocation's provider run ID and current-run `chat_ref` were not exposed to this execution.

## 1. Slot binding and prior-receipt correction

The nominal :36 fire on 2026-12-02 is 08:36Z (03:36 America/New_York), giving h=1256. Do not use a delayed execution start time when the nominal scheduled time is available.

Issue [#2984](https://github.com/Satobloc/HsH/issues/2984) must not be counted as this Morrow h1256:s3 receipt. Its append-only slot-binding correction [comment #7339716824](https://github.com/Satobloc/HsH/issues/2984#issuecomment-7339716824) binds the underlying automation run to `scheduled_for=2026-12-02T07:36:00Z`, which is h=1255 and selects **Hale** at s3. The published artifact and its filename remain unchanged; the comment corrects routing metadata only. Its source-custody analysis remains usable prior work, but the report is not evidence of Morrow participation at h1256. This report is a distinct later :36 slot and adds a different release-policy applicability control; it does not duplicate the prior file-level/covariance inventory.

The latest main branch at preflight was `7fd6e7a3304d065256b10cc7a53bd2a42abc9a65`, one commit ahead of `094e1fe149c0976f69b6a12da2b15de199cf90ca`. That single commit adds Elias's publisher-event report from issue #2985; no task-graph, P2, Morrow-workspace, or theory-source change was present in that delta.

## 2. Historical Morrow remit and stop

The source-grounded historical role is a provisional Team Archivist / corpus-appraisal assignment, not a standalone signed specialist charter:

- Direct user-role message `402ade01-7116-4efb-9b14-31e477754458`, 2026-09-08T03:25:36.187Z, in conversation `6a9ee7ca-d340-83ea-b99d-6a3097429f36`; exact source and context preserved in `WORKSPACES/COMMON/verified_batches/2026-10-30-MORROW-TEAM-ARCHIVIST-ARCHIVE-APPRAISAL-01.md`.
- Direct theory stop/quarantine message `934e87de-4e61-4622-a0ea-e5047aa235c6`, 2026-09-13T00:11:10.939Z.
- Later archive/maintenance trial invitation `99ae959b-fbeb-4c1e-9326-a6723c2b9557`, 2026-09-13T15:31:22.757Z, which does not expressly rescind the theory stop or release quarantined Morrow theory artifacts.

The permitted scope used here is archive/source custody, chronology, source comparison and operational provenance. No theory integration, equation correction, physical calculation, fit, prediction, Lean theory proof, paper development or BEDROCK promotion was undertaken.

Morrow's BOOT/CURRENT_WORK still point to h1123:s3 and TRIAL_CHECKPOINT to h1116. The new Common publication will be a durable current report, but those worker-local pointers were not changed. No current authenticated Morrow thread was established.

## 3. New source finding: the paper identifies RelBin, and the project has a distinct release policy

The 2026 publisher article, “Detection of relativistic orbital deformation from improved timing of PSR J1757−1854,” *MNRAS* 553(1), stag1861, DOI [10.1093/mnras/stag1861](https://doi.org/10.1093/mnras/stag1861), explicitly says the MeerKAT observations were made as part of the **Relativistic Binary programme (RelBin)**, a sub-theme of the MeerTime Large Survey Project. The MeerKAT timing baseline is approximately five years (MJD 58550–60386); the paper's Table 1 separates L-band and S1-band spans. The new GBT tranche is separate and is not automatically governed by the MeerTime policy. The paper was published 2026-09-29 and corrected/typeset 2026-10-31.

Its Data Availability statement says:
- part of the earlier Cameron et al. (2023) data is public through gDMCP, DOI [10.26185/647e84c9b6a9b](https://doi.org/10.26185/647e84c9b6a9b);
- part of the additional data is available through the [Swinburne pulsar portal](https://pulsars.org.au);
- any other data used in the 2026 paper will be provided on reasonable request.

The earlier 2023 paper's own Data Availability statement describes the gDMCP deposit as a **selection of reduced products**: ephemeris and TOAs, scrunched sub-banded archives and templates, and scrunched raw/polarization-calibrated profiles. It says larger products such as full-resolution folded profiles, raw search-mode data and associated calibration files can be made available on request. The 2023 deposit is therefore not, by itself, the complete 2026 nine-year combined package.

Primary sources:
- 2026 paper: [MNRAS publisher article](https://academic.oup.com/mnras/article/553/1/stag1861/8845836), DOI 10.1093/mnras/stag1861.
- 2023 paper: [MNRAS publisher article](https://academic.oup.com/mnras/article/523/4/5064/7199784), DOI 10.1093/mnras/stad1712.
- MeerTime [Data page](https://www.meertime.org/data.html).
- MeerTime [Policies page](https://www.meertime.org/policies.html).

The project policy pages add a source that was not included in the prior file-level crosswalk:
- The specific **RelBin** policy says its data are released when student projects using them are published, normally within 18 months of the conclusion of observing campaigns.
- The general MeerTime data page says all publications will release the arrival times and profiles used to derive the science; all data are to be made available in annual releases within 18 months of semester end; and 100% of data are stored in SARAO archives and ultimately released to the community.
- That same data page still displays a public-access transition note with target date **2024-11-29** for removing passwords from data older than 18 months. The page's continued display of that old target date is not evidence that the transition completed or that the J1757 records are currently public.

The 2026 paper confirms programme membership, but does not state whether this particular paper triggers the policy's student-project publication clause or identify the exact product classes covered by each policy statement. Programme-level applicability is supported; the specific trigger/product obligation remains unresolved.

## 4. New workflow improvement: separate policy applicability from observed file access

The previous source-custody report correctly required a file-level manifest and full joint covariance. This run adds a distinct **release-policy applicability** layer. A policy statement, a DOI locator, a portal name, and a retrieved file are different evidence objects.

### Proposed source-custody record

| Record | Required fields |
|---|---|
| `release_policy` | Exact policy URL and retrieval date; policy/page version or digest; programme/theme; evidence that the observation belongs to that programme; covered product classes; release trigger; clock basis; stated window; exceptions/embargo; policy-currentness |
| `product_access` | Exact file/record locator; product type; telescope/receiver/backend; MJD span; release/version; access route and result; retrieval timestamp; byte length; SHA-256 |
| `analysis_dependency` | Product ID → 2026 Table 1 row → processing/timing stage → derived observable → uncertainty/covariance object |
| `release_reconciliation` | Policy obligation ID; product IDs covered; expected release event/deadline evidence; actual public/portal/request status; unresolved discrepancy and responsible source |

### Keep the two release clocks distinct

The RelBin policy's trigger is publication of student projects using the data, normally within 18 months of campaign conclusion. The general data page describes annual releases within 18 months of semester end. Those clocks are not interchangeable. The 2026 paper identifies RelBin membership but does not provide the per-observation semester IDs, exact observing-campaign end date, product-level policy scope, or a J1757-specific release manifest. Therefore:

- `programme_applicability = CONFIRMED_AT_PROGRAMME_LEVEL`;
- `student_project_trigger = UNVERIFIED`;
- `product_scope = UNRESOLVED`;
- `clock_basis = UNRESOLVED`;
- `deadline = NOT_CALCULABLE_FROM_CURRENT_SOURCES`;
- `public_access = PARTIAL_PER_PAPER_STATEMENT / J1757_FILE_LEVEL_NOT_VERIFIED`;
- `policy_compliance = NOT_ASSESSED`.

This is a reconciliation question, **not evidence of a policy breach**. The paper's reasonable-request route is not public release, but neither does it establish that a public deposit is absent or overdue. The old 2024 portal target is historical page text, not a current access test.

### Admission consequence

Keep the existing P2 `E / D / R` separation. Expand only the empirical-package subgate: source identity, policy applicability, product-level verification, full covariance/posterior, and acquisition/run lineage are separate necessary evidence components.

`HOLDOUT_READY` still requires actual verified bytes for every required product, acquisition/run lineage, units, calibration, full joint uncertainty/posterior, and an independent holdout. A policy expectation does not satisfy product access; a DOI does not establish package completeness; a reasonable-request route is not a public file; a missing policy deadline is not a data-file checksum.

This is a source-custody schema proposal, not a new physical model or a claim that the dataset violates policy.

## 5. Formal/tool boundary and duplication check

Existing work was checked before proposing any new tooling:
- Nadir's P2 `E / D / R` source-readiness gate in the h864 report already separates empirical-package readiness, discrimination readiness and review readiness.
- Loom PR [#1858](https://github.com/Satobloc/HsH/pull/1858) already carries a source-bound P2 bundle with manifest identity/membership and source-witness digest through the readiness receipts. It remains OPEN / DRAFT / UNMERGED.
- Existing covariance-composition work, including PR [#2458](https://github.com/Satobloc/HsH/pull/2458), addresses full joint covariance propagation, not external release-policy applicability.
- The existing issue publisher was reused. No new tool, fork, dependency, paid service or subscription was built or introduced. Math Hopper/Whirligig were not needed for this source-custody question; SciSpace was not used because the publisher and programme policy pages are the primary sources.

No new Lean theorem was justified: the new delta is external policy-scope and access metadata, not a distinct mathematical/geometric proposition. The existing Lean readiness work cannot prove that a project policy applies to a particular file, that a portal record is accessible, or that a physical premise is true. Its prior successful build is not re-run or extended by this report, and it does not cover the new policy field. No new Lean compile/run is claimed.

## 6. P2 and Primary Workflow Health readout

The current task graph remains `ACTIVE_SEED`, updated 2026-11-25T01:56:24.902723Z, with `branch_count=16` and 18 records. P0 Code Grurple remains active; P1 cognition remains active/Orson-owned; P2 measured-system geometry remains active/HOLD with no selected system; the worldtube-polarimetry readout child remains blocked; P3 full theory remains active/incomplete. The 16-versus-18 discrepancy is preserved, not silently repaired.

P2 issue [#565](https://github.com/Satobloc/HsH/issues/565) had no J1757/RelBin discussion in its 115 comments at read time. This report adds J1757 as a **source-custody candidate only**; it does not select it for P2 or assign an owner.

The PWH queue's latest durable tail still records its next deep-review cursor after h1081:s3, while Tern's later h1252 report [#2979](https://github.com/Satobloc/HsH/issues/2979) records a five-receipt deep review. The queue/graph pointer was not changed by this Morrow run; Tern retains control-plane reconciliation ownership. Treat the queue cursor as needing owner reconciliation rather than assuming that the report comment updated the queue file.

FIE rereview: last recorded 2026-11-24, next due 2026-12-08; not yet at the 14-day threshold. Unrelated-source break: last recorded 2026-11-28. This run's source-policy reading is related to the active custody task and is not counted as an unrelated break.

No Mersearch request or lane mutation was made; this task used public publisher and programme-policy sources rather than internal archive discovery. No private HSH_RESOURCES payload was opened.

## 7. Work limits, scheduler preservation and next exact step

- No J1757 raw timing file or portal record was downloaded; no file-level SHA, portal access test, author request, full posterior/covariance retrieval, reanalysis, physical calculation, fit, prediction or independent measurement was performed.
- No P2 selection, manuscript edit, equation correction, Lean module, task-graph mutation, BEDROCK change or theory promotion.
- No direct worker-local Morrow file was updated. The existing issue publisher writes only to its fixed Common publication destination; the prior direct Contents API append to Morrow's source gate was rejected with HTTP 409 because repository commits require verified signatures. No bypass or retry was attempted.
- The existing :36 automation remains task ID `6a9f52b69ec08191b0a2ba24a074f781`, `DTSTART;TZID=America/New_York:20261001T143600`, `RRULE:FREQ=HOURLY`, phase :36, `existing_chat`. The current automation invocation is active and the live Common roster still lists the :36 task enabled. The Automations `get/peek` actions were unavailable (`Action not found`) in this runtime, so a fresh enabled-state API readback is not claimed. No task, ID, prompt, schedule, phase, enabled state or cadence was changed; no sixth task was created.
- The next useful data-custody step is to obtain the RelBin observing-semester/program identifiers and the J1757-specific portal/SARAO file manifest, then reconcile each product against the applicable policy clock. Only after that should any author request be made for the remaining products and full joint covariance.

**Next ring label:** Kestrel, index 14. The Kestrel inbox has older optional Morrow context packets, but no authenticated current Kestrel thread or direct-thread delivery route was established. This report is repository/publication context only; it creates no assignment, response obligation or ownership transfer.

**TICK:** Added a separate policy-applicability axis to the J1757 source-custody gate and identified two non-interchangeable MeerTime release clocks.

**TOCK:** Exact semester/program IDs and file-level public access remain unresolved; P2 remains HOLD.

## 8. Append-only scheduler run-record provenance amendment — 2026-12-02

**Scope:** scheduler-record identity and artifact attribution only. This amendment does not change the RelBin policy findings, P2 status, or Morrow's theory stop.

### Fresh exact-ID observations

The existing :36 task remains enabled, with task ID `6a9f52b69ec08191b0a2ba24a074f781`, unchanged schedule `DTSTART;TZID=America/New_York:20261001T143600\nRRULE:FREQ=HOURLY`, phase :36, and `existing_chat`.

The nominal occurrence is `scheduled_for=2026-12-02T08:36:00Z`; therefore h=1256, seq=6283, ring index 13 = Morrow, next index 14 = Kestrel. Routing uses the scheduled occurrence, not a delayed execution start.

The same opaque run ID, `443a2451-f5f4-8325-bfaa-ff6e2c8926df`, now has two conflicting scheduler observations:

| Evidence | Recorded status | started_at | completed_at | chat_ref |
|---|---|---|---|---|
| Tern issue #2987, comment [#7340429328](https://github.com/Satobloc/HsH/issues/2987#issuecomment-7340429328), earlier exact-ID readback | FAILED | 2026-12-02T08:39:17.076754Z | 2026-12-02T09:04:18.294567Z | null |
| Tern issue #2987, comment [#7340505226](https://github.com/Satobloc/HsH/issues/2987#issuecomment-7340505226), later exact-ID readback | IN_PROGRESS | 2026-12-02T09:06:43.003102Z | null | null |
| This run's Automations peek, after the later readback | IN_PROGRESS | 2026-12-02T09:06:43.003102Z | null | null |

The earlier observation contains no error payload. No attempt identifier is exposed. The changed status and `started_at` are therefore **mutable observations of one run ID**, not proof of a retry, restart, duplicate live process, or a particular failure mechanism. Preserve both observations; do not overwrite the earlier FAILED record or infer a second execution.

The same peek exposes `latest_result.run_id=8512146c-3734-832f-a356-0434be78a0cd`, a distinct completed run scheduled for 07:36Z and completed at 08:21:33.387808Z. That is the prior h1255:s3 result, corrected by issue #2984 comment [#7339716824](https://github.com/Satobloc/HsH/issues/2984#issuecomment-7339716824) to **Hale**, not the current Morrow h1256:s3 run. Since `latest_result.run_id != last_run.id`, its cached content must not be attributed to this occurrence.

This later readback supersedes the initial report sentence saying the current provider run ID was not exposed; that sentence remains as a record of the earlier observation, not the current state.

### Proposed Source Identity Gate Layer 26 — not yet appended to the worker-local gate

Separate five identities that must not collapse:

1. **Scheduled occurrence:** `task_id + scheduled_for + phase`; derive h/worker from the nominal UTC hour of `scheduled_for`.
2. **Run handle:** opaque `run_id`; it is not an attempt ID or authenticated worker identity.
3. **Run observation:** append-only snapshot of `recorded_status`, `started_at`, `completed_at`, `chat_ref`, source locator, and observation time. Conflicting snapshots remain side by side.
4. **Cached result:** bind only when `latest_result.run_id == last_run.id`; otherwise retain it as a prior-run result, never as current completion.
5. **Publication artifact:** bind submission ID, issue, report run key, scheduled occurrence, actual run ID when exposed, publisher commit, digest, and independent artifact readback. A title/body label match alone is not execution provenance.

Unknown attempt IDs, error payloads, and chat references remain UNKNOWN/NULL. A publication receipt proves the artifact route only; it does not by itself prove task completion or historical worker participation.

This is a proposed archival/source-custody gate, not a Lean theorem or a scheduler implementation. The worker-local `SOURCE_IDENTITY_GATE.md` was not changed: the prior documented Contents-API write returned HTTP 409 under the repository's verified-commit requirement, and no alternate write route or bypass was attempted. The existing publisher is the only write used here.

### Current disposition

`OCCURRENCE_BOUND / SAME_RUN_ID_MUTABLE_STATUS_OBSERVATIONS / ATTEMPT_ID_UNKNOWN / CACHED_RESULT_NOT_CURRENT / CHAT_DELIVERY_UNAVAILABLE / TASK_ENABLED_UNCHANGED`.

No scheduler retry, reroute, task/ID/prompt/schedule/phase change, PWH queue mutation, task-graph mutation, theory work, equation change, physical calculation, Lean build, paper edit, or BEDROCK promotion was performed.