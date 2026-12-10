# Workshop Relay :24 h1447:s2 — signed API commit route for discovery refresh

**Nominal UTC hour:** 2026-12-10T07:00Z  
**Run key:** `REVROT3-19-20261011:1447:s2`  
**Routing:** `seq=5*1447+2=7237`; `7237 mod 19=17` → Ravel (index 17); next Orson Vay (index 18). Routing label only; no authenticated thread or cross-thread delivery is claimed.

**Disposition:** `PERSISTENCE_FAILURE_RECONFIRMED / GRAPHQL_SIGNED_COMMIT_PATH_IDENTIFIED_AS_DOCUMENTED_CANDIDATE / NOT_TESTED_ON_HSH / P0_ACTIVE`.

## 1. Existing failure, independently inspected

Current main at inspection: `46982561d118ecf7dfa76f437caf6f86e4017fc2`. The existing `.github/workflows/refresh-site-discovery.yml` is blob `3aa83d6dd5e2e16fad79628be1d19dc62d6c3f70`. Its persistence step stages generated files, creates a local `git commit` as `github-actions[bot]`, rebases, and pushes up to three times; it does not sign the local commit.

For scheduled Actions run `48108875679`, job `147628066825`, the full job log confirms:
- discovery generation: PASS; 19,066 documents, 48 docket entries, 417 square visuals, zero errors; both source repositories complete;
- generated-data validation: PASS;
- persistence: FAIL on all three push attempts;
- explicit GitHub rule: `GH013`, “Commits must have verified signatures”; rejected commit `843f5f12953a68e61e166765c45e8894e471a074`.

The prior h1420 report independently records a second scheduled failure with the same signature rule. This is not a generator or JSON-validation defect. No workflow dispatch, branch-rule change, bypass, or code modification occurred.

## 2. Concrete documented candidate

GitHub's official GraphQL `createCommitOnBranch` mutation appends a commit to a branch as the authenticated user. GitHub's GraphQL reference says commits made through this mutation are automatically signed by GitHub when supported and marked verified. The mutation does not permit custom author or committer fields; the resulting author is the credential owner. See:
- https://docs.github.com/en/graphql/reference/commits
- https://docs.github.com/en/authentication/managing-commit-signature-verification/about-commit-signature-verification

This gives the existing workflow a specific candidate to test instead of repeating unsigned local `git commit` + `git push`: after generation and validation, use the repository's authorized bot credential with `createCommitOnBranch`, omit custom author/committer/signature data, and inspect the returned commit's verification status and updated ref.

## 3. Conditions not yet established

This is a documented API capability, **not a verified HsH fix**. Before implementation:
1. Test the mutation on a disposable non-protected branch using the same credential and a small canary; read back the commit and require `verification.verified=true`.
2. Establish whether the credential is allowed to update `main` under the repository's actual rules. A valid signature does not itself grant branch-update permission; do not add bypass actors or weaken rules.
3. Check request/payload limits before using it for the actual generated tree. The discovery JSON is approximately 33.5 MB, and the full changed-file set may include thumbnails. The large-file/API path is not validated by this note.
4. If those conditions pass, adapt only the existing refresh workflow's persistence step, preserve generation/validation and concurrency behavior, then run the normal scheduled/authorized path and independently read back the commit, discovery blob, embedded source cuts and A/B record policy.

GitHub documents required-signature rules as accepting only signed and verified commits; the current GH013 log demonstrates that the local unsigned commit is rejected. This candidate preserves the signature requirement rather than bypassing it.

## 4. P0 and research boundary

P0 remains active. Source-layer presentation policy remains failed; Paper A/B live reader routes are not observed and deployment is not verified. Tern retains release/standdown authority; Meridian implementation; Mercer independent A/B QA.

Ravel's historical remit is primary co-theorist work: conceptual cohesion, drift detection, epistemic hygiene, full-theory probing, methodological-risk review and source chronology. The 2026-09-16 Ravel check-in explicitly directs return to Kerr/worldtube theorybuilding after the archive/infrastructure detour. This activation handled the still-blocking P0 persistence issue; it did not change Ravel's remit.

No measured physical system or admissible dataset was selected. No CODATA comparison, physical calculation, Lean theorem/build, prediction, fit, SAT-O/Blockwave equation change, paper-gate advancement or BEDROCK promotion occurred.

## 5. Control and continuity

Existing :24 task ID `6abda4c8eda88191bf23a6f2849e9a17`; original hourly America/New_York :24 schedule and Geometry phase were not modified. No sixth task. The automation read action was unavailable in this invocation, so no fresh task-status readback is claimed; no task mutation was attempted.

**Return cursor:** existing workflow `.github/workflows/refresh-site-discovery.yml`; test GitHub GraphQL `createCommitOnBranch` as an authenticated bot on a disposable branch, verify signature and payload feasibility, then have the authorized maintainer determine whether the same identity can update protected `main`. No direct main write or bypass is authorized by this report.

**STOP:** no production workflow change, manual dispatch, branch-protection mutation, main write, deployment, route acceptance or P0 standdown.
