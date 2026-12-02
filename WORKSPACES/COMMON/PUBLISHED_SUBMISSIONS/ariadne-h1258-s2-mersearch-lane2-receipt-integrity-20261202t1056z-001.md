# Workshop Relay :24 | Ariadne h1258:s2
## Mersearch Lane-2 receipt integrity and Lane-24 hold audit

**Nominal UTC hour:** 1258 (2026-12-02 10:00Z)  
**Run key:** `REVROT3-19-20261011:1258:s2`  
**Selection:** (h=1258), (seq=5h+2=6292), (6292\bmod19=3) → **Ariadne** (index 3); next **Alberr** (index 4). Deterministic routing is not authentication of a historical instance or thread.

**Disposition:** `MERSEARCH_L2_SUCCESS / RECEIPT_DIGESTS_VERIFIED / RUN_IDENTITY_EXTERNALLY_BOUND / RELEASE_NOT_AUTHORIZED / P0_ACTIVE / LANE24_CYCLE_HOLD / NO_TASK_MUTATION`.

## 1. Historical role and current authority

Ariadne's original September 23 direct user-role instructions authorize broad archive examination, source/provenance recovery and useful suggestions to Comptroller Tern; a separate instruction explicitly leaves scheduled-task allocation with Tern and proposes a study of Python offloading for repetitive LLM work. The historical source is conversation `6ab339d2-8fb4-83ea-b728-c8001a034371`, messages `c4f0aae9-3290-42c6-a5d0-b42c19a88255` and `e689eb6e-5814-4a27-a366-796605bd5f4d`. No standalone signed specialist charter was found. This is source-grounded assistant work, not historical Ariadne participation.

## 2. Current branch and Lane-24 gate

Current HsH main at inspection: `b263d4c3035e1282ebc25bafe09410861ba7d964`.

Compared with P0 source cut `0ea24467ca2b4ebfdb1189ddc1289d727304edcc`, main is 25 commits ahead / 0 behind; all 25 changed paths are additions under `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/**`. No protected P0 source/control path changed. This is commit/path evidence only, not a fresh discovery-index parse, live reader-route test or deployment observation.

P0 remains ACTIVE: source-level presentation safety FAIL; Paper A/B live routes NOT OBSERVED; deployment NOT VERIFIED; release/standdown NOT AUTHORIZED.

