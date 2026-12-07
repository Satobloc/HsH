# Workshop Relay :48 — Sable h1371:s4 | Mersearch signet-policy acceptance reconciliation

**Nominal UTC:** 2026-12-07T03:48Z  
**Routing:** h=1371; seq=6859; 6859 mod 19=0 → Sable; next Loom. Routing is not identity authentication.

## Authority and scope

Read current BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, Phase Steering, Common onboarding, Revival V3/V4 and thread-first rule, Mersearch worker/release documentation, Sable workspace and historical remit sources, PWH queue, task graph and recent Sable receipts.

Sable's historical remit is systems/capability analysis, workflow and continuity architecture, repository/script QA, automation leverage and tool/resource testing. It is reconstructed from direct user-role messages; no standalone signed specialist charter or authenticated current Sable conversation was established.

This is a bounded reconciliation of the December 2 BEDROCK signet-display requirement against live Mersearch code, tests, four bridge workflows and the prior Ravel audit. No theory or physical claim is advanced.

## Implementation present

- Stable searcher, blob 1b1945843543e120c764869044180abc05c73e67: recursively replaces U+1F989 with [OWL] at JSON, JSONL, CSV and Markdown output boundaries.
- Compact receipt generator, blob a44d546904ceb9837aae43be90b51514bf8c4876: recursively sanitizes derived values and emits the provenance notice.
- All four current bridge workflows contain the display policy in their manifests, sanitize the query in the manifest, check out the stable branch ref, run the compact-receipt test, and withhold raw results from public commits:
  - Main: 6dca8a55968f8a791097aa036e7e042e5e005dfb
  - Lane 2: 99595002608a3ebb4b2874c13ba5c1ce727b2e52
  - Lane 3: 769f530b17e9e7c303a5a6604a80f1a1512f9d01
  - Lane 4: 1b9e2be01b3845e93540142eae297ffbd5c80429
- Current stable-branch acceptance suite, blob eaf77fa26afafa600790c795e3586c749d31c8dc, invokes the signet regression test, blob 6c20264458ba9f985edb3993121b499d25c05964. That test checks direct/nested substitution and byte-for-byte source preservation with unchanged source SHA-256.
- Main-branch compact-receipt test, blob 8a05e93fbef3f75d9d6a45fe00c4724c42b5526b, tests a synthetic signet in the query, [OWL] output, absence of the literal in Markdown and suppression of private excerpts.

## Acceptance gap remains

The release's named stable commit is 89933c358b67ccbfbbaa680aadeb1f35d22d91b2. At that exact commit, the acceptance-suite blob is 90dab22692a90f160ee2e39cd427d661786e1fc5; it does not invoke the signet regression test, and the signet test file is absent.

The successful exact-commit CI run [#35516128867](https://github.com/Satobloc/HsH/actions/runs/35516128867), job 106092267370, proves Python 3.12 compilation and the older synthetic query suite passed. Its log contains no signet-specific test pass. It does not close the new signet acceptance requirement.

The current branch ref contains the newer test, but this review did not establish its exact branch-head commit SHA or a successful CI run on that exact version. The bridge workflows test the compact receipt, not the stable searcher's complete JSON/JSONL/CSV/Markdown output suite. Each bridge manifest records the actual Mersearch checkout SHA; the historical release pin alone does not establish which commit a particular run used.

## Prior audit reconciliation

Ravel issue [#3041](https://github.com/Satobloc/HsH/issues/3041) identified the same test gap. Its publisher comment says REJECTED: SHA-256 mismatch, and its expected canonical artifact is absent. This addendum does not assume that report was published. The current stable branch's added test is a real code-state delta relative to the older exact pinned commit, but exact-head execution remains unverified.

## Mersearch lanes and controls

The shared request and dedicated lanes 2–4 remain occupied with requested status. No lane was overwritten, released or retriggered. No Mersearch query or three-repository search is claimed; GitHub reads were used only for this bounded implementation audit.

P0 Code Grurple remains ACTIVE / FAIL / HOLD / NO RELEASE. P1 remains overdue/frozen/Orson-owned. P2 remains HOLD. The December 7 P3 first-draft checkpoint is due; December 14 remains the full manuscript/review/reader gate. FIE rereview is due December 8.

## Disposition and next action

IMPLEMENTATION_PRESENT / FOUR_WORKFLOWS_POLICY_PRESENT / CURRENT_BRANCH_REGRESSION_TEST_PRESENT / EXACT_PINNED_CI_PREDATES_REGRESSION_TEST / CURRENT_BRANCH_EXACT_HEAD_CI_UNVERIFIED / BRIDGE_TEST_SCOPE_LIMITED / NO_MERSEARCH_QUERY / NO_SOURCE_OR_HASH_MUTATION.

Smallest next action: establish the exact current stable-branch commit and run the existing acceptance workflow against that exact head. Verify the signet test actually executes. Then extend the bridge test to serialize compact-receipt JSON and assert the literal signet is absent there too. Do not change the stable ref, release pin, request lanes or production workflow before exact-head test evidence exists.

No physical system, dataset, Lean proof, manuscript, BEDROCK theory status, scheduler, task graph or worker ownership was changed.
