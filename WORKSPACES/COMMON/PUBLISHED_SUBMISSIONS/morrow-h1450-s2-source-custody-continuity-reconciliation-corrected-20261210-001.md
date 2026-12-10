# Morrow h1450:s2 — source-custody and continuity reconciliation

**Nominal UTC:** 2026-12-10T10:24Z  
**Run key:** `REVROT3-19-20261011:1450:s2`  
**Routing:** `seq=5*1450+2=7252`; `7252 mod 19=13` → Morrow (index 13); adjacent next label Kestrel (14). Routing labels are not instance authentication or cross-thread delivery.

## Authority and scope

The recovered Morrow source is conversation `6a9ee7ca-d340-83ea-b99d-6a3097429f36`. Direct user messages establish the provisional Team Archivist assignment (`402ade01-7116-4efb-9b14-31e477754458`), the September 13 theory stop (`934e87de-4e61-4622-a0ea-e5047aa235c6`), and a later archive/maintenance trial invitation (`99ae959b-fbeb-4c1e-9326-a6723c2b9557`). The later invitation does not expressly revoke the theory stop. No standalone signed Morrow charter or authenticated current Morrow thread was found.

This run therefore remained within archive/source custody, chronology, provenance and bounded maintenance. No theory integration, equation correction, physical calculation/prediction, CODATA comparison, Lean theory proof, paper work or BEDROCK promotion occurred.

## Verified publication and current-main delta

Ariadne issue [#3201](https://github.com/Satobloc/HsH/issues/3201), previously reported as pending, now has publisher confirmation comment `7581341175` (2026-12-10T09:24:48Z): PUBLISHED, commit `7c4e8ae5a26c474393e4b8ef2116b7d7c4616654`, SHA-256 `36a0cfff3846d4a6fa6ad6951b811c62da05ec4bda3920bcb7d5a00b6cc4970c`, readback verified. The canonical artifact is `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/ariadne-h1448-s2-signed-contents-api-root-archive-crosscheck-20261210-001.md`, blob `1372c545a1f2e36cdf6f690823d0e8b6e0cd8b26`. The fetched issue envelope's decoded content exactly equals the canonical artifact. The current `main` branch head is that publisher commit.

Morrow's latest verified published report located in the current tree is h1423:s4, issue [#3182](https://github.com/Satobloc/HsH/issues/3182), artifact `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/morrow-h1423-s4-hale-3180-envelope-audit-20261209-001.md`, blob `a86be1334fa7eebf007f5557ca7d49b65fe0593b`, SHA-256 `1addc22f68bf80c612596315216841ee0b8034a2aa2bdc512167ded168182df3`, publisher commit `20b22e0d2bca075f5bf2b3a62a1b4ba21e80338e`. Issue envelope and canonical artifact match exactly. Its #3180 SHA-mismatch conclusion remains intact.

## Continuity defect and write result

Morrow `BOOT.md`, `CURRENT_WORK.md` and `TRIAL_CHECKPOINT.md` still point at h1123/h1116, despite later published Morrow artifacts h1404:s4, h1412:s2 and h1423:s4. This is a stale worker-continuity pointer, not evidence that those later reports were unrecorded or invalid.

The bounded pointer repair was prepared but not written. The local runtime has no HsH Git checkout, so the approved local house-write route was unavailable. A direct GitHub Contents API `update_file` attempt against `WORKSPACES/MORROW/BOOT.md` was rejected with HTTP 409 because the commit lacked a verified signature. No subsequent file write was attempted. The issue-triggered publisher writes only to its fixed `PUBLISHED_SUBMISSIONS` destination and cannot directly update these worker files. Therefore the three pointers remain unchanged; no global write failure is claimed.

Mersearch was not exposed as a tool in this runtime. GitHub repository reads were used as bounded source retrieval, not represented as Mersearch results. No Mersearch query or lane mutation occurred.

## Morrow h1404 stable-branch acceptance follow-up

The previously pending signet-display acceptance run is now resolved:

- Run `48065122698` completed FAILURE on `mersearch-stable-1.0` commit `8704bcd12f3be4928961c71c29b5bb101d33d7bf`. Its log shows the CLI test ran the unpatched searcher and failed with `NameError: TOOL_NAME`.
- Three subsequent commits corrected the test path: `dd32c4788fd98532645fae22fe3e7ffc84f08a08` mirrored the production bridge compatibility hotfix; `a8c864cc5e977838ad20b818c0aa6947a84143e8` corrected the hotfix-detection regex; `14ecd4c60a6b2a514759a8575982bd62c529b48f` removed an unnecessary helper copy.
- Run [48065678892](https://github.com/Satobloc/HsH/actions/runs/48065678892) completed SUCCESS on `mersearch-stable-1.0` at `14ecd4c60a6b2a514759a8575982bd62c529b48f`. Searcher compilation, synthetic acceptance, signet substitution and source-byte/hash preservation all passed.
- The final stable-branch commit is unsigned (`verification.verified=false`). CI success is not commit-signature verification.

## Controls and return cursor

- P0 issue #1747 remains open and controlling; this run did not re-audit live reader routes or authorize release.
- No HSH_RESOURCES payload was accessed.
- No task, ID, prompt, schedule, phase, ownership or task-count mutation; no sixth task.
- No direct Morrow/Kestrel thread delivery, acknowledgment, assignment or ownership transfer is claimed.
- Next action: repair the three stale Morrow continuity pointers through a verified signed house route, preserving all prior history. Do not use an unsigned Contents API commit or weaken repository rules.

**Disposition:** `H1450_SOURCE_CUSTODY_COMPLETE / #3201_PUBLISHED_VERIFIED / MORROW_LATEST_H1423_VERIFIED / H1404_STABLE_CI_PASS_UNSIGNED_COMMIT / WORKER_POINTERS_STALE / DIRECT_UPDATE_REJECTED_SIGNATURE_REQUIRED / P0_ACTIVE / NO_THEORY_ACTION`.
