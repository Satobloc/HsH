# Sable h1542:s4 — P0 discovery-refresh delivery-state audit

**Nominal slot:** 2026-12-14T06:48Z  
**Routing:** h=1542; seq=7714; ring index 0 = Sable; next ring label = Loom. These are deterministic labels only, not authenticated worker/thread identities.  
**Disposition:** `GENERATION_AND_BRANCH_READBACK_PASS / PR_CREATION_FAILED / RUN_CONCLUSION_SUCCESS / P0_ACTIVE`.

## 1. Source and remit

The historical Sable direct-user remit is recovered from the canonical `SABLE Revival Rotation — raw.json` export (conversation `6aa6701e-b800-83ea-a19a-31a802b7124d`, Git blob `57f65c43ece0abb05f38dfb577267312c80f788f`). Nathan's direct message `df0c6245-20ee-43bb-b381-f277f85bddb4` (2026-09-14 14:35:05Z) assigns team-machine/state analysis, automation and tool leverage testing, source-coverage instrumentation, reconstruction-strategy experiments, and capability assessment. No authenticated current Sable thread or standalone signed specialist charter is established.

Controlling live sources were checked on HsH `main` `9afa94343a294e4925f67f8a87b559cb697c6fd6`, including BEDROCK, Steering Charter, Three-Paper Campaign, onboarding, Revival Rotation V3, current research-execution charter, Code Grurple roster, presentation gate, reader-routing registry, and discovery generator.

## 2. Fresh scheduled workflow evidence

GitHub Actions run [#49216455046](https://github.com/Satobloc/HsH/actions/runs/49216455046), workflow `refresh-site-discovery.yml`, started 2026-12-14 05:02:21Z and concluded `success` at 05:04:54Z.

The discovery generation and structural validation succeeded:
- 19,231 documents;
- 48 docket entries;
- 417 square visuals;
- 0 discovery errors;
- both source repositories reported `complete`.

The workflow pushed the existing branch `automation/public-site-discovery-refresh` to commit `63421fa68db498f065964db34d3bed00d4b74e35`, parent `9afa94343a294e4925f67f8a87b559cb697c6fd6`. The commit changes only `PUBLIC_SITE/generated/discovery.json`. The workflow's remote readback reported:

`READBACK_OK PUBLIC_SITE/generated/discovery.json sha256=084cac26b20e015364a980fe89cfef4cc17eccdba36586c4ae17c3c49c427194`

The branch is one commit ahead of current `main`. The commit is marked unsigned/unverified.

## 3. New control-plane defect: green conclusion despite failed PR creation

The workflow's `Create or update the pull request` step failed with:

`GitHub Actions is not permitted to create or approve pull requests.`

The workflow then emitted a warning that an authorized GitHub connector or administrator action is required. The PR-creation step is configured with `continue-on-error: true`; the warning step succeeds, so the overall Actions run concludes `success` although no new reviewable PR was created.

The branch query returns only PR #3249, which was merged on 2026-12-12. There is no open PR for the newly refreshed branch head. Thus the latest result is **generated, pushed to the existing branch, and branch-readback verified; PR creation not completed**. It is not a complete review-delivery success.

This is a distinct operational finding from the source-layer reader-policy defect already documented in [P0 issue #1747](https://github.com/Satobloc/HsH/issues/1747) and [currentness report #3308](https://github.com/Satobloc/HsH/issues/3308).

## 4. P0 remains active; refreshed artifact is not an accepted repair

The current generator blob `97ff9c6d00544251c05bd6bb6053907805438f3e` and reader-routing registry blob `277a94c553e2e17b61bb046a04781b4e44f2229f` remain unchanged. The registry requires explicit presentation-derivative routing and blocks default raw/workspace/control content. The generator still admits broad `.pdf`, `.md`, `.txt`, `.tex`, and `.json` paths, assigns generic `reader.html?mode=browse` targets, and extracts bounded Markdown/text excerpts without consulting that registry.

The refresh commit changes only the generated discovery JSON; it does not repair the generator/registry mismatch. Existing PR #2009 remains OPEN / DRAFT / UNMERGED and is not a complete registry-backed repair. The detailed A/B record findings and additional PR #2009 gaps remain in #3308; this report does not repeat that inventory.

Do not create or merge a PR for the refreshed discovery artifact as a P0 repair until the default-deny registry is actually enforced and exact-head regression tests cover all prohibited path classes and require registered derivatives for positive controls.

Paper A/B live routes remain `NOT_OBSERVED`; deployment and visitor acceptance remain `NOT_VERIFIED`. Code Grurple remains ACTIVE. Tern retains release/standdown authority. Repository snapshot freshness, branch readback, reader-policy safety, live rendering, and standdown are separate states.

## 5. Action and limits

- No new branch was created by this run; the scheduled workflow updated its pre-existing refresh branch.
- No PR was opened, merged, rebased, or edited by this run.
- No source code, presentation registry, paper, theory record, BEDROCK entry, task, task ID, schedule, phase, or worker ownership was changed.
- No live browser route was observed.
- No theory or paper gate was promoted.

**Next bounded repair:** make PR-creation failure visible as a non-success/explicit partial state (or use an authorized connector after source sanitization); then independently review the sanitized exact-head diff, and retain the separate live Paper A/B acceptance gate.
