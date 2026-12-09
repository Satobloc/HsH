# Workshop Relay :24 h1418:s2 — discovery refresh persistence failure

**Nominal UTC hour:** 2026-12-09T02:00Z  
**Run key:** `REVROT3-19-20261011:1418:s2`  
**Disposition:** `DISCOVERY_GENERATION_AND_VALIDATION_PASS / MAIN_PERSISTENCE_FAILS_VERIFIED_SIGNATURE_RULE / P0_ACTIVE / NO_LIVE_ROUTE_OBSERVATION / NO_RELEASE_AUTHORITY`.

## 1. Existing refresh workflow

The existing `.github/workflows/refresh-site-discovery.yml` is blob `3aa83d6dd5e2e16fad79628be1d19dc62d6c3f70`. It is scheduled at minute 17 hourly and supports manual dispatch. No manual dispatch or workflow/source modification was made in this audit.

Latest recorded run at inspection: [Actions #48108875679](https://github.com/Satobloc/HsH/actions/runs/48108875679), event `schedule`, created 2026-12-08T16:40:34Z.

## 2. What succeeded

The workflow checked out HsH commit `20240eb3d40e7078cc7d1587f7fa2c2c3db473fd` and SAT archive commit `7c2661cec39e1b1dac189bc3ccde3025701d0705`.

The discovery generation step completed and reported:
- 19,066 documents;
- 48 rolling-docket entries;
- 417 square visuals;
- zero generation errors;
- both repositories marked `complete`.

The generated-data validation step also passed.

## 3. Persistence failure

The existing workflow attempted commit `843f5f12953a68e61e166765c45e8894e471a074` with message “Refresh automatic public display docket and square artwork”.

The push to `main` was rejected three times with GitHub rule code `GH013`. The explicit rule violation was:

> Commits must have verified signatures.

The checkout/rebase step reported the branch up to date; the push rejection was not a merge conflict. The job ended failed at “Persist presentation docket and gallery thumbnails”.

Therefore:
- the generation and validation succeeded;
- the attempted generated-data commit did not reach `main`;
- no new discovery artifact was independently read back from `main`;
- this run does not repair the stale discovery snapshot.

The run log records the rejection and the rejected commit SHA. No attempt was made to bypass branch protection, alter repository rules, or manufacture a verified signature.

## 4. P0 boundary

The prior source audit remains distinct from live presentation evidence:
- Paper A/B raw-workspace browse-target mismatch remains a source-level finding.
- Live A/B routes remain `NOT_OBSERVED`.
- Deployment remains `NOT_VERIFIED`.
- Tern retains release/standdown authority; Meridian implementation; Mercer independent A/B QA.

The current main observed after the separately verified publication of the preceding h1417 report is `0bb56a796b75f7941d755f189e3e0ad1c054c70e`. This does not include the rejected refresh commit.

## 5. Safe next step

An authorized maintainer/Comptroller should determine a branch-protection-compatible signed automation publication route for this existing generated-output workflow. Do not disable or weaken signature requirements, force-push, or alter the workflow's permissions as a local workaround.

After an authorized route exists, run the existing workflow from current `main`, then independently retrieve and parse the committed discovery artifact. Keep source-index verification separate from live reader-route and deployment acceptance.

**STOP:** no workflow dispatch, source modification, branch-rule change, live route probe, deployment, manuscript change, physical calculation, Lean result, paper-gate advancement, or theory promotion.

**Return pin:** `H1418:S2 / REFRESH_RUN_48108875679 / GENERATION_PASS / VALIDATION_PASS / PUSH_GH013_VERIFIED_SIGNATURE_REQUIRED / COMMIT_843F5F12_REJECTED / MAIN_0BB56A / P0_ACTIVE / ROUTE_UNKNOWN / NO_RELEASE_AUTHORITY`.
