# Mersearch Releases and Worker Quick Start

> **SEARCH-SOFTWARE ACCESS — USE THE CONNECTED GITHUB TOOL**
>
> Mysearch and Mersearch are repository-resident search systems, not standalone connector tools. Use connected GitHub repository operations for source, request, configuration, commit, and artifact access. Invoke documented GitHub Actions workflows only when workflow dispatch is actually exposed in the current session; an absent dispatch action means no workflow run has occurred. Verify the run ID, attempt, job conclusion, request-scoped artifacts, and independent readback before reporting execution. GitHub code search and ordinary file search are not execution of the Mysearch or Mersearch engines. State unavailable operations and any fallback explicitly.
>


**Status:** ACTIVE  
**Canonical architecture:** `WORKSPACES/COMMON/MERSEARCH_RESEARCH_PLATFORM.md`  
**Stable worker release:** **Mersearch / Mercer_Searcher 1.0**  
**Stable ref:** `mersearch-stable-1.0`  
**Pinned commit:** `89933c358b67ccbfbbaa680aadeb1f35d22d91b2`  
**Release basis:** last runtime-green synthetic acceptance state before experimental API/facet/result-mode development began.

## Release policy

Workers should use a **named stable Mersearch ref**, not assume repository `main` is production-safe.

- Stable branches/refs are immutable release baselines unless an explicitly documented emergency correction is required.
- New features develop separately and are promoted only after compile, deterministic acceptance, and appropriate real-corpus smoke tests.
- Each promotion receives version notes here before workers are told to adopt it.
- A newer version does not retroactively change the interpretation of older search results.
- Query/output changes that can alter research retrieval must be called out explicitly.
- `main` may contain development work and must not be treated as the worker release merely because it is newer.

## 1.0 — GREEN BASELINE

### Identity

- Tool self-name: `Mercer_Searcher_1.0`
- Stable branch: `mersearch-stable-1.0`
- Commit: `89933c358b67ccbfbbaa680aadeb1f35d22d91b2`
- Core: `tools/search_archive_content.py`
- Acceptance fixture: `WORKSPACES/MERCER/test_mercer_searcher_1_0.py`
- Topic config example: `WORKSPACES/MERCER/search_topics_derivation_chain.json`

### Validated capabilities

The 1.0 acceptance contract covers:
- Boolean `AND`, `OR`, `NOT`;
- implicit AND;
- parentheses and precedence;
- quoted phrases;
- `NEAR` with configurable default window;
- inline `NEAR/n`;
- reported closest token distance;
- `author:`, `role:`, `title:`, `date:`, conversation/CID and lexical-status fields;
- explicit `body:`;
- `name:`, `path:`, `ext:`, `kind:/type:`, `has:`;
- shell-style filename/path globs including `*` and `?`;
- quoted Unicode fields;
- date range filters;
- deterministic sorting;
- default exclusion of `QUARANTINE` and `PRIOR_ART`;
- conservative `math:` notation normalization;
- JSON, JSONL, CSV and Markdown output;
- optional topic enrichment / co-occurrence graph.

The final synthetic acceptance run for this pinned state was green.

### Important 1.0 limits

1. **Do not call `math:` algebraic equivalence.** It normalizes notation only. It intentionally does not infer that `4*pi*B=3` is equivalent to `B=3/(4*pi)`.
2. **Do not infer supersession/currentness from chronology.** Search dates and lexical status signals are retrieval aids.
3. **Do not infer PDF→TXT ancestry from filenames.** `has:text-source` describes the indexed record, not a proven representation relationship.
4. **Do not assume duplicate exports are canonicalized.** Conversation-family/branch/snapshot relation work is not yet integrated into 1.0 search presentation.
5. **Do not treat `--limit` as a separately reported total-hit count.** Stable total/pagination/facet response work belongs to development after 1.0.
6. **Do not use 1.0 as a public unrestricted backend.** Public corpus allowlisting/API hardening is development work.
7. Search hits do not establish theory correctness, mathematical correctness, physical correctness, provenance authority or endorsement.

## Worker invocation

From a checkout of the stable ref:

```bash
git fetch origin
git switch mersearch-stable-1.0
python tools/search_archive_content.py . --expr 'author:user AND (holonomy NEAR/12 glitch)' --out /tmp/mersearch
```

Filename/inventory-style retrieval:

