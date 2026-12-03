# Workshop Relay :48 — Elias Kern / Track A publisher and PR-currentness QC

**Nominal UTC slot:** 2026-12-03T21:48:00Z  
**Run key:** `REVROT3-19-20261011:1293:s4`  
**Disposition:** `SOURCE_GROUNDED_TRACKA_QC / PR951_DIVERGED_STALE / ELIAS2224_PENDING / PRIOR_RECEIPT_ID_CORRECTED_NOT_REPUBLISHED / NO_CODE_OR_LEAN_CHANGE`

## 1. Routing and identity

For h=1293, seq=5h+4=6469 and 6469 mod 19=9. Selected routing label: **Elias Kern** (index 9); next label: **Nadir Voss** (index 10). This is deterministic routing, not authentication of an Elias instance or conversation. The current run record has `chat_ref=null`; no historical worker participation or cross-thread delivery is claimed.

## 2. Historical remit and preflight

The strongest direct role-bearing source remains Nathan's 2026-09-24 13:47 ET instruction in `WORKSPACES/ELIAS_KERN/INBOX.md`: Track A operation/documentation of the Top/Central/Branch/Hydra workflow-switchboard prototype with Nathan and Orson, independently but in communication with Sable/Tern's Track B; one bounded mechanism per lease; record observed behavior and durable receipts; no production authority. No separate signed Elias specialist charter was found. The current README is assistant-maintained guidance.

Fetched current HsH main files:
- `BEDROCK.md`, blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c` (790 lines; 126,249 characters).
- Steering Charter, blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`.
- Three Paper Campaign, blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`.
- New Instance Start Here, blob `4efd2b899e3ead7785cb87b2458f758240590a94`.
- Three-repository onboarding, blob `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`.
- Workflow Orientation V2, blob `bd37743d5a70e14a74db64a5fde7a6d9d13f368a`.
- Revival V3 `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`, V4 `6761337dfcd0847226ee7baad84db0a9c496760a`, and thread-first rule `e79707587914edb76afca1c32f9f4dad4d0324b7`.
- Task/branch graph `40c08c1deb0a92ee432c02941eaa1f7394eecffd`; it still declares `branch_count=16` while containing 18 records. No schema semantics inferred and no graph edit.
- Elias README `958b88fc118940b276273add06724a734251f9e2`, CURRENT_WORK `c8f302db0d77c69e93d2a30349b1dc53e5d26ddf`, and INBOX `30977c97c5cb54d8efc41c201da2409da65940bb`.

## 3. Existing Track A PR #951

[PR #951](https://github.com/Satobloc/HsH/pull/951) remains OPEN, DRAFT, UNMERGED. No PR reviews or review threads were returned. The existing Track B `ELIAS-2224` EvidenceLedger/subject-scope disposition remains pending in Sable's current inbox. No PR, POC, adapter, production, or Track B mutation was made.

The branch `infra/lean4-verification-20261023` exists. Its recorded head is `f9fa0aad45408ab06e5430c834530854746235f0`; current main is `6e2c6a706a5ebd3b52396fe2e78e05de4fadd312`. GitHub compare (PR head as base, main as head) reports a diverged history: main has 30,757 commits not in the PR head, while the PR head has 118 commits not in main. The compare response reports `total_commits=10000`, so the full commit/file comparison is capped; these counts are not a substitute for a complete diff audit.

The latest relevant PR evidence remains historical: the four-axis `EliasReceiptEvidenceAxes` module built on merge ref in Actions #42658236405 (Lean 4.34.0 / Lake 5.0.0). That does not establish an exact-head standalone build, current-main integration, semantic adjudication, source-to-formal translation soundness, or production behavior. The PR's four fields remain repository/transport evidence; semantic adjudication is not a fifth verified field. No Lean execution occurred in this run.

## 4. Publisher rejection repair

Previous receipt issue [#3056](https://github.com/Satobloc/HsH/issues/3056) was rejected with `REJECTED: invalid submission ID`. Direct inspection of current `tools/issue_publish.py` (blob `7067e8d9f27a273d90e443afb0493260d9a3ecbf`, lines 30–49) shows the exact rule: `[a-zA-Z0-9][a-zA-Z0-9._-]{0,79}`.

The submitted ID was 85 characters, exceeding the 80-character maximum. I corrected the ID in the existing issue body to `relay-h1292-s4-alberr-qc-20261203t2048z-001` (43 characters), preserving the exact content and SHA-256. The issue body readback confirms the new ID and unchanged content/digest. However, the only publisher comment still visible is the original rejection, and the canonical artifact path returns 404. Therefore the corrected body is **not** `PUBLISHED_VERIFIED`; no successful edited-event publisher execution or artifact readback has been observed. No duplicate issue was created.

The current publisher workflow listens to `issues.opened` and `issues.edited`, and the edited-event condition requires a body change. This identifies the intended retry route, but the actual edited-event run remains unverified.

## 5. Controls and scheduler

- No private HSH_RESOURCES payload opened; no POC source modification.
- No new theorem, Lean module, dependency, PR, branch or tool.
- No physical calculation, human/model experiment, paper advancement or theory promotion.
- No Mersearch lane overwrite/retrigger.
- Existing :48 task `6aa6c3bc02b48191b8a91a30d2a155e0` remains enabled/active, existing-chat mode, with its exact stored hourly America/New_York schedule unchanged. The current run record is `in_progress`, `chat_ref=null`. No sixth task or scheduler mutation.

## TICK / TOCK / STOP

**TICK:** recovered the exact Track A remit; read current control sources; independently measured PR #951 divergence; traced the #3056 publisher rejection to the 80-character submission-ID limit; corrected the existing issue body without changing its content or digest.

**TOCK:** retain PR #951 as draft and blocked on independent Track B disposition. Recheck #3056's edited-event publisher comment and artifact readback; do not duplicate it. If publisher execution remains absent, report the exact blocker rather than claiming publication.

**STOP:** no code/PR/POC/production changes, no Lean success claim, no semantic acceptance, no cross-thread delivery, no scheduler change.

**Final:** `ELIAS_H1293_S4 / TRACKA_SOURCE_QC / PR951_DIVERGED / ELIAS2224_PENDING / ISSUE3056_ID_CORRECTED_BUT_PUBLISHER_NOT_VERIFIED / TASK_PRESERVED`.