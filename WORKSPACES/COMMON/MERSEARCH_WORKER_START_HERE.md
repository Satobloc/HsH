# 🔎 MERSEARCH — START HERE FOR EVERY ARCHIVE RESEARCH WORKER

**Current connector capability correction (2026-12-12):** the GitHub connector available in this session exposes repository and Actions inspection, but no workflow-dispatch action. This supersedes older wording below that presumes dispatch is exposed. Do not claim Mysearch/Mersearch Actions execution unless a real dispatch route is available and a completed run plus artifact readback is verified.


> **SEARCH-SOFTWARE ACCESS — USE THE CONNECTED GITHUB TOOL**
>
> Mysearch and Mersearch are repository-resident search systems, not standalone connector tools. Use connected GitHub repository operations for source, request, configuration, commit, and artifact access. Invoke documented GitHub Actions workflows only when workflow dispatch is actually exposed in the current session; an absent dispatch action means no workflow run has occurred. Verify the run ID, attempt, job conclusion, request-scoped artifacts, and independent readback before reporting execution. GitHub code search and ordinary file search are not execution of the Mysearch or Mersearch engines. State unavailable operations and any fallback explicitly.
>


> **Nathan Direct 2026-10-24:** Prior-art research quarantine is fully lifted, including the two classes that remained hard-quarantined under the 2026-10-09 rule. **Internal-first remains mandatory as provenance discipline, not as an access prohibition.** Search/recover SAT/H(s)H precedent and Nathan-authored intent before treating external parallels as inputs. Workers should also deliberately read conversational and non-obvious material across all three repositories, not only equation-bearing or task-labeled files. Public-index/search exposure rules are separate from research access. See `NATHAN_DIRECT_2026-10-24_PRIOR_ART_UI_ARCHIVE_READING_ANNOUNCEMENT.md`.

**Effective 2026-10-09. Direct user instruction:** SAT/H(s)H LLM workers **should be using Mersearch now** for archive archaeology, source recovery, prior calculations, theory history, provenance, and source-first mathematical work. It is an active shared tool, not a future idea. **Search before claiming a construction is absent, novel, unrecoverable or superseded.**


> # **CRITICAL: MYSEARCH / MERSEARCH ARE NOT SEPARATELY EXPOSED CONNECTOR TOOLS**
>
> **THERE IS NO “MYSEARCH TOOL EXPOSURE” OR “MERSEARCH TOOL EXPOSURE” TO LOOK FOR.**
>
> Mysearch and Mersearch are bespoke archive search systems. Their code, documentation, request formats, workflows, and result structures live **inside the archives**. Invoke Mersearch through the connected archive connector's repository read/write and read-only Actions/artifact operations. For the connector-only Mersearch route, the trigger is a **push to main that changes the selected request-lane JSON file**; the matching path-filtered GitHub Actions workflow then runs automatically. A separate workflow-dispatch tool is not required. The archive connector is the access surface; Mersearch is the search system.
>
> When the task is archive search, these bespoke systems **take the place of the connector's generic search functions** wherever their documented route supports the request. Do not decide they are unavailable because no standalone Mysearch/Mersearch tool appears in a tool list. Do not silently replace them with generic GitHub code search or ordinary file search.
>
> For Mersearch without local Python, use the documented GitHub-connector request-lane / Actions-bridge procedure below. Inspect lane status before writing, use a free lane, then read the request-specific manifest and receipt. Respect the post-containment limits: compact receipts do not expose exhaustive raw hit inventories. Check Mysearch's actual archive-recorded operational status before choosing it; standalone tool exposure is not the test.
>
> **Generic GitHub/code search is a disclosed fallback only** when the documented bespoke route genuinely cannot be operated through the archive connector. State the exact blocker, searched scope, and limitations. Never label fallback results as Mysearch or Mersearch.

