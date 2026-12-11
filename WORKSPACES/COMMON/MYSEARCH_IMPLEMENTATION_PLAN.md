# Mysearch independent clone

**Disposition:** IMPLEMENTATION CANDIDATE — independent code and workflow added; CI and live runtime validation pending.  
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
| Query acceptance suite | `tools/mysearch/test_searcher.py` | Mersearch 1.0 synthetic acceptance cases |
| Structural math matching | `tools/mysearch/mysearch_math_structural.py` | Copied independently; optional SymPy |
| Math extraction/hopper | `tools/mysearch/archive_math_hopper.py` | Independent local-core import; no Mersearch import |
| Compact receipt | `tools/mysearch/compact_receipt.py` | Independent copy with Mysearch receipt schema/identity |
| Receipt tests | `tools/mysearch/test_compact_receipt.py` | Local Mysearch module |
| Math tests | `tools/mysearch/test_math.py` | Extraction, hopper, structural-equivalence fixtures |

Math scope is included because the portable pieces are small. Structural comparison remains optional-SymPy and conservative. The hopper extracts candidates only; it does not certify equations or run Lean proofs. Mathematical validity is not inferred from extraction or symbolic matching.

## Workflow

Manual `workflow_dispatch` accepts a request ID and query. GitHub Actions allocates the runner before the workflow can acknowledge the request; this is a runner acknowledgement, not a pre-runner durable queue receipt. The dedicated concurrency group is separate from Mersearch and does not cancel the active run.

The workflow checks out only HsH (for Mysearch code), SAT_THEORY_ARCHIVE_2023-25, and HSH_RESOURCES. It executes the checked-out Mysearch engine, builds a bounded redacted receipt, publishes only the manifest and receipt, refuses an existing request output, uses bounded rebase retries, and compares the durable readback with the job artifacts.

Raw search results remain in temporary Actions job storage. Checkout/materialization observations are not GitHub Traffic clone counts; Traffic and unique-cloner values remain UNKNOWN unless separately queried.

## Validation gates

1. CI compiles the independent engine and math tools.
2. CI passes the copied Boolean/field/NEAR/glob/math-normalization acceptance suite.
3. CI passes compact-receipt redaction tests.
4. CI passes math extraction, hopper, and structural comparison tests.
5. Source audit confirms no Mersearch checkout, import, invocation, artifact, cache, queue, or output dependency in Mysearch runtime.
6. A real dispatched run must demonstrate three-root search, receipt generation, publication, and independent readback before Mysearch is called operational.

## Known limits

- No durable pre-runner queue or guaranteed queue-position receipt.
- No preemption/checkpoint/recovery mechanism; active work is not cancelled.
- The GitHub connector available in this session does not expose workflow dispatch. A live run cannot be claimed until a supported dispatch route is used.
- CI and live end-to-end execution are not yet verified at the time of this candidate.
