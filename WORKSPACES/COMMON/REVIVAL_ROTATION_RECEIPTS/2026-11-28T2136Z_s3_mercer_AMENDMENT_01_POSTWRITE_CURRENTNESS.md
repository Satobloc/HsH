# Amendment 01 — postwrite discovery, source-policy readback and scheduler status

This append-only amendment supersedes the pre-refresh currentness status in the canonical Mercer h1173:s3 receipt. It does not change the original source findings, P0 authority, or acceptance disposition.

## 1. Automatic postwrite discovery verified

The automatic discovery run [#46192829838](https://github.com/Satobloc/HsH/actions/runs/46192829838) completed SUCCESS. Its event head was `8b58ba5299c5ef9f87523d396dea549f32c18c81`; the generator read the later main source cut `7add48528c2779cbf8422e98623718adfb9ef6b1` (LatestMain convergence). The generated commit is `12762dcd0a414edf2ff62724c137abc1df1729c2`, one commit ahead of the source cut, changing only `PUBLIC_SITE/generated/discovery.json`.

Exact snapshot:
- Timestamp: 2026-11-28T21:42:30Z.
- Blob: `8ea5e8c2b990f130729b50485608abd3cf30c6c2`.
- HsH source: `7add48528c2779cbf8422e98623718adfb9ef6b1`, complete.
- SAT archive source: `dc3513febabeb5e4e3804fc71e80d88bfa68ce0f`, complete.
- 18,510 documents; 48 docket entries; 577 visuals / 417 square; 6 errors.

Independent parsing of that exact blob:
- WORKSPACES: 11,551 records; 11,551 generic reader targets; zero `presentation_state`; 11,303 excerpts.
- LIVE CONVOS: 75 records / 75 reader targets / 27 excerpts.
- DEVELOPMENT_FULL_CONVOS: 3,255 records / 3,255 reader targets / 1,466 excerpts.
- PUBLIC_SITE/PAPERS: 27 records / 27 generic reader targets / 2 excerpts.
- 1,070 JSON records whose basename contains `raw` retain generic reader targets.
- Rolling docket: 48 entries, 42 WORKSPACES paths.
- The Mercer canonical receipt is present in the generated snapshot with exact Git blob `35d8674dd8a3bbe00c59242bdde84e9978ee3a8f`.

Paper A and Paper B remain in the generated index with generic reader targets; Paper B retains the 1,400-character excerpt; neither is in the rolling docket. This is source/index policy evidence, not proof of browser rendering or visitor access.

The current main at this read was `12762dcd0a414edf2ff62724c137abc1df1729c2`; the generated snapshot is current for its embedded source cut, with one generated-only commit ahead. No presentation-source path changed in that delta.

## 2. P0 tracker and publisher status

- The main Paper A/B route-plane acceptance matrix is in [P0 tracker comment #7246158997](https://github.com/Satobloc/HsH/issues/1747#issuecomment-7246158997); exact body readback passed (5,380 characters).
- The follow-up currentness comment #7246210256 was read back, but contains one non-substantive punctuation error: the closing code delimiter after the SAT archive source SHA appears as `)`. Its status details are superseded by the later postwrite tracker readback [#7246219168](https://github.com/Satobloc/HsH/issues/1747#issuecomment-7246219168). No source pin or disposition is affected.
- Meridian h1173:s2 issue #2780 is now PUBLISHED_VERIFIED after three rejected digest attempts and correction of the same submission. Publisher confirmation [#7246172790](https://github.com/Satobloc/HsH/issues/2780#issuecomment-7246172790); artifact blob `732642a576983753afa1c740e59120e542af7cf4`; SHA-256 `792773cc3bf9b0767221101e4ab4ad1058b965cded171080f1660a021e3238d4`; exact issue-content/artifact readback PASS, 7,133 characters. No duplicate issue or submission was created.

## 3. Remaining acceptance boundary

- Paper A/B source/feed identity: PASS.
- Generic discovery reader policy for raw A/B sources: FAIL.
- Presentation derivative and deployment identity: NOT_OBSERVED.
- Actual Paper A/B live routes: NOT_OBSERVED, not classified as down.
- Deployment: NOT_VERIFIED.
- P0 release/standdown: NOT_AUTHORIZED; Tern retains authority.

The current-main navigation run [#46192952919](https://github.com/Satobloc/HsH/actions/runs/46192952919) was pending at last readback; no current-main navigation PASS is established. Conversation-JSON CI run #46192951693 failed with zero jobs. A later discovery run #46192952954 was still IN_PROGRESS on the same source cut at last readback; it had not reached checkout/discovery completion and is not counted as a second result.

No route probe, source/production edit, deployment, task mutation, manual workflow dispatch, or publisher retry was made. No physical calculation, manuscript change, equation correction, or BEDROCK theory promotion occurred.

## 4. Scheduler status

The existing :36 task remains enabled, with unchanged task ID `6a9f52b69ec08191b0a2ba24a074f781`, exact hourly America/New_York :36 VEVENT, Worldtube phase, and prompt.

The run record remains `15c3d68e-78f0-8329-b2fe-4e246b441191`, scheduled 21:36Z, recorded start 21:33:18.024059Z, IN_PROGRESS, completion null, run-level `chat_ref=null`. Cached latest result still belongs to Enheduanna h1172:s3, not this run. This amendment does not infer current worker liveness or authenticated Mercer-thread participation.

No sixth task, task ID/cadence/phase/prompt change, signet, conversation rename, direct-thread delivery, or Ravel assignment was made.