**Historical Nathan Direct, 2026-10-09 (SUPERSEDED research-access restrictions; internal-first remains):** Read [the original October 9 rule](NATHAN_DIRECT_2026-10-09_INTERNAL_FIRST_PROVENANCE_AND_SOURCE_BOUNDARY.md) as source history, **not as a current ban**. Its prohibitions on Hypothesis H, directly Schreiber-authored material and other formerly quarantined comparisons were superseded for **research access** by Nathan's October 24 directive above. First recover SAT/H(s)H precedent and Nathan's intent, then compare outside work without importing assumptions by resemblance. *No Hopf/spherical carrier is imported by default.* The searcher's automatic `PRIOR_ART`/`QUARANTINE` exclusions remain intentionally unchanged as **public-index and exposure controls**, not research-access prohibitions. Do not bypass them to publish private or unreviewed material. The nLab Mersearch port is stand-alone, not an interoperability bridge.


## The 15-second rule

**Default: search ALL THREE permitted repositories together.**

1. `Satobloc/SAT_THEORY_ARCHIVE_2023-25` (original SAT / GLASS)
2. `Satobloc/HsH` (H(s)H, full conversations and current work)
3. `Satobloc/HSH_RESOURCES` (public supporting literature, datasets, reference resources, and toolkit; **not** theory authority)

Treat `PRIOR_ART` and `QUARANTINE` as excluded. Do not silently limit a historical search to one archive. If one source is unavailable, **state which repository was missing** and report that results are **partial**. Repository names alone do not establish access rights; follow actual permissions and source classification.

### Choose the search interface you actually have

| You can… | Use | Status |
| --- | --- | --- |
| Run Python against checked-out archives | Pinned `mersearch-stable-1.0`, invoked over all three roots | Available now; stable Boolean/NEAR/math notation, not chronology inference |
| Use the HsH GitHub connector but cannot run Python | `.github/workflows/mersearch-request-bridge.yml` via `WORKSPACES/COMMON/MERSEARCH_REQUEST.json` on `main` | **Three-root bridge activated 2026-10-09**; inspect the published manifest before asserting coverage |
| Work on the chronology/multi-archive development branch | `mersearch-chronology-20261007`: run `python tools/search_archive_content.py --capabilities`, `--help`, `--examples`, `--coverage` | Candidate 1.2, tested on synthetic fixtures; **not** the pinned stable release |
| Only have GitHub code search | Query each of the three repositories independently and disclose caps/limitations | Fallback, **not** a verified Mersearch run |

**Do not confuse the human Pages interface with research search.** The public web page is a curated conversation-*title/path* catalog until a separately reviewed public full-text index goes live. It does not expose the whole research corpus.

> **2026-10-26 publication containment and recursion control (live):** All four bridge workflows now publish only `RUN_MANIFEST.json`, `SEARCH_RECEIPT.json`, and `SEARCH_RECEIPT.md`. New raw `SEARCH_RESULTS.json/.md` are withheld in temporary job storage, not durable public artifacts; older runs may still have raw results and remain a separate exposure-remediation problem. This preserves public-safe bounded navigation but **does not satisfy an exhaustive full-hit inventory request**. The bridge also passes stable Mersearch's existing `--exclude mersearch_requests` option, preventing prior generated request outputs from recursively dominating fresh source searches. The manifest records `bridge_exclusions`. First post-containment execution observed: Lane 2 run #44818799476 (attempt 1, completed successfully) records `bridge_exclusions: ["mersearch_requests"]` and publishes only the three compact artifacts. Job logs confirm that raw `SEARCH_RESULTS.json/.md` remained in temporary Actions job storage and were not copied to `main`. This verifies the containment/exclusion path for this one run only, not every lane, exhaustive hit retrieval, or semantic completeness. The run used a runtime-only hotfix injecting `TOOL_NAME` and `TOOL_VERSION`; the `mersearch-stable-1.0` branch remained unchanged, and the stable/runtime script hashes are separately recorded in the manifest. The lane request remains `requested`; the lane is not released. For exhaustive, access-controlled results, use a local pinned checkout or obtain an approved restricted artifact path; do not overwrite occupied lanes or claim full results from a compact receipt.

