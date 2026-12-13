# Mysearch status

> **SEARCH-SOFTWARE ACCESS — USE THE CONNECTED GITHUB TOOL**
>
> Mysearch and Mersearch are repository-resident search systems, not standalone connector tools. Use connected GitHub repository operations for source, request, configuration, commit, and artifact access. Invoke documented GitHub Actions workflows only when workflow dispatch is actually exposed in the current session; an absent dispatch action means no workflow run has occurred. Verify the run ID, attempt, job conclusion, request-scoped artifacts, and independent readback before reporting execution. GitHub code search and ordinary file search are not execution of the Mysearch or Mersearch engines. State unavailable operations and any fallback explicitly.
>


**10 December 2026 — INDEPENDENT CLONE IMPLEMENTED / CI PASS / LIVE RUNTIME PENDING**

Mysearch now has its own copied search engine, query tests, structural math matcher, math extraction hopper, compact receipt generator, CI workflow, and dedicated Nathan Direct workflow. The runtime workflow does not check out or invoke the Mersearch release.

- Engine: `tools/mysearch/search_archive_content.py`
- Version: `Mysearch 1.0.0-clone`
- Math tools: `mysearch_math_structural.py` and `archive_math_hopper.py`
- Workflow: `.github/workflows/mysearch-nathan-direct.yml`
- CI: `.github/workflows/mysearch-ci.yml`
- Output: `indexes/mysearch_requests/<request_id>/`
- Corpus: HsH, SAT_THEORY_ARCHIVE_2023-25, HSH_RESOURCES
- Mersearch runtime dependency: NONE BY SOURCE DESIGN; static boundary test passed.

## Verified

GitHub Actions CI **PASS** on PR #3217:
- Run #34, run ID `48689436273`
- Tested head `0eea7f347a79b8170e745faa0dc710bab81f0e81`
- Python compilation passed for the engine and math tools.
- Copied Boolean/query acceptance suite passed.
- End-to-end synthetic CLI test passed, including Mysearch identity, manifest path, and normalized math-field retrieval.
- Math extraction, hopper, and SymPy structural-equivalence tests passed.
- Compact-receipt deterministic/redaction tests passed.
- Static independence-boundary test passed: no Mersearch checkout, runtime import, or runtime invocation.
- Mysearch workflow YAML parsed successfully.

## Not yet verified

- No live three-repository Mysearch workflow dispatch has been run.
- No simultaneous live Mysearch/Mersearch execution has been observed.
- No durable publication/readback from a live Mysearch run has been observed.

The GitHub connector available in this session does not expose workflow dispatch, so these are genuine outstanding runtime gates—not failures and not assumed successes.

## Operational limits

The workflow uses a separate GitHub Actions concurrency group and request output namespace. Runner allocation precedes acknowledgement; there is no durable pre-runner queue, preemption, or checkpoint recovery. Active Mysearch work is not cancelled. This is independent from Mersearch's runtime and ordinary request lanes.

See [MYSEARCH_IMPLEMENTATION_PLAN.md](MYSEARCH_IMPLEMENTATION_PLAN.md) and [MYSEARCH_RELEASES.md](MYSEARCH_RELEASES.md).


## Historical repair branch disposition — 2026-12-12

PR [#3214](https://github.com/Satobloc/HsH/pull/3214), branch `mysearch-repair-20261210`, contained a source-level repair candidate for the original Mysearch workflow. Its proposed repair injected `TOOL_NAME`/`TOOL_VERSION` into a temporary copy of the pinned Mersearch 1.0 engine and strengthened run/checkout provenance and publication readback. No Actions runtime test was performed on that branch.

**Superseded by the independent Mysearch clone integrated through PR #3217.** The current main workflow and `tools/mysearch/` implementation follow the independent-clone design and do not rely on runtime invocation of the Mersearch stable engine. Do not restore the PR #3214 workflow over the current independent implementation. The original branch files and commit history remain recoverable from the closed PR/branch reference for historical comparison; they are not treated as an active workflow or as validated implementation. Mysearch still requires a real post-merge dispatch, completed run, request-scoped artifacts, and independent readback before being described as runtime-validated.