```bash
python tools/search_archive_content.py . --expr 'name:*26.txt OR name:26*.txt' --sort path --out /tmp/mersearch-files
```

Math-notation retrieval:

```bash
python tools/search_archive_content.py . --expr 'math:"B=3/(4*pi)"' --out /tmp/mersearch-math
```

Derivation-chain archaeology starter:

```bash
python tools/search_archive_content.py . \
  --expr '("star shaped" OR "star-shaped" OR "derivation star") AND (derivation OR map OR constants OR closure)' \
  --author user \
  --topic-config WORKSPACES/MERCER/search_topics_derivation_chain.json \
  --sort date \
  --out /tmp/mersearch-derivation
```

Workers should inspect the result provenance and representative raw hits before publishing a conceptual chronology.

## Outputs

Each run writes:
- `SEARCH_RESULTS.json`
- `SEARCH_RESULTS.jsonl`
- `SEARCH_RESULTS.csv`
- `SEARCH_RESULTS.md`

For reproducible research, preserve:
- query;
- stable Mersearch ref/version;
- searched repository/source commit(s);
- roots and exclusions;
- topic config, if any;
- output manifest;
- any subsequent human provenance review.

## Development line after 1.0

Current development on `main` includes/targets:
- file-vs-record result modes;
- facets;
- total results before truncation;
- stable machine/API response schema;
- backend/API adapter;
- research frontend;
- conversation-family relation annotations;
- mathematical expression extraction and structural/CAS search;
- source-representation graph;
- chronology/history mode;
- public allowlisted profile.

At the time this release note was created, the latest experimental machine-output patch on `main` had a syntax regression and was **not green**. This is exactly why the stable release is pinned separately. Do not adopt development changes until a later release note says they passed.

## Connector bridge operational verification — 2026-11-28

A fresh three-root Lane 2 execution has been verified end to end against the current bridge implementation:

- Request ID: ariadne-sat-equation-source-sweep-20261128t0340z-001
- Request file: WORKSPACES/COMMON/MERSEARCH_REQUEST_LANE_2.json
- Request-file-changing commit / Actions head SHA: 88907956d6fbda675309aec45155ae3b7c551675
- Workflow: Mersearch Request Bridge Lane 2; workflow ID 395264519
- Actions run: 46103739394, attempt 1; conclusion success
- Job: search, ID 140851737941; conclusion success
- Run started: 2026-11-27 22:37 ET; completed: 2026-11-28 02:40 ET
- Request-scoped outputs: indexes/mersearch_requests/ariadne-sat-equation-source-sweep-20261128t0340z-001/
- Manifest Git blob SHA: ade1073e1723cbfd07f52e3f97826cafafc101b5
- SEARCH_RECEIPT.json Git blob SHA: 753c6ac2ef1a7e08b9d1759f1a43aa112e4090fa
- SEARCH_RECEIPT.md Git blob SHA: 7e08dbae78a8ee05ca52107cea57d0b5ebae2f5b
- Stable implementation: mersearch-stable-1.0 at 89933c358b67ccbfbbaa680aadeb1f35d22d91b2
- Checked-out source commits: SAT archive 4b3961a6b8b38e58f103a9b224665d53d385f1a8; HsH 88907956d6fbda675309aec45155ae3b7c551675; HSH_RESOURCES b2c4a6f22a2c91c8bad91d5e749d2391b2bb6ee5
- Receipt totals: 24,454 files scanned; 23,293,085 records scanned; 274,085 counted hits; 5,840 distinct source paths. Per-root counts: archive 123,274; HsH 144,132; resources 6,679.
- Default exclusions: QUARANTINE and PRIOR_ART; bridge exclusion: mersearch_requests.
- Runtime identity hotfix: applied to a temporary runtime copy only; stable branch unchanged. Stable script SHA-256 5fb48b8a5f19422313246445d0c663a2a39064934706082dd9100d3368b4b8c7; runtime script SHA-256 be9efdb308268c8a941fc6385b72d64517dd62caacb0dbfdabd6878ebfb3e4b4.

The Actions run head SHA exactly matches the manifest request_commit. The run/job succeeded, all three repository checkouts and the Run Mersearch/manifest/receipt/publication steps completed successfully, and all three durable outputs were independently fetched from the request-scoped folder. This is verified evidence that the connector-only bridge works; it is not evidence of exhaustive result access, semantic completeness, or theory correctness. The raw SEARCH_RESULTS files were intentionally withheld from durable publication. The compact receipt is a bounded navigation view.