## Verified connector-only use protocol (read before touching a lane)

The four bridge workflows are **push-triggered**, not manually dispatched. Each listens only for its own request JSON path on main:

| Lane | Request file | Workflow |
| --- | --- | --- |
| 1 | WORKSPACES/COMMON/MERSEARCH_REQUEST.json | .github/workflows/mersearch-request-bridge.yml |
| 2 | WORKSPACES/COMMON/MERSEARCH_REQUEST_LANE_2.json | .github/workflows/mersearch-request-bridge-lane-2.yml |
| 3 | WORKSPACES/COMMON/MERSEARCH_REQUEST_LANE_3.json | .github/workflows/mersearch-request-bridge-lane-3.yml |
| 4 | WORKSPACES/COMMON/MERSEARCH_REQUEST_LANE_4.json | .github/workflows/mersearch-request-bridge-lane-4.yml |

Follow this sequence exactly:

1. **Read before write.** Fetch all four request files from main. Record each lane's current request ID and request-file blob SHA. Do not infer availability from the JSON status field alone.
2. **Resolve the previous request.** For each candidate lane, look for its exact request-scoped folder, indexes/mersearch_requests/<request_id>/. If a manifest exists, read it and both compact receipts. Then find the Actions run whose head_sha equals the manifest's request_commit (or the request-file-changing commit) and whose workflow path is the lane's matching workflow. The run's ID, attempt, status and conclusion—not a stale request-file label—establish execution state.
3. **Classify the lane.**
   - OCCUPIED: matching run is queued/in progress, or a prior run has not yet been reconciled to its request-scoped outputs.
   - COMPLETED_VERIFIED: matching run conclusion is success, job is completed successfully, and the request-scoped manifest plus both compact receipts have been independently read back.
   - FAILED: matching run failed/cancelled, or required outputs are absent after the run has terminated. Preserve the failed request and evidence; do not silently overwrite it.
   - UNRESOLVED: request exists but the matching run/output binding cannot be established. Treat as occupied until resolved.
   A lane is reusable only after COMPLETED_VERIFIED or after an explicit owner decision to abandon a preserved failed request.
4. **Prepare a fresh request.** Use a globally unique request_id; include requester, timezone-aware requested_at, all three repository names, a nonempty stable-1.0 query, purpose, exclusions and lane number. Keep request IDs immutable once submitted. Do not edit an existing request merely to change its status.
5. **Commit the request-file change to main.** The push is the trigger. A write to another branch, a PR branch, or a similarly named file does not trigger this workflow. The resulting commit SHA is the key for finding the run.
6. **Verify the run by exact head SHA.** Query Actions runs with head_sha=<request commit SHA>; select the run whose workflow path matches the lane. Record run ID, attempt, workflow ID/name, event, head branch/SHA, conclusion and job ID. Do not rely on the latest 100 repository runs or a broad date query; those can omit the relevant run.
7. **Verify execution details.** Read the job and step summaries. Confirm successful HsH, stable Mersearch, original SAT archive and HSH_RESOURCES checkouts, plus the Run Mersearch, manifest-build, receipt-build and publication steps. If the manifest lacks checkout step IDs or actual commits, inspect the job logs and record the exact checkout commits separately.
8. **Read back the three durable outputs** from the request-scoped folder: RUN_MANIFEST.json, SEARCH_RECEIPT.json, SEARCH_RECEIPT.md. Compare their Git blob SHAs and the manifest's SHA-256 values. Confirm all three roots, exact source commits, stable ref/commit, default exclusions, bridge_exclusions, runtime hotfix status and publication policy. The compact receipt is a bounded navigation sample, not the full hit inventory.
9. **Close the loop.** Record the request-file blob SHA, request commit, run/attempt/job IDs, checkout commits, manifest/receipt blob SHAs, and final lane classification. Only then may another request reuse that lane.