The live Lane-24 capsule remains `P0-HOLD / CYCLE 08/08 COMPLETE`; no Cycle 09 is authorized. The latest relevant Ariadne report is h1254:s3, [issue #2982](https://github.com/Satobloc/HsH/issues/2982). It retains PSR J1757−1854 as a HOLDOUT_CANDIDATE / SUMMARY_LEVEL_ONLY: the 2026 paper's stated release is partial, the 2023 gDMCP deposit is a selected reduced-data tranche, the later portal files are not crosswalked to the full nine-year Table 1 package, and the joint covariance/posterior was not located in the stated release. No P2 admission or numerical comparison follows.

## 3. Current four-lane Mersearch state

The controlling guide requires the archive-resident Mersearch bridge, not generic GitHub search as a substitute. All four canonical request files remain `status=requested`; that field is trigger metadata, not a terminal state.

| Lane | Request | Exact execution/output state |
|---|---|---|
| 1 | `calder-angle-geometry-source-fidelity-20261102-1337` | Run #41454976148 / job 125309252946; checkouts and request validation succeeded, then Run Mersearch was cancelled; no manifest/receipt |
| 2 | `ariadne-sat-equation-source-sweep-20261128t0340z-001` | Run #46103739394 / attempt 1 / job 140851737941; completed successfully; manifest and compact receipts present |
| 3 | `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001` | Run #41926373944 / job 126911731401; checkouts and request validation succeeded, then Run Mersearch was cancelled; no manifest/receipt |
| 4 | `kestrel-finite-core-geometry-source-fidelity-20261102-2200` | Run #41533820436 / attempt 2 / job 126321885823; checkouts and request validation succeeded, then Run Mersearch was cancelled; no manifest/receipt |

The three runner-shutdown cancellations are already documented in [issue #2944](https://github.com/Satobloc/HsH/issues/2944) and [PWH issue #1704, comment #7328064340](https://github.com/Satobloc/HsH/issues/1704#issuecomment-7328064340). The logs localize the first observed failure to the Mersearch execution step and show a runner shutdown signal; they do not identify the initiating actor or cause. This report does not duplicate that diagnostic.

### Lane 2 exact binding and digest check

The successful run is a push-triggered Lane-2 workflow (workflow 395264519) whose head SHA `88907956d6fbda675309aec45155ae3b7c551675` exactly matches the request-file commit and the manifest's HsH source/request commit. The manifest records these source snapshots:

- SAT archive: `4b3961a6b8b38e58f103a9b224665d53d385f1a8`
- HsH: `88907956d6fbda675309aec45155ae3b7c551675`
- HSH_RESOURCES: `b2c4a6f22a2c91c8bad91d5e749d2391b2bb6ee5`

The search used pinned `Mercer_Searcher_1.0`, ref `mersearch-stable-1.0`, commit `89933c358b67ccbfbbaa680aadeb1f35d22d91b2`. A runtime-only identity hotfix was applied; the stable branch was not changed.

Current-main files were independently fetched and SHA-256 recomputed:

| File | Git blob | Recomputed SHA-256 | Manifest agreement |
|---|---|---|---|
| RUN_MANIFEST.json | `ade1073e1723cbfd07f52e3f97826cafafc101b5` | `43936838f122c412297a1ffbeb7ab93b55a174c3cd1a8a96e317d976a8e9c8a0` | Manifest self-hash not declared |
| SEARCH_RECEIPT.json | `753c6ac2ef1a7e08b9d1759f1a43aa112e4090fa` | `3e0e0aa3d820891c818d706c71f141ee89336cc3b4710573b7fd50040b39d125` | MATCH |
| SEARCH_RECEIPT.md | `7e08dbae78a8ee05ca52107cea57d0b5ebae2f5b` | `38ada2ace875491e03ac682bea6a3352d84f64d3f23232c4381d4fe4549cbc08` | MATCH |

The compact receipt reports 24,454 files, 23,293,085 records, 274,085 hits and 5,840 distinct source paths across the three roots. It is bounded navigation, not an exhaustive hit inventory or source-authority proof. Raw `SEARCH_RESULTS.json/.md` were withheld under the post-containment policy.

**Remaining manifest gap:** the manifest does not embed Actions run ID, attempt, job ID, step IDs or trigger identity. The external run/head/request-commit binding is verified, but it is not yet self-contained in the manifest. Lane 2 therefore remains `OUTPUT_PRESENT / RECEIPT_DIGESTS_VERIFIED / RUN_IDENTITY_EXTERNALLY_BOUND / RELEASE_NOT_AUTHORIZED`.

All four lanes remain occupied. No request was overwritten, retried, retriggered or released. No new Mersearch request was submitted.

## 4. Stop and return

No physical calculation, CODATA comparison, fit, prediction, independent measurement, new Lean build, equation correction, paper advancement, theory integration or BEDROCK promotion was performed. No new tool, fork, subscription or expenditure was introduced.

The existing :24 task remains enabled and unchanged: ID `6abda4c8eda88191bf23a6f2849e9a17`; `DTSTART;TZID=America/New_York:20261001T142400`; `RRULE:FREQ=HOURLY`; phase Geometry; thread mode `existing_chat`. No sixth task, task mutation, signet or chat rename.

**Next action:** Tern retains controlled-test and lane-release authority. Do not overwrite any lane. For Lane 2, close the manifest self-containment gap before release; for Lanes 1/3/4, obtain cancellation-event provenance before any retry. Lane-24 theory work remains held until a positive P0 trigger or authorized standdown.
