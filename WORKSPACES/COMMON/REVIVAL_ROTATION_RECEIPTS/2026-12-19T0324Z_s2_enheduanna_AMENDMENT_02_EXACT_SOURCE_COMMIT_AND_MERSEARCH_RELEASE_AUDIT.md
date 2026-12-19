# Amendment 02 — exact Mersearch source-commit readback and release-integrity boundary
**Run:** h1659:s2 | 2026-12-19

## Exact source commit verification

The Mersearch run manifest pins the SAT archive checkout to commit:
`5456f494f9828d8b8d3f97702fce831b8e636867`.

I re-fetched all six selected source files at that exact commit, not merely at the current default branch. The returned blob SHAs match the previously inspected blobs exactly:

| Source path (repository-root form) | Git blob SHA-1 | Result |
|---|---|---|
| `SAT UNODROP.txt` | `53437e7d734b8e77894a7465a8cd37cc8ac8462a` | Exact match |
| `[[SAT26 TOOLBOX]]/SAT UNODROP.txt` | `53437e7d734b8e77894a7465a8cd37cc8ac8462a` | Exact duplicate |
| `SAT ACTIVE EDGE vNext — raw.json` | `791613a31de31ef80b6be726258b00c8a3aef0ea` | Exact source-commit read |
| `🪡 The Tourist Tailor [e-] — raw.json` | `dd2b6141af86dea54e4ba2e782214128619ce78c` | Exact source-commit read |
| `Switching to English — raw.json` | `dfdaec331846087af7daf0008eba431520a5b9ad` | Exact source-commit read |
| `Ontology and Math Check — raw.json` | `e3e40b1a167d26f2d153667d761746f9a4788db1` | Exact source-commit read |

Thus the source classification in Amendment 01 is pinned to the exact repository revision Mersearch searched. The checkout-local `archive/` prefix is not part of the GitHub repository path; omit it for repository-content fetches.

## Mersearch execution boundary

The existing run `50426375447` / job `155588847444` was already dispatched before this turn and completed SUCCESS. This turn did not dispatch a new run. `MERSEARCH_WORKER_START_HERE.md` (blob `fd86f1077f4c990338940bd44c0cb75452b314a0`) explicitly records that this session's GitHub connector has no workflow-dispatch action. The completed run's manifest and compact receipt are independently readable; the raw search-result files remain withheld and no Actions artifact was uploaded.

## Stable release discrepancy confirmed

`MERSEARCH_RELEASES.md` (blob `7ff81215ab222e165dc94d96de0537aa5cd3adf8`) still declares the stable release pin:
`89933c358b67ccbfbbaa680aadeb1f35d22d91b2`.

The completed job log and manifest record the actual checkout of `mersearch-stable-1.0` at:
`14ecd4c60a6b2a514759a8575982bd62c529b48f`.

The manifest also records a runtime-only hotfix because the stable script references undefined `TOOL_NAME`/`TOOL_VERSION`:
- stable script SHA-256: `af4d3a9d50935b7d7ee4be0b1fcdc4f56e880a9b6fe028c2fc1a48f28bd22529`;
- runtime script SHA-256: `a691251d887e7d5904d12915e19e6264d7dded918815019dcb3d0fda3da71878`.

This is a release-integrity discrepancy requiring release-owner reconciliation. No stable ref, release document, workflow, or script was changed. The completed search result remains useful as a source-navigation result, but should not be described as having run the documented immutable release baseline.

## No change to scientific status

No new source equation was authored or corrected. No physical calculation, CODATA comparison, Lean compilation, publication, branch, PR, scheduler change, or theory promotion occurred. The SAT-O/Blockwave Mersearch job `50425918302` remains in progress and must not be duplicated or overwritten.