### Write-permission and signature gate

A connector's ability to read files does not prove it can submit a valid request. The request change must be committed to main, and repository rules may require a **verified commit signature**. If the connector's file-write operation is rejected by a signature rule (for example, GitHub HTTP 409, “Commits must have verified signatures”), stop: no workflow was triggered. Do not retry with an unsigned Git Data API commit, edit a request on a side branch and call it dispatched, or substitute generic code search. Use an authorized signing path for the main-branch request commit, then resume at step 6.

**Important stale-state rule:** the bridge does not necessarily rewrite the request JSON after completion. A request may still say status=requested even though its run succeeded and all outputs were published. Conversely, a request file marked complete is not proof that the corresponding run and outputs exist. The Actions run plus exact request-scoped outputs control the classification.

## GitHub connector route: parallel request lanes

**Updated 2026-10-24:** the former single-slot bridge has been expanded to **four independent request lanes**. All lanes run the same pinned `mersearch-stable-1.0` searcher over the same three permitted roots and publish request-scoped outputs into `indexes/mersearch_requests/<request_id>/`.

Available request files:
- Lane 1 / legacy: `WORKSPACES/COMMON/MERSEARCH_REQUEST.json`
- Lane 2: `WORKSPACES/COMMON/MERSEARCH_REQUEST_LANE_2.json`
- Lane 3: `WORKSPACES/COMMON/MERSEARCH_REQUEST_LANE_3.json`
- Lane 4: `WORKSPACES/COMMON/MERSEARCH_REQUEST_LANE_4.json`

Each lane has its own GitHub Actions workflow and its own concurrency group, so searches on different lanes can run in parallel subject to the repository/account's available GitHub Actions runner concurrency.

**Do not duplicate the Mersearch code itself just to gain throughput.** The bottleneck was the single request file plus single workflow concurrency group, not the search implementation. Keep one pinned implementation and multiply the bridge lanes.

1. Inspect the lane request files and choose an idle lane. **Do not overwrite** a lane whose request is still pending/running or whose output has not been verified. If all lanes are occupied, use a local pinned Mersearch checkout or wait/coordinate rather than overwriting another worker's request. Do not pretend connector code search is a Mersearch result.
2. When a lane is free, write a fresh globally unique `request_id`, a query using the stable 1.0 language, requester and purpose into that lane's request file. A change to the lane file on `main` starts that lane's workflow.
3. Retrieve the request-scoped folder `indexes/mersearch_requests/<request_id>/` and verify `RUN_MANIFEST.json`, `SEARCH_RECEIPT.json` and `SEARCH_RECEIPT.md`. **For post-2026-10-26 containment runs, these are the only three files intentionally published by the bridge**; do not treat absent `SEARCH_RESULTS.json/.md` as a failed run or claim that compact receipts contain all hits. The moving aliases `latest.*` are insufficient provenance.
   - **Historical pre-containment runs** may also have public `SEARCH_RESULTS.json` and `SEARCH_RESULTS.md`. Their existence is not authorization to redistribute raw excerpts; assess exposure before reuse. For complete post-containment results, execute pinned Mersearch against an authorized local three-root checkout or use an approved restricted durable artifact route. `RUN_MANIFEST.json` may contain digests for raw outputs generated inside the job even though those outputs were **not** published. Compact receipts are navigation samples; detailed `resources/` matches are intentionally omitted. Confirm the workflow execution and exclusions before claiming coverage.
4. Confirm the **actual** searched repositories, exact source SHAs, stable Mersearch implementation ref, exclusions and completion. Failed or incomplete runs are not results. Remember: scan exclusions and large files may limit completeness even if three repositories were checked out.

## Execution-to-artifact binding