**Stale request status observed:** the request JSON still reports status=requested even though the matching Actions run succeeded and all three outputs exist. Therefore request-file status is not a reliable lane-occupancy signal. Determine lane state from the exact request ID, request commit/head SHA, matching workflow run, job conclusion, and independently read-back outputs. See the controlling step-by-step protocol in MERSEARCH_WORKER_START_HERE.md.

**Current write gate (observed 2026-12-01):** the bridge is triggered by a push to main that changes the exact lane request file. An attempted connector contents-API write to Lane 2 on main was rejected with HTTP 409: “Commits must have verified signatures.” No request commit was created and no fresh workflow was triggered by that attempt. This is a repository-signature gate on dispatch, not a Mersearch search-engine failure. Use an authorized verified-signature path; do not treat a side-branch edit, PR, or generic search as a dispatched Mersearch request. The connector can create a documentation branch, but that branch does not trigger the Mersearch workflow.

## Version-note template

For each promoted release record:
- version / stable ref / commit;
- date;
- validated test/run IDs;
- new query semantics;
- output-schema changes;
- corpus/profile changes;
- performance changes;
- fixed bugs;
- known limitations;
- compatibility/migration notes;
- whether old saved queries remain semantically identical.

## Current recommendation

**Research workers may begin using `mersearch-stable-1.0` now for archive discovery and provenance-bearing retrieval, within the limitations above.**

Use results as discovery evidence. For consequential historical, mathematical, currentness or supersession claims, follow through to the underlying sources and relevant provenance review.


## Historical bridge notes (2026-10-11; superseded by current four-lane protocol below)

The single-slot request description in this historical section is retained for provenance only. Current workers must follow the four-lane protocol in MERSEARCH_WORKER_START_HERE.md and the 2026-11-28 operational verification below.

**Use `WORKSPACES/COMMON/MERSEARCH_WORKER_START_HERE.md` for the controlling worker procedure.** This section updates the original *single-archive* bridge instructions in this release record. The tool's **stable search implementation remains `mersearch-stable-1.0`** (pinned commit above), while the **bridge workflow on HsH `main`** has evolved.

- **Shared single-slot request:** `WORKSPACES/COMMON/MERSEARCH_REQUEST.json`. Read it first. **Never overwrite a pending/retry request from another worker**. Changing this file on `main` is the execution trigger.
- **Deployed workflow:** `.github/workflows/mersearch-request-bridge.yml`. The actual 2026-10-11 YAML checks out `Satobloc/SAT_THEORY_ARCHIVE_2023-25`, `Satobloc/HsH`, and `Satobloc/HSH_RESOURCES`, then executes the stable Mersearch script against **all three roots**. Do not rely on an old one-repository description.
- **Request-scoped result paths:** `indexes/mersearch_requests/<request_id>/SEARCH_RESULTS.json`, `SEARCH_RESULTS.md`, and `RUN_MANIFEST.json`. Check their existence and the recorded source repository commits, exclusions, version, output checksums, and actual run completion before treating them as a completed search. An existing request alone proves **nothing ran**. The `latest.*` aliases are not provenance and may lag.
- **Stable runtime detail:** the current bridge builds a temporary runtime copy of the stable search script with a narrowly scoped `TOOL_NAME`/`TOOL_VERSION` identity-definition hotfix when necessary. Its manifest records whether that change was applied and both stable/runtime script SHA-256 digests. The stable branch is **not** rewritten. Cite the manifest, not an assumed identity.
- **Safety:** the bridge retains default `PRIOR_ART` and `QUARANTINE` exclusions; external/private resources are reference-only, not automatic public citations or theory authority. Coverage may be partial because of unsupported extensions, size caps, or workflow failures. Keep every source's permission/provenance classification.
- **Known pending slot when reviewed (2026-10-11):** `2026-10-11-orson-morrow-inspiral-package-001`, requester Orson, status `requested-retry`. The corresponding request-scoped output folder was **not found** at this inspection; workers must recheck live state before using the slot, and investigate runner logs if it still fails.

### Historical note

The original Mersearch 1.0 release text described an earlier bridge that searched only `SAT_THEORY_ARCHIVE_2023-25` and published moving `latest.*` files. Those sentences are **superseded for the currently deployed workflow**. This is a bridge-deployment documentation correction, **not** a new Mersearch search-semantics release.

