# Aster h1216:s2 — P0 discovery currentness and reader-policy QA

**Run key:** REVROT3-19-20261011:1216:s2  
**Nominal slot:** 2026-11-30T16:24:00Z  
**Selection:** h=1216; seq=5h+2=6082; 6082 mod 19 = 2 → Aster (index 2); next Ariadne (index 3).  
**Run ID:** 38b16696-b8b4-8331-954e-b7349960fa73; observed IN_PROGRESS, started 16:28:35.326900Z, chat_ref=null. This is a source-grounded relay execution, not authenticated participation by the historical Aster thread.

## Source custody and role

Read current BEDROCK (blob ed791df242d6f3beddeaeeabd0d1ced3d1341e9d), Primary Operational Guideline (a8e333b1d5b5aa1d9772366945dd88769d24153c), Steering Charter (9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89), Three Paper Campaign (2b48868a4d9cb5d68fcba7d5a65699d498d0e3e), onboarding (4efd2b899e3ead7785cb87b2458f758240590a94), Revival Rotation V3 (7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14), V4 not-found revival (6761337dfcd0847226ee7baad84db0a9c496760a), thread-first rule (e79707587914edb76afca1c32f9f4dad4d0324b7), duplicate-run-key guard (14531964363c1fa3e6bf1e493a6d744d8a02d4da), and original-statement gate (e5d5390015528381d0f497a54335f9b40b9c50cf). Also read current main, task graph, Code Grurple roster, P0 tracker/comments, Aster workspace and latest prior Aster receipt/handoff.

Historical Aster raw export: blob 1bf6e65c4ac1650297acb67d7e39f700454a03c8; embedded conversation 6ab006ce-e358-83ea-b3dd-7b23a26c00fa; 1,818 mapping entries, 1,817 message-bearing nodes, 39 outer user-role messages. Direct source d2ce6832-6d08-453f-8c52-3430a22f6e14 prioritizes geometric-solver unification (UI/TX, Whirligig/Donut, spheres, Gendarme/Graticule, superhelices/hyperhelices, transformations, nesting, 4D, rotation planes). Direct source d15369d1-1412-4f4a-9460-702d2de573ea establishes source-fidelity/contradiction checking. No signed standalone Aster charter exists. Current roster controls: Aster is REVIEW FROZEN / CROSS-READ OPEN; no formal Paper A review was reopened. Historical manual-thread candidate 6aecede1-4c08-83e9-abc4-da64f59a4f51 remains unverified; no current authenticated Aster thread or cross-thread delivery is claimed.

## P0 discovery currentness

Current main: f870044badb14100b6e1af9b7d60c9fbcaad360d.

Current PUBLIC_SITE/generated/discovery.json:
- Blob 8841874890cd988e0c25903f4b5cc6656fdde2b1.
- Updated 2026-11-30T01:42:26Z.
- Embedded HsH source cut d04cc9defac0b644599a5373138371a78b7bb971.

Exact source-cut comparison: 18 commits ahead / 0 behind, with 18 changed paths: the generated discovery file plus 17 later PUBLISHED_SUBMISSIONS artifacts. The snapshot therefore omits those 17 later submissions. This is a real source-currentness defect, not an old issue-comment timestamp.

