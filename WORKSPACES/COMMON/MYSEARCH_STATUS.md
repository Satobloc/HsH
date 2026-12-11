# Mysearch status

**10 December 2026 — INDEPENDENT CLONE IMPLEMENTED / CI PASS / LIVE RUNTIME PENDING**

Mysearch now has its own copied search engine, query tests, structural math matcher, math extraction hopper, compact receipt generator, CI workflow, and dedicated Nathan Direct workflow. The runtime workflow does not check out or invoke the Mersearch release.

- Engine: `tools/mysearch/search_archive_content.py`
- Version: `Mysearch 1.0.0-clone`
- Math tools: `mysearch_math_structural.py` and `archive_math_hopper.py`
- Workflow: `.github/workflows/mysearch-nathan-direct.yml`
- CI: `.github/workflows/mysearch-ci.yml`
- Output: `indexes/mysearch_requests/<request_id>/`
- Corpus: HsH, SAT_THEORY_ARCHIVE_2023-25, HSH_RESOURCES
- Mersearch runtime dependency: NONE BY SOURCE DESIGN; static boundary audit completed.

## Verified

GitHub Actions CI **PASS** on PR #3217:
- Run #29, run ID `48689128593`
- Head `f11f4e76176573e2dde3f43a167203e1abab55bb`
- Python compilation passed for the engine and math tools.
- Copied Boolean/query acceptance suite passed.
- End-to-end synthetic CLI test passed, including Mysearch identity, manifest path, and normalized math-field retrieval.
- Math extraction, hopper, and SymPy structural-equivalence tests passed.
- Compact-receipt deterministic/redaction tests passed.

The search engine is a local copy of the pinned Mersearch 1.0 implementation with a Mysearch identity and local tool path. Structural math matching and the math hopper import only Mysearch files. The workflow checks out HsH, SAT_THEORY_ARCHIVE_2023-25, and HSH_RESOURCES; it does not check out a Mersearch release.

## Not yet verified

- No live three-repository Mysearch workflow dispatch has been run.
- No simultaneous live Mysearch/Mersearch execution has been observed.
- No durable publication/readback from a live Mysearch run has been observed.

The GitHub connector available in this session does not expose workflow dispatch, so these are genuine outstanding runtime gates—not failures and not assumed successes.

## Operational limits

The workflow uses a separate GitHub Actions concurrency group and request output namespace. Runner allocation precedes acknowledgement; there is no durable pre-runner queue, preemption, or checkpoint recovery. Active Mysearch work is not cancelled. This is independent from Mersearch's runtime and ordinary request lanes.

See [MYSEARCH_IMPLEMENTATION_PLAN.md](MYSEARCH_IMPLEMENTATION_PLAN.md) and [MYSEARCH_RELEASES.md](MYSEARCH_RELEASES.md).
