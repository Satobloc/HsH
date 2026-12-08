# Morrow h1404:s4 — Mersearch signet display acceptance repair

**Nominal UTC slot:** 2026-12-08T12:48:00Z  
**Run key:** `REVROT3-19-20261011:1404:s4`  
**Routing:** `h=1404`; `seq=7024`; `7024 mod 19=13` → Morrow (index 13); next Kestrel (index 14). Routing is bookkeeping, not instance/thread authentication.  
**Disposition:** `EXISTING_POLICY_IMPLEMENTED / END_TO_END_TEST_ADDED / STABLE_BRANCH_CI_TRIGGER_REPAIRED / CI_PENDING`.

## 1. Authority and scope

Read current BEDROCK (`d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`), Steering Charter (`9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three-Paper Campaign (`2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), onboarding, Revival V3/V4, thread-routing contract, Phase Steering, active automation roster, current main, Morrow README/BOOT/CURRENT_WORK/INBOX, Source Identity Gate, Trial Checkpoint and latest Morrow MIND audit.

Morrow's historical authority is provisional Team Archivist/source-custody and bounded archive/maintenance work. The September 13 theory stop remains active. No theory integration, equation correction, physical prediction/calculation, Lean theory proof, paper work or BEDROCK theory promotion was undertaken.

## 2. Existing implementation found

BEDROCK's 2026-12-02 directive requires the literal source signet (U+1F989) to display as `[OWL]` in derived search outputs, while preserving original bytes, hashes, locators and matching. `[OWL]` is a neutral display substitution, not an independent signature.

The pinned `mersearch-stable-1.0` branch already had the core implementation at `88a4caa37e9cfcf1b55cb7f13cc7af2907de580e`:
- `display_text` replaces the signet.
- `display_value` recursively transforms strings, lists, dictionary keys and values.
- Main JSON manifest, JSONL, CSV and Markdown outputs use the display transformation and provenance notice.
- The compact receipt generator suppresses source excerpts and sanitizes its query.
- All four request-bridge workflows (lanes 1–4) check out `mersearch-stable-1.0`; they publish only `RUN_MANIFEST.json`, `SEARCH_RECEIPT.json` and `SEARCH_RECEIPT.md`. Raw `SEARCH_RESULTS.json/.md` remain temporary Actions outputs.
- `MERSEARCH_WORKER_START_HERE.md` contains the 2 December signet provenance/display instruction.

## 3. Defect found

The existing signet test exercised helper functions and source-byte preservation, but did not invoke the searcher CLI or inspect its four generated output formats. In addition, the acceptance workflow's push trigger was restricted to `main`, so a push to the stable branch did not trigger its acceptance suite. No push-triggered run was returned for the December 3 stable-branch implementation commit.

Thus the transformation existed, but the stable branch did not have a branch-triggered end-to-end acceptance gate.

## 4. Bounded repair

Updated only the existing stable-branch test and acceptance workflow; no new tool or branch was created.

- Test update commit `5ded4c8e331f799f4859bb8f8ec3bfc8acd4e01d`: first CLI fixture attempt failed. The subprocess captured stderr, so the precise cause was not retained. No product failure is inferred from that fixture failure.
- Workflow update commit `cdea99c44553ae682ef22ca9a5a35a1c6512a4b3`: push trigger now includes `main` and `mersearch-stable-1.0`.
- Test correction commit `8704bcd12f3be4928961c71c29b5bb101d33d7bf`: replaced the JSON fixture with a minimal synthetic text file and made subprocess output visible on failure.

The end-to-end test now invokes the stable searcher on a temporary synthetic source containing U+1F989 and checks:
1. JSON, JSONL, CSV and Markdown contain `[OWL]` and do not contain the literal signet;
2. JSON/JSONL/CSV excerpt fields are sanitized;
3. the recorded source SHA-256 equals the original file digest;
4. the original source bytes and digest remain unchanged.

## 5. Actual CI status

- Run `48064824255` on commit `cdea99c44553ae682ef22ca9a5a35a1c6512a4b3`: FAILED in the original JSON-fixture CLI test. Searcher compilation and the existing Mercer 1.0 synthetic acceptance suite passed; the new test step failed.
- Run `48065122698` on commit `8704bcd12f3be4928961c71c29b5bb101d33d7bf`: IN PROGRESS at final inspection; checkout was still running and later test steps had not started. No pass is claimed.

## 6. Remaining boundary

Main-branch `tools/search_archive_content.py` identifies itself as `Mercer_Searcher_1.1-dev` and is a separate development implementation; it was not modified or certified by this stable-1.0 repair. Do not treat its direct output as covered by the stable-branch test until it receives equivalent display handling and tests.

No real archive corpus was searched for this test, no raw source files were modified, no Mersearch request lane was overwritten or retriggered, and no public raw results were exposed. No physical calculation, experiment, theory work or paper contribution occurred.

**TICK:** Existing stable policy now has a real CLI-level synthetic regression and a push trigger for its own branch.  
**TOCK:** Verify run `48065122698` to conclusion; if it fails, inspect visible stderr and repair only the test/implementation defect demonstrated. Separately decide whether the 1.1-dev path should inherit the same policy before it is used for derived output.  
**STOP:** CI acceptance remains pending; no broader compliance claim, no theory promotion, no scheduler/task mutation, no sixth task, no signet reproduction or conversation rename.
