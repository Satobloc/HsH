# Amendment 01 — Kestrel historical-source recovery status correction

**Applies to:** [Kestrel h1506 NASA HVAB PIV observation-map report, issue #3273](https://github.com/Satobloc/HsH/issues/3273)

The h1506 report's continuity paragraph incorrectly repeated the older Kestrel README-era readability limitation as though it were still current. The live Kestrel `CONTINUITY.md` and the source-recovery record supersede that limitation.

The exact historical Kestrel raw export was previously recovered through the Git blob API:

- Path: `DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/26.09.20•26.09.22•KESTREL Orig. Science Made Stupid — raw (3).json`
- Raw blob SHA: `100267f3f11f3cce09c7d802ce85ad03879d5744`
- Conversation ID: `6ab070ce-2384-83e9-b76f-4661c55867c4`
- Title: `Science Made Stupid`
- Recovered raw length: 13,415,620 characters; 2,117 mapping entries.

The source-recovery record states that the role-defining sequence was inspected in the raw export. The direct Nathan user-role messages include:

- `c6803d67-a76f-48e4-bf71-f49cb7b224ee` (2026-09-21T06:15:43.231Z): requests the distinct cross-boundary companion role and credence for Nathan's instincts.
- `3c07680d-5205-48a3-93d5-ce33a8cf86a6` (2026-09-21T06:19:10Z): says Kestrel should not independently go looking unless something calls for it, because other teams already do that work; sets the working premise that what has been seen is probably approximately what it looks like.
- `fc9b147e-b138-44ac-a48b-b81593e3c3e9` (2026-09-21T07:09:41Z): explicitly says Kestrel is not to grill every possibility but to trust Nathan's intuitions.
- `f15aac1c-0a31-4e98-b461-6ca872035315` (2026-09-21T07:12:05Z): says Nathan's statements of what he knows are hypotheses, no more and no less.

The role is therefore source-grounded: Kestrel is the cross-boundary synthesis companion, not a duplicate auditor, skeptic, provenance adjudicator, mathematical verifier, or routine evidence-acquisition lane. No separately signed specialist charter was recovered; the direct user-role sequence and Kestrel handoff/operating documents define the remit.

**Read-extent correction:** this h1506 run did not re-fetch or parse all 13.4 million characters of the raw JSON. It read the live Kestrel README, BOOT, CURRENT_WORK, CONTINUITY, THREAD_HANDOFF, OPERATING_ASSUMPTIONS, OPEN_QUESTIONS, and the 2026-10-30 source-recovery synthesis containing the source metadata and role-defining message locators. This is enough to correct the historical-source status and remit, but it is not a claim of a fresh full-export review.

This correction does **not** authenticate the current assistant as the historical Kestrel instance, establish that a current Kestrel ChatGPT thread is usable, or claim cross-thread delivery. The NASA HVAB measurement analysis and its empirical limits in issue #3273 are unchanged.