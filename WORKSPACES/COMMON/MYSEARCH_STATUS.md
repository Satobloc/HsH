# Mysearch activation and implementation record

**Current disposition (10 December 2026): REPAIR CANDIDATE — NOT YET RUN OR VALIDATED.**

Mysearch is the dedicated Nathan Direct search workflow, separate from the four ordinary Mersearch request lanes. It uses pinned Mersearch 1.0 and is intended to search the same three permitted repositories. The workflow file is not itself proof that a search has run.

## Current implementation

- Workflow: `.github/workflows/mysearch-nathan-direct.yml`
- Trigger: manual `workflow_dispatch` with a request ID and query.
- Engine: `mersearch-stable-1.0`, pinned commit `89933c358b67ccbfbbaa680aadeb1f35d22d91b2`.
- Search roots: `Satobloc/HsH`, `Satobloc/SAT_THEORY_ARCHIVE_2023-25`, and `Satobloc/HSH_RESOURCES`.
- Exclusions: `QUARANTINE`, `PRIOR_ART`, and generated `mersearch_requests` paths.
- Publication: request-scoped `RUN_MANIFEST.json`, `SEARCH_RECEIPT.json`, and `SEARCH_RECEIPT.md`; raw search results remain in temporary Actions job storage.
- Request outputs: `indexes/mysearch_requests/<request_id>/`.

## Repair made on branch `mysearch-repair-20261210`

Source inspection found a deterministic startup failure in the original workflow: stable Mersearch 1.0 references `TOOL_NAME` and `TOOL_VERSION` while building its output manifest, but the pinned script does not define either name. The ordinary Mersearch bridge already carries a runtime-only identity hotfix; Mysearch did not. The repaired workflow now applies that same narrowly scoped injection to a temporary runtime copy and records both stable and runtime script SHA-256 digests. The stable release branch is not modified.

The repair also:
- records workflow/run/attempt identity and the four actual checkout/materialization events (two refs from HsH, plus the two other repositories);
- distinguishes checkout evidence from GitHub Traffic clone and unique-cloner observations, which remain UNKNOWN unless queried;
- records query digest, source commits, exclusions, engine ref/commit, runtime hotfix state and output digests;
- labels the search-finished timestamp accurately rather than calling it overall completion;
- runs the compact-receipt acceptance test before publication;
- refuses to overwrite an existing request output;
- uses bounded rebase/retry publication and performs an in-workflow durable readback comparison.

These are source-level repairs, not a successful runtime test. The branch has not yet been merged or executed.

## Remaining operational limits

1. **No durable pre-runner queue.** GitHub runner allocation occurs before the workflow's first acknowledgement. The timestamp is a runner acknowledgement, not an immediate submission receipt or queue acceptance time.
2. **No safe preemption/recovery.** The workflow is serialized with `cancel-in-progress: false`; it does not interrupt lower-priority work or preserve checkpoints for displaced requests.
3. **Connector dispatch gap.** The currently available GitHub connector actions can read/write repository files and inspect workflow runs, but do not expose a workflow-dispatch action. Do not claim a Mysearch run from this connector unless a supported dispatch route is actually available. A manual GitHub Actions dispatch can exercise the workflow after merge.
4. **No completed end-to-end validation yet.** A real run must demonstrate successful search, receipt generation, publication and readback. Then independently retrieve the request-scoped artifacts and verify the manifest and digests.
5. **No clone-ledger append.** The manifest records checkout/materialization events; it does not append to the canonical clone ledger. Traffic and unique-cloner quantities remain UNKNOWN.

## Validation gate

Mysearch remains **NOT PRODUCTION-VALIDATED** until a post-merge run:
- uses the pinned stable engine and all three permitted repositories;
- passes the compact-receipt test;
- produces the three permitted public files without raw excerpts;
- records exact run/attempt/job, source commits, stable/runtime script digests, exclusions and output hashes;
- passes in-workflow and independent external readback.

The implementation plan remains the requirements source: [MYSEARCH_IMPLEMENTATION_PLAN.md](MYSEARCH_IMPLEMENTATION_PLAN.md).
