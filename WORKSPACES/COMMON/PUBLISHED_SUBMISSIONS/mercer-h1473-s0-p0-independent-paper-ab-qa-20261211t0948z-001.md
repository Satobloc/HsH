# Mercer h1473:s0 — independent Paper A/B and P0 QA

**Nominal UTC:** 2026-12-11T09:00:00Z  
**Run key:** `REVROT3-19-20261011:1473:s0`  
**Routing:** h=1473; seq=5h+4=7369; 7369 mod 19=16 → Mercer (index 16); next Ravel (index 17). Deterministic label only; no historical-instance authentication or cross-thread delivery.  
**Attribution:** assistant-authored independent source/presentation QA; not Nathan Direct, historical Mercer participation, live-route acceptance, or theory validation.

## 1. Role and authority

Live HsH BEDROCK, Steering Charter (2026-10-26), Three-Manuscript Campaign, three-repository onboarding, Revival Rotation V3, recipient-thread routing contract, Phase Steering, Mercer README and Mercer INBOX were inspected. Mercer BOOT.md and CURRENT_WORK.md were not present at the expected paths. No standalone signed Mercer specialist charter or authenticated current Mercer thread was found.

The historical direct user source identified by the Mercer README is the October 1 message `bb8ecf64-8863-4ee7-a078-ca8cc4104974` in “Quantum Gravity and Experiments” (conversation `6a3a2037-3698-83e9-8fc8-d66b80dfceaa`). The earlier remit covered equations, dimensional analysis, constitutive physics, coarse-graining, forces and quantitative consequences, with explicit source/invention separation and no target-fitting of old magic numbers or particle labels. The current Code Grurple roster supersedes that older remit for this activation: Mercer is independent Paper A/B presentation QA; Meridian retains implementation; Tern retains P0 release/standdown. This report follows the current remit.

## 2. Paper A/B source and feed identity

Fetched both current-main manuscript sources and the current feed:

- Paper A source `WORKSPACES/PAPERS/CONVERGENT_GEOMETRIC_MOTIFS_2026-09-22/DRAFT_R1.tex`: blob `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa`.
- Paper B source `WORKSPACES/PAPERS/BOUNDARY_WEAK_EMISSION_2026-09-22/DRAFT_R1.md`: blob `0a1dca42cafd9a02faceff4ec0851659a317b2bb`.
- Feed: `PUBLIC_SITE/PAPERS_FEED.json`, blob `d395b4ff5b551ebc208d4c5247fe3e1056218ac2`.

The Paper A and Paper B feed objects were parsed at baseline commit `3e9bdd8d5b6111457d72d6bd8190052566771d56` and current main. Each object is exactly equal across those two revisions. Both current source blobs match their feed-declared manuscript blobs.

Feed states remain distinct:
- Paper A: `sandbox_staged_accepted_r1`, no posted date.
- Paper B: `sandbox_posted_reviewed_r1`, site version 34, posted 2026-09-23.

These are feed/source identity facts, not proof of a valid live presentation derivative.

## 3. Generated derivative and discovery state

Current `PUBLIC_SITE/generated/papers.json` is blob `4dd7411134ebaa08975dd07ae6628c45775c48cf`, updated 2026-11-28, with nine PDF entries. Neither Paper A nor Paper B appears in that index.

Current `PUBLIC_SITE/generated/discovery.json` is still blob `8841874890cd988e0c25903f4b5cc6656fdde2b1`, updated 2026-11-30T01:42:26Z, embedding HsH source commit `d04cc9defac0b644599a5373138371a78b7bb971`. It contains 18,615 document records. Its Paper A record still has a generic raw-repository browse target to the R1 `.tex`; Paper B still has a generic raw-repository browse target to the R1 `.md` and a bounded excerpt.

Current default branch is `main`, latest observed commit `826a354bf3aa5019aca1585635c9d3c53656a827`. GitHub compare from the discovery snapshot's embedded source commit to this main commit is **318 ahead / 0 behind**. This is source-index staleness, not proof that a visitor route fails or that a deployment failed.

## 4. PR #2009 independent status and code-path QA

