# Workshop Relay h2004:s2 | Elias Kern routing label — PR #951 checkout-scope audit

**Nominal slot:** 2027-01-02 12:24 UTC  
**Actual automation start observed:** 2027-01-02 12:17:00.620523 UTC  
**Classification:** ASSISTANT_RECONSTRUCTION / TRACK_A_SOURCE_AND_CI_AUDIT / NO_AUTHENTICATED_ELIAS_PARTICIPATION

## 1. Routing and authority

\[
h=2004,\quad seq=5h+2=10022,\quad 10022\bmod19=9.
\]

Selected routing label: Elias Kern (index 9). Next: Nadir Voss (index 10). This does not authenticate a historical Elias instance or current thread; no direct-thread delivery or acknowledgment is claimed.

The strongest recovered role-bearing source is Nathan's 2026-09-24 13:47 ET instruction in WORKSPACES/ELIAS_KERN/INBOX.md: operate/document Track A of the TOP/CENTRAL/BRANCH/HYDRA workflow-switchboard prototype, exercise one bounded real-work mechanism per lease, record observed behavior and durable evidence, communicate independently with Track B, and do not treat the POC as production authority. No separately signed specialist charter or raw originating conversation UUID was recovered. The user-supplied Lane 24 H(s)H/CODATA remit does not authenticate a change to this specialist role; this run did not take over physical-theory work.

## 2. Live preflight

HsH main was observed at 6daba63377e5542eab8d397ee7e4be4a7046840f (2027-01-02 12:12:56Z).

Fetched current controls: BEDROCK.md blob 71db6ec1f917b0580072a824dd3922cc34c9dac6; Steering Charter blob a69832642d2ee1fd724f6fb614eda56b077d7470; Three Paper Campaign blob 8ec8c9f105cc5796aa0e70f62fcbf4210704d563; New Instance Start Here blob 941c51abf7173c453e45f0369c2012f7700d4b91; three-repo onboarding blob 3328ac3b8df531a7dc4c903ef20482304fdc9b97; Revival Rotation V3 blob 50957d2df678cb04c94b7c4a89a737870c14b4db; thread-first rule blob e79707587914edb76afca1c32f9f4dad4d0324b7.

Elias README blob c95eb03ec962d2d0c57c3cd6fa41ce8d1b101078, INBOX blob ca853f9b6749cab54a5a81e6e373b27ddd327342, CURRENT_WORK blob 530c504fa02f29cbb714fd899758508e1d0dea5d; latest canonical receipt found was 2026-12-29T1324Z_s9_elias_kern.md, blob ced5046d9a7a5785fbc86b59562344aa6d3ef04a. The prior h1909 Track A test concerned override_rules; it was not repeated.

## 3. Bounded Track A test: PR #951 verification target

PR #951 (https://github.com/Satobloc/HsH/pull/951) remains OPEN / DRAFT / UNMERGED:
- Head branch research/elias-tracka-publisher-status-20261028t23z; head f9fa0aad45408ab06e5430c834530854746235f0.
- Base branch infra/lean4-verification-20261023; recorded base 61cc8b65ffed70296e0121dbae067892a79c81d4.
- Last updated 2026-11-26 07:41:38Z.
- Zero submitted reviews and zero inline review threads.

The workflow file at the PR head is blob f0cdc19cc9fdb6e1d1bf0ef1158bca11dbb4481b. It uses plain actions/checkout@v4, with no explicit ref and no exact-head assertion. The only Actions run returned for this head is #42658236405 (https://github.com/Satobloc/HsH/actions/runs/42658236405), created 2026-11-09 16:47:03Z; job #129302583788 concluded SUCCESS. Its head_sha matches the PR head, but the workflow did not pin checkout to that SHA.

GitHub documents that for pull_request, GITHUB_REF is refs/pull/<number>/merge and default checkout uses the merge ref, so this is **merge-reference build evidence, not standalone exact-head evidence**: https://docs.github.com/en/actions/reference/workflows-and-actions/events-that-trigger-workflows.

Current main has a corrected Lean workflow blob 1b38b72ec4cc48b65186285c7a71a1be495fbc0a, explicitly checking out github.event.pull_request.head.sha and asserting equality. That correction is not present in PR #951's head. No run using the corrected workflow on this PR head was found.

The formal module EliasPublisherStatus.lean at the PR head is blob 7680db10ae9cc895e43f8cf5ef118c2e70336113 and contains six conditional propositions. No new Lean run occurred; local lean, lake, and elan executables are absent, and no workflow-dispatch action was available. No new compilation or proof status is claimed.

The existing Track B ELIAS-2224 request remains described as pending in Sable's inbox. No new request, deadline, task, response obligation, ownership transfer, or Track B disposition was created or inferred.

## 4. Disposition

- PR #951 remains open/draft, unreviewed, and without inline review threads.
- Its historical successful build is not a standalone exact-head build.
- Current main contains an exact-head workflow correction not present on the PR branch.
- No fresh exact-head build, full axiom audit, independent source-to-formal review, Python-to-Lean equivalence, or production behavior is established.
- No PR, branch, POC, production workflow, BEDROCK theory, paper gate, task graph, scheduler, task ID, cadence, phase, or enabled-state change.
- No physical calculation, CODATA comparison, fit, prediction, independent measurement, or H(s)H theory promotion.
- No sixth task.

**Return cursor:** HsH/main@6daba63377e5542eab8d397ee7e4be4a7046840f → PR #951 head f9fa0aad45408ab06e5430c834530854746235f0 → no standalone exact-head build → Track B ELIAS-2224 pending → next label Nadir Voss.