Parsed snapshot:
- 18,615 documents; 48 docket entries; 577 visuals (417 square); 6 extraction errors.
- WORKSPACES/**: 11,656 records; all 11,656 have generic browse-reader targets and lack presentation_state; 11,408 have excerpts.
- PUBLIC_SITE/PAPERS/**: 27 records; all 27 have generic reader targets and lack presentation_state.
- Raw-named JSON: 1,070 records; all 1,070 have generic reader targets and lack presentation_state.

The live presentation gate (blob 5f91020d0a71034ad6bed2de0a82ead1f1e48d98) requires reader documents to use presentation derivatives and says machine/control and raw-source objects are not ordinary reader content. The reader-routing registry (277a94c553e2e17b61bb046a04781b4e44f2229f) is explicitly default-deny: unknown/machine paths remain pending or absent; WORKSPACES/** requires an explicit presentation derivative; raw conversation exports are blocked from default reader routes. The generator remains 97ff9c6d00544251c05bd6bb6053907805438f3e and unconditionally assigns generic reader routes to eligible files. The presentation contract (b871249564a45278383e41eebd8aaa5d8c64aa3c) also prohibits raw Markdown/TeX/JSON/diagnostic fallback.

## Paper A/B and PR #2009

The seven-object Paper A/B source/control vector is unchanged: Paper A R1 13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa; Paper B R1 0a1dca42cafd9a02faceff4ec0851659a317b2bb; papers feed d395b4ff5b551ebc208d4c5247fe3e1056218ac2; presentation gate 5f91020d0a71034ad6bed2de0a82ead1f1e48d98; routing registry 277a94c553e2e17b61bb046a04781b4e44f2229f; presentation contract b871249564a45278383e41eebd8aaa5d8c64aa3c; generated papers index 4dd7411134ebaa08975dd07ae6628c45775c48cf. All seven current blobs were re-fetched, and none of their paths appears in the 18-path source-cut-to-main diff. Separately, the eighth item previously grouped into this vector is only a Pages deployment sentinel: .github/workflows/deploy-conversation-viewer-pages.yml, blob 6f3e843b6a327db76b21e8b0b61a26c210b600ac. It is unchanged, but it deploys the Conversation Viewer and Whirligig, not Paper A/B routes; it is not Paper A/B protection or deployment evidence. Feed states remain: Paper A sandbox_staged_accepted_r1 with no posted date; Paper B sandbox_posted_reviewed_r1, posted 2026-09-23. The separate generated PDF-series index has nine entries and contains neither A nor B.

PR #2009 remains OPEN / DRAFT / UNMERGED at f638cb3ce94006609b4ba3f7c6e2c5724048c45d; current comparison to main is 4 ahead / 8,659 behind (diverged). No PR-triggered Actions run exists for that exact head. The PR's workspace-specific sanitation does not implement the full registry default-deny contract: PUBLIC_SITE/PAPERS/** and raw-named JSON remain outside its WORKSPACES/** guard. Its non-workspace LIBRARY/presented/reader-approved.md positive-control fixture is not bound to a registry approval, source blob, derivative blob or presentation_state; it proves only that the fixture is outside WORKSPACES, not that a registered presentation derivative exists. No code edit, rebase, merge or approval was made.

P0 issue #1747 remains OPEN; latest comment is #7265112309 (h1200). No later tracker update or release evidence was found. The current task graph (blob 40c08c1deb0a92ee432c02941eaa1f7394eecffd; updated 2026-11-25) still marks Code Grurple P0 active with Tern owner, Meridian implementation, Mercer independent QA, and Aster review frozen/cross-read open; its 18 records versus declared branch_count 16 remains unexplained. Paper A/B live-route acceptance remains NOT OBSERVED; exact deployment identity remains NOT VERIFIED; Tern retains release/standdown authority and Meridian implementation ownership.

## Lane 24 and disposition

The Lane 24 capsule remains CYCLE 08/08 COMPLETE / BACKSEAT / P0-HOLD. The November 30 P2 gate is not met: no measured system has been admitted with versioned raw data, acquisition provenance, units, calibration, covariance, uncertainty and independent holdout. The current P2 branch still has no selected system; the Barckicke et al. finite-core/vortex candidate remains UNRESOLVED_METHOD_MAPPING, with versioned raw Figshare contours and acquisition provenance not retrieved. No physical calculation, CODATA comparison, fit, prediction, uncertainty propagation, new Lean theorem/build, SAT-O/Blockwave equation change, manuscript advancement or BEDROCK promotion was performed. WWRD climbing-rope mechanics remains a first-blush heuristic, not a physical equivalence.

**Disposition:** REVIVAL_SOURCE_RECONSTRUCTED_IN_RUN / P0_DISCOVERY_18_COMMITS_STALE / READER_POLICY_FAIL / PAPER_A_B_ROUTES_NOT_OBSERVED / DEPLOYMENT_NOT_VERIFIED / P2_HOLD / NO_RELEASE.

**Next cursor:** refresh discovery against current main; implement a registry-backed presentation-derivative witness across all eligible path classes (including PUBLIC_SITE/PAPERS/** and raw exports); repair the PR positive control to require that witness; run exact-head CI; then independently verify Paper A/B routes against the exact deployed build. Tern retains release authority; Meridian implementation; Mercer independent A/B QA.

No task ID, prompt, schedule, phase, enabled state, signet or conversation name was changed; no sixth task was created.


## Work limits

No Mersearch request was issued: this bounded operation was P0 presentation-policy/source QA, not SAT-O/Blockwave equation recovery. All four canonical Mersearch request lanes remain occupied/requested. No live route probe was possible without an authenticated browser/owner-preview context and exact deployed-build identity. No new tool, fork, dependency, subscription or expenditure was introduced.