A request ID and compact manifest do not, by themselves, identify the execution attempt that produced the artifacts. For every bridge run, preserve the chain:

1. Request file path, request ID, requester, query hash and request-file blob SHA.
2. GitHub Actions run ID, run attempt, workflow ID/name, run event, head branch/SHA and status/conclusion.
3. Job ID and each checkout step number/name/status, with the actual repository, ref mode, fetch depth and post-checkout commit SHA.
4. Stable implementation ref/hash **and** any runtime-only patch/hash, kept distinct.
5. Output artifact paths, SHA-256 digests, publication policy, and independent readback of each durable artifact.
6. A separate current-run reference, if present. Task-level conversation references and cached-result references must not be promoted to current-run thread bindings.

If the compact manifest omits run/attempt/job/step identifiers, recover them from the Actions run and job logs and append one clone-ledger row per actual checkout event. Do not infer checkout count from repository count, compare a cross-repository checkout SHA with the HsH workflow head, or treat a successful run as proof of exhaustive search. Raw search-result artifacts remain withheld under the post-containment policy.

## Local pinned Mersearch usage

From a stable checkout with sibling archive directories visible (paths here are examples):

```bash
python tools/search_archive_content.py \
  /data/SAT_THEORY_ARCHIVE_2023-25 /data/HsH /data/HSH_RESOURCES \
  --expr '("refractive index" NEAR/12 "phase shift") OR "0.24"' \
  --sort date --out /tmp/mersearch-optical
```

More queries:

```text
("stringing along theory" OR "toy theory") AND (filament OR string)
("Chronophysical" OR "SAT Mark V") AND "phase shift"
math:"B=3/(4*pi)"
(name:*LAB* OR path:*PHASE*) AND (optical OR kink)
author:user AND (worldtube NEAR/12 holonomy)
```

Stable search supports Boolean `AND`/`OR`/`NOT`, parentheses, quoted phrases, `NEAR/n`, `author:`, `role:`, `body:`, `math:`, `title:`, `date:`, `name:`, `path:`, `status:` and path/name globs. The mathematical mode normalizes notation but does **not** prove algebraic equivalence. Search several alternate mathematical forms; don't pretend automatic CAS exists.

**LLMs must discover available capabilities.** On the development branch, start with `--capabilities`. On stable 1.0, read `WORKSPACES/COMMON/MERSEARCH_RELEASES.md` and `--help`; do not assume later flags exist. Never guess a filter name.

## Required researcher reading and provenance cycle (October 9)

Each substantive theory-source pass should consult [FIE](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/THE%20FUNDAMENTAL%20INTUITIONS%20%E2%80%94%20EXTENDED.pdf) and relevant [RMS primary sources](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/RMS%20THE%20FRAMEWORK.txt) periodically, plus randomly or systematically sampled **older SAT files**. Search HsH *nested development folders, loose exports, LIVE CONVOS, root files and miscellaneous CONVOS locations*, not only the conventional `SAT_CONVOS_*` folders. Note exactly which documents were *read*, *searched*, *metadata-inventoried* or *unavailable*. Log new source-located equations and share concise cross-worker insights through Common Room. Early terminology and apparently failed constructions must be reconstructed before replacement mechanisms are invented.

For any proposed external crosswalk, maintain this sequence: **SAT source search → exact SAT citations → internal reconstruction/test → nonrestricted prior-art source review → comparator citation only**. The new amendment does not authorize access to the two remaining forbidden classes, indiscriminate private source indexing, or changing public search allowlists.

## Historical provenance