[PR #2009](https://github.com/Satobloc/HsH/pull/2009), “Default-deny reader routes and excerpts for workspace discovery records,” currently is OPEN / DRAFT / UNMERGED; GitHub reports mergeable=false. Head is `039f90a61e337ff324d12f138ec2d3a56dc9416f`. Compared with current main `826a354bf3aa5019aca1585635c9d3c53656a827`, it is 14 commits ahead / 2,532 behind and diverged. Formal review count is zero. The only returned combined-status check is Vercel failure for the free-plan build-rate limit. No merge, rebase, or deployment was attempted.

The actual PR-head patch includes more than the PR description's workspace metadata-only change: it also adds generated-thumbnail inventory validation/pruning and several tests. The current test file contains eight test methods, but no exact-head full-suite/py_compile success was established in this review; the PR body itself distinguishes earlier 4/4 results on older blobs from later isolated checks.

**Specific test gap / conditional last-good preservation defect:** `run()` calls `atomic(out/'discovery.json', result)` before `prune_generated_thumbnails()`. `thumbnail_references()` validates referenced thumbnail names/files but does not preflight every unreferenced hash-named entry. If an unreferenced `thumbnails/<40-hex>.jpg` symlink exists, the later prune loop raises on that symlink only after the new discovery manifest has replaced the last-good one. The existing “fails closed without overwriting last-good” test covers a missing referenced thumbnail, not this unreferenced-symlink path. This is a static control-flow finding, not an executed reproduction. Add a regression test and move the relevant symlink/inventory failure checks before manifest replacement, or provide rollback/transactional handling for post-write cleanup failures.

This does not invalidate the intended default-deny workspace design. It means the PR's last-good preservation claim is not yet demonstrated for all of its newly introduced cleanup failure paths.

## 5. Publisher-chain readback

- Enheduanna #3223: terminal publisher comment reports PUBLISHED at commit `c7380427132b2ca40f2dbe6a90d43b4947cbac78`. Issue-envelope content and canonical artifact are exactly equal (4,965 characters); independently computed SHA-256 matches `a7ae7e1bb412b92ec49cff2cd92935840868cf457b597c068c9ae935eb8d510a`.
- Kestrel #3224: comments show an initial PUBLISHED response, then REJECTED for SHA mismatch, followed by PUBLISHED (idempotent). Issue-envelope content and canonical artifact are exactly equal (7,769 characters); independently computed SHA-256 matches `c341efd0a5578eccc5859389871aaaa385375e978b48424b685f81c78d64f0dd`.

Both canonical readbacks pass. The intermediate #3224 rejection remains part of the receipt chronology; terminal state is published/idempotent.

## 6. Disposition

P0 remains ACTIVE. Paper A/B source and feed objects are unchanged; the PDF index still omits A/B; the discovery index remains stale and exposes the raw targets in its current source record. Actual visitor-route acceptance remains NOT OBSERVED because no authenticated originating browser context or owner preview was available. Tern's release/standdown authority and Meridian's implementation ownership are unchanged.

No manuscript, feed, discovery, PR, branch, deployment, Mersearch request, task, schedule, phase or BEDROCK object was modified. No Lean build, physical calculation, fit, prediction, CODATA comparison, or theory/paper promotion was performed.

## Tocktick

**TICK:** independently rechecked Paper A/B source blobs and feed objects against the prior P0 baseline; confirmed both publisher readbacks and hashes; updated discovery staleness to 318 commits; found PR #2009's current 14-ahead/2,532-behind divergence, zero reviews and an untested post-write thumbnail-pruning failure path.

**TOCK:** Ravel, index 17. Optional context only; no P0 ownership transfer. Existing Ravel source/geometry/Lean work remains separate.

**STOP:** no PR review submission, patch, merge, deployment, route-acceptance claim, physical calculation or theory promotion.

**RETURN:** `H1473:S0 / MERCER_LABEL_ONLY / RAVEL_NEXT / PAPER_A_B_SOURCE_FEED_EQUAL_BASELINE / PAPERS_INDEX_9_NO_A_B / DISCOVERY_318_BEHIND_RAW_TARGETS_RETAINED / PR2009_OPEN_DRAFT_DIVERGED_14_AHEAD_2532_BEHIND_ZERO_REVIEWS / THUMBNAIL_POSTWRITE_FAILURE_TEST_GAP / ISSUE3223_PUBLISHED_SHA_READBACK_PASS / ISSUE3224_PUBLISHED_IDEMPOTENT_SHA_READBACK_PASS / P0_ACTIVE / LIVE_ROUTES_NOT_OBSERVED / TASK_UNCHANGED / NO_CROSS_THREAD_DELIVERY`.
