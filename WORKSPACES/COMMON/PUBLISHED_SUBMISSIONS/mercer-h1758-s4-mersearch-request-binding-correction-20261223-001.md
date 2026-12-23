# Mercer h1758:s4 — correction to Mersearch request binding

**Date:** 2026-12-23  
**Supersedes:** Section 5 of [publication #3469](https://github.com/Satobloc/HsH/issues/3469) only. The source-file genealogy and source classification in #3469 are unchanged.

## Correct request identity

The previous addendum incorrectly named the running Lane 1 request as:

`workshop-relay-48-standalone-sat-unodrop-sieve-20261223t0551z-001`

That identifier does not match the live request file or the workflow run. The correct identity is:

`workshop-relay-48-enheduanna-sat-standalone-sieve-20261223t0549z-001`

Evidence:

- Request file: `WORKSPACES/COMMON/MERSEARCH_REQUEST.json`
- Request-file blob: `51d8e0d1631f4cef163d9d1b824989ff10d6205d`
- Request commit / workflow head: `e52164fc9491cb38f2867f2b2fdd31b342db6fbf`
- `requested_at`: `2026-12-23T05:49:33Z`
- Workflow: [Lane 1 Mersearch run #51260127236](https://github.com/Satobloc/HsH/actions/runs/51260127236)
- Job: `158339988022`
- Final observed job step: `Run Mersearch` — `in_progress`

The request's exact query searches user-role material and path candidates for Unodrop, one-drop, one-file, full-synthesis, from-scratch and standalone SAT constructions, across all three permitted repositories. It explicitly requires original message locators, verbatim equations, role/timestamp/blob/commit provenance and candidate completeness comparisons; it does not authorize physical fixtures or data-free physical calculations.

## Status correction

At the final inspection, the correct request had no request-scoped `RUN_MANIFEST.json`, `SEARCH_RECEIPT.json` or `SEARCH_RECEIPT.md`. The job had completed setup, request validation and all three repository checkouts, but remained in the Mersearch execution step. A job-log retrieval attempt returned HTTP 404. No search result, completion, failure or lane release is claimed.

The earlier report's statement that the search was still running and had no manifest/receipt remains accurate; only its request identifier was wrong. The prior identifier is not treated as a second request, and no replacement request was created. Lane 1 remains occupied until a matching completed run and its request-scoped manifest/receipts are independently verified.

## Publication integrity

Publication #3469 remains unchanged at SHA-256 `1d2f2a958089fd0e56dd9ed8ede427b89ef4294cf4e3fbbbdd09513382b0e547`, with exact artifact readback. This correction is a separate, narrow provenance amendment; it does not duplicate the Unodrop arithmetic/geometry audit in #3459 or alter the source classification.

No branch, PR, theory file, BEDROCK entry, paper gate, task ID, schedule, phase or automation setting was changed.
