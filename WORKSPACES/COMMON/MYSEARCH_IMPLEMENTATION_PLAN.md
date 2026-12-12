# Mysearch independent clone

> **SEARCH-SOFTWARE ACCESS — USE THE CONNECTED GITHUB TOOL**
>
> Mysearch and Mersearch are repository-resident search systems, not standalone connector tools. Use connected GitHub repository operations for source, request, configuration, commit, and artifact access. Invoke documented GitHub Actions workflows only when workflow dispatch is actually exposed in the current session; an absent dispatch action means no workflow run has occurred. Verify the run ID, attempt, job conclusion, request-scoped artifacts, and independent readback before reporting execution. GitHub code search and ordinary file search are not execution of the Mysearch or Mersearch engines. State unavailable operations and any fallback explicitly.
>


**Disposition:** IMPLEMENTATION COMPLETE / CI PASS / LIVE RUNTIME VALIDATION PENDING.  
**Design:** faithful Mersearch-compatible clone with its own engine, math tools, release identity, workflow, concurrency group, and output namespace.

## Contract

- Same query syntax, field meanings, extraction rules, exclusions, result fields, ordering, provenance, and receipt policy as the pinned Mersearch 1.0 baseline.
- Mysearch owns its code under `tools/mysearch/`; its runtime never checks out, imports, invokes, patches, or reads Mersearch code or artifacts.
- Both lanes search the same permitted read-only corpus: HsH, SAT_THEORY_ARCHIVE_2023-25, and HSH_RESOURCES.
- Independent workflow: `.github/workflows/mysearch-nathan-direct.yml`.
- Independent CI: `.github/workflows/mysearch-ci.yml`.
- Independent output namespace: `indexes/mysearch_requests/<request_id>/`.
- No shared mutable request files, queues, caches, generated artifacts, or output paths with Mersearch.
- Shared source repositories and compatible query semantics are intentional.

## Implementation inventory

| Component | Mysearch implementation | Baseline |
|---|---|---|
| Core parser/searcher | `tools/mysearch/search_archive_content.py` | Copied from Mersearch stable 1.0 commit `89933c358b67ccbfbbaa680aadeb1f35d22d91b2`; identity and tool path changed |
| Query acceptance suite | `tools/mysearch/test_searcher.py` | Mersearch 1.0 synthetic acceptance cases plus Mysearch CLI fixture |
| Structural math matching | `tools/mysearch/mysearch_math_structural.py` | Copied independently; optional SymPy |
| Math extraction/hopper | `tools/mysearch/archive_math_hopper.py` | Independent local-core import; no Mersearch import |
| Compact receipt | `tools/mysearch/compact_receipt.py` | Independent copy with Mysearch receipt schema/identity |
| Receipt tests | `tools/mysearch/test_compact_receipt.py` | Local Mysearch module |
| Math tests | `tools/mysearch/test_math.py` | Extraction, hopper, structural-equivalence fixtures |
| Independence test | `tools/mysearch/test_independence.py` | Static runtime/workflow boundary assertions |

Math scope is included because the portable pieces are small. Structural comparison remains optional-SymPy and conservative. The hopper extracts candidates only; it does not certify equations or run Lean proofs. Mathematical validity is not inferred from extraction or symbolic matching.

## Workflow

Manual `workflow_dispatch` accepts a request ID and query. GitHub Actions allocates the runner before the workflow can acknowledge the request; this is a runner acknowledgement, not a pre-runner durable queue receipt. The dedicated concurrency group is separate from Mersearch and does not cancel the active run.

The workflow checks out only HsH (for Mysearch code), SAT_THEORY_ARCHIVE_2023-25, and HSH_RESOURCES. It executes the checked-out Mysearch engine, builds a bounded redacted receipt, publishes only the manifest and receipt, refuses an existing request output, uses bounded rebase retries, and compares the durable readback with the job artifacts.

Raw search results remain in temporary Actions job storage. Checkout/materialization observations are not GitHub Traffic clone counts; Traffic and unique-cloner values remain UNKNOWN unless separately queried.

## Validation

**PASS — GitHub Actions CI, run #34 / `48689436273`, head `0eea7f347a79b8170e745faa0dc710bab81f0e81`.**

- Python compilation passed for the engine and math tools.
- Copied Boolean/field/NEAR/glob/math-normalization acceptance suite passed.
- End-to-end synthetic CLI test passed, including Mysearch identity, manifest path, and math-field retrieval.
- Math extraction, hopper, and structural comparison tests passed.
- Compact receipt deterministic/redaction tests passed.
- Static independence-boundary test passed.
- Mysearch workflow YAML parsed successfully.

Static source/workflow inspection confirms no Mersearch release checkout or runtime invocation in Mysearch.

## Remaining runtime gates

1. A live dispatched run must demonstrate the three-repository search.
2. It must produce the manifest and compact receipt, publish without overwrite, and pass independent readback.
3. A simultaneous Mysearch and Mersearch run must demonstrate that each lane proceeds independently.

The available GitHub connector does not expose workflow dispatch, so no live run is claimed.

## Known limits

- No durable pre-runner queue or guaranteed queue-position receipt.
- No preemption/checkpoint/recovery mechanism; active work is not cancelled.
- No measured runtime/latency distribution yet.
