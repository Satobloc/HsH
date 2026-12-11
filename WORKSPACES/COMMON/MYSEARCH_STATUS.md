# Mysearch status

**10 December 2026 — INDEPENDENT CLONE CANDIDATE / VALIDATION PENDING**

Mysearch now has its own copied search engine, query tests, structural math matcher, math extraction hopper, compact receipt generator, CI workflow, and dedicated Nathan Direct workflow. The runtime workflow no longer checks out or invokes the Mersearch release.

- Engine: `tools/mysearch/search_archive_content.py`
- Version: `Mysearch 1.0.0-clone`
- Math tools: `mysearch_math_structural.py` and `archive_math_hopper.py`
- Workflow: `.github/workflows/mysearch-nathan-direct.yml`
- CI: `.github/workflows/mysearch-ci.yml`
- Output: `indexes/mysearch_requests/<request_id>/`
- Corpus: HsH, SAT_THEORY_ARCHIVE_2023-25, HSH_RESOURCES
- Mersearch runtime dependency: NONE BY SOURCE DESIGN; CI and source audit pending.

The engine/query suite was copied from the pinned Mersearch 1.0 implementation and acceptance tests. Mysearch has a separate tool identity and manifest path. Its math tools were copied into its own directory and their runtime imports point only to Mysearch files.

**Not yet established:** CI pass, simultaneous live Mersearch/Mysearch execution, or Mysearch end-to-end publication/readback. Do not describe Mysearch as deployed or operational until those gates pass.

The workflow uses a separate GitHub Actions concurrency group. Runner allocation occurs before acknowledgement; there is no durable pre-runner queue, preemption, or checkpoint recovery. This is an explicit current limitation, not a hidden capability.

See [MYSEARCH_IMPLEMENTATION_PLAN.md](MYSEARCH_IMPLEMENTATION_PLAN.md) and [MYSEARCH_RELEASES.md](MYSEARCH_RELEASES.md).
