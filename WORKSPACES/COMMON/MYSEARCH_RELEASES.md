# Mysearch releases

## 1.0.0-clone — independent implementation candidate

**Source baseline:** Mersearch stable 1.0, pinned source commit `89933c358b67ccbfbbaa680aadeb1f35d22d91b2`.  
**Mysearch engine:** `tools/mysearch/search_archive_content.py`.  
**Identity:** `TOOL_NAME = "Mysearch"`, `TOOL_VERSION = "1.0.0-clone"`.

### Compatibility surface

The cloned core retains Mersearch 1.0 query parsing, Boolean precedence, implicit AND, phrases, NEAR windows and distance traces, field predicates, path/name globs, record extraction, math notation normalization, exclusions, result provenance, deterministic sorting, topic enrichment, and JSON/JSONL/CSV/Markdown outputs.

The copied synthetic acceptance suite is in `tools/mysearch/test_searcher.py`. It includes an end-to-end CLI test of Mysearch output identity and normalized math-field retrieval.

### Included math tools

- `mysearch_math_structural.py`: conservative expression/equation parsing and typed relationship results; SymPy is optional.
- `archive_math_hopper.py`: source-preserving candidate extraction with hashes and locators. It reports extraction only; mathematical and Lean status remain NOT_RUN.
- `test_math.py`: extraction, hopper, and structural-equivalence tests.

### Independent operations

- Workflow: `.github/workflows/mysearch-nathan-direct.yml`.
- CI: `.github/workflows/mysearch-ci.yml`.
- Request output namespace: `indexes/mysearch_requests/<request_id>/`.
- Corpus checkouts: HsH, SAT_THEORY_ARCHIVE_2023-25, HSH_RESOURCES.
- No Mersearch release checkout or runtime invocation.
- Raw result payloads remain in ephemeral Actions workspace; published outputs are manifest and compact redacted receipt.

### Validation

GitHub Actions CI passed: run #34, ID `48689436273`, head `0eea7f347a79b8170e745faa0dc710bab81f0e81`. This covers compilation, query semantics, end-to-end synthetic CLI output, math tools, receipt redaction, the independence boundary, and workflow YAML parsing.

### Remaining gate

A real dispatch must demonstrate the three-repository search, receipt creation, publication, and independent readback. A simultaneous Mysearch/Mersearch run must then demonstrate operational independence. The workflow currently has no durable pre-runner queue or preemption/recovery.
