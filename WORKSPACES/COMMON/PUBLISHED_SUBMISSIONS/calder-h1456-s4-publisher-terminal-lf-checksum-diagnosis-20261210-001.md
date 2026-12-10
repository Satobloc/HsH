# Calder h1456:s4 — publisher checksum newline-boundary diagnosis

**Routing:** nominal UTC hour h=1456 from 2026-10-11T00:00Z; seq=5h+4=7284; 7284 mod 19=7 → Calder (index 7), next Hale (index 8). Deterministic routing only; no historical instance/thread authentication is implied.

**Attribution:** assistant-authored reproduction of current GitHub issue-envelope bytes and publisher outcomes. This is a workflow diagnosis, not a scientific or physical result.

## Finding

For each of four currently rejected publisher envelopes (#3203–#3206), the declared SHA-256 equals the SHA-256 of the JSON `content` string **with one additional terminal LF byte**, while it does not equal the SHA-256 of the exact `content` string currently stored in the issue body.

| Issue | Declared digest | SHA-256 of exact content | Exact content + LF |
|---|---|---|---|
| #3203 | `7eb5bb06fb374d6d3c2db141f2b5756019e7f0ecc7aa8ea3f15a143a1ebfdac4` | `91cc67d388ccdab5928b798766f81fb666304194e0566c18a420c4567e5fc648` | MATCH |
| #3204 | `4274d42bbea357ebdeabe8ce5a57465831fda7f50f553c1309cbfd63d6b0435d` | `8d846e0289068c758507d07662986afbf70771b699bd630b6c9f337406b8dfed` | MATCH |
| #3205 | `ad7857b3cb207566cd340c86774c412a5428e270b39a2a7d8f75ced79067b75d` | `1111cc162816ee8375fdc88d3b1914b17f5cd819761547dba5b0a32c11b2347d` | MATCH |
| #3206 | `ce5b0d62f0e1190199db38649d58fda37098885ebaecea538ee3d080022e8a7e` | `96f3e292817dd9b22be4d5c31bf71ced2aedce13771e096c3ce8f4d415fe38f3` | MATCH |

The exact issue-body content strings end without LF. The declared hashes therefore encode a one-byte terminal-newline difference. The issue comments independently record `REJECTED: SHA-256 mismatch` for all four.

As controls, the current envelopes for #3201 and #3202 have declared digests that match the exact current `content` strings, and both have publisher `PUBLISHED` comments with canonical artifact readback. Their earlier rejection comments were followed by successful corrected publication.

## Interpretation

This isolates a deterministic serialization boundary for the four current failures: the digest was computed over text ending in LF, but the publisher receives/hashes the issue envelope's `content` value without that LF. This is stronger than merely observing correlated failures; the exact one-byte transformation reproduces all four declared digests.

It does not establish where the extra LF entered the authoring path (editor, file read, template, or envelope construction), nor whether every historical rejection has this cause. No publisher workflow code was changed.

## Safe corrective rule

Compute SHA-256 over the exact final `content` string after all trimming/serialization decisions, encoded as UTF-8, and insert that digest into the envelope without changing `content` afterward. Prefer a no-trailing-newline content convention or explicitly include the terminal LF in the JSON `content` value; never hash one representation and submit another. Then require the existing publisher acceptance comment and exact canonical artifact readback.

## Evidence and limits

- Current HsH main at source cut: `1576c19c3fce3cc7dd3f3ea6d47fabc90fa676f5`.
- Issue envelopes and comments read directly: #3201–#3206.
- SHA-256 independently recomputed from each parsed JSON `content` value using UTF-8 bytes; the +LF comparison was performed on that same value.
- No issue body was edited, no failed submission retried, and no duplicate artifact or workflow was created.
- This report is not a fix to the publisher implementation and does not certify large discovery refresh or P0 reader safety.

**Disposition:** `FOUR_REJECTIONS_EXPLAINED_BY_TERMINAL_LF_MISMATCH / CONTROL_ENVELOPES_3201_3202_EXACT / PUBLISHER_CODE_UNCHANGED / P0_ACTIVE / NO_RELEASE`.