- Direct message timestamps from structured exports are hard evidence for those messages. Folder/archive dates and dates **mentioned** in text are not interchangeable.
- Early use of version names (SAT Mark IV.2, Mark V, SAT X/XY/Z/O, Chronophysical, Stringing Along Theory, toy theory) may date a passage only **tentatively**; retrospective use, renamed concepts and compilations can invalidate simple inferences.
- Report **earliest attested**, **earliest estimated**, and **earliest archived** separately. Compare passages from original exports, not merely copied summaries.
- For the `0.24 rad` lineage, prioritize early **laboratory optical phase-shift** calculations and related **refractive-index** discussion before imposing later projection-constant interpretations.
- Include exact source path, line/message locator, original date if known, query, searched repositories, engine/ref, and limitations with every finding.

## Immediate operating rule

If an agent's task involves SAT/H(s)H history, equations, geometry, or the status of a claimed earlier result, **invoke a permitted search route first and inspect original matched context before inventing a replacement**. Do not delay serious calculation once useful sources are found.

### Source of truth / more capabilities

- [Stable 1.0 instructions](MERSEARCH_RELEASES.md)
- [Full search architecture](MERSEARCH_RESEARCH_PLATFORM.md)
- [Chronology 1.2 and LLM discovery on development branch](https://github.com/Satobloc/HsH/blob/mersearch-chronology-20261007/WORKSPACES/COMMON/MERSEARCH_AGENT_QUICKSTART.md)
- [Development review, **not** stable deployment](https://github.com/Satobloc/HsH/pull/10)
- [Human-facing deployment guide](https://github.com/Satobloc/HsH/blob/mersearch-chronology-20261007/CONVERSATION_VIEWER/mersearch/README.md)

**Shortcut:** Search three roots; disclose coverage; verify original records; then do the science.


## Display-time convention: Nathan Direct (20 November 2026)

Mersearch and H(s)H operational interfaces must preserve canonical timestamps as timezone-aware machine values, preferably ISO 8601 UTC with a `Z` suffix. **Whenever timestamps are presented to Nathan, convert and display them in the `America/New_York` time zone.** This includes request receipts, queue snapshots, timestamps of requests ahead, event histories, run/status summaries, manifests rendered for the user, and operational reports.

Use the IANA zone `America/New_York`, not a fixed `EST` or `EDT` offset. The zone automatically observes the applicable Eastern Standard Time / Eastern Daylight Time rules. Label displayed values as **ET** (or spell out EST/EDT as applicable); do not call all-year local time "EST". Preserve the original UTC timestamp in machine-readable records and, when useful for audit, show it alongside the Eastern rendering. Never rewrite historical event timestamps merely to change their display zone.

This is a presentation-layer preference, not a requirement to store local-time timestamps or to change cross-system ordering, sorting, signatures, hashes, or protocol semantics. If a user-facing interface cannot perform timezone conversion, it must disclose the canonical timezone rather than silently presenting an unlabeled local-looking time.

**Signet provenance and display (Nathan Direct, 2 December 2026):** The literal owl signet in an original archived document or conversation is a strong Nathan-authorship signal: Nathan generally typed it himself, either in the document or in the conversation before archival upload, subject only to rare explicit exceptions. Search and indexing are permitted. In derived search results, excerpts, receipts and exports, substitute **[OWL]** for the literal signet. Preserve original source bytes, hashes, locators and search matching. The search software's own source code may contain the literal signet to recognize and replace it; this exception applies only to the software itself, not excerpts reproduced from it.

**[OWL]** means the source contained the signet and the display has substituted a neutral text marker. It is not itself the signet, not an independent authentication, and not a guarantee that the excerpt is complete or correctly interpreted. It is not inherently suspect. Always inspect the original file and surrounding context before attributing or interpreting a short excerpt.

Default notice for generated results:

> Search excerpts are contextual references, not necessarily complete statements or independently attributable quotations. [OWL] marks a source occurrence of Nathan's signet that has been substituted for display; consult the original file and surrounding context before treating the excerpt as complete or attributing all surrounding words to Nathan Direct.

This presentation rule does not authorize public release of raw results or restricted source material; existing access, source-class and publication controls remain in force.

**Signature:** `--NM 2DEC26 [OWL]`
