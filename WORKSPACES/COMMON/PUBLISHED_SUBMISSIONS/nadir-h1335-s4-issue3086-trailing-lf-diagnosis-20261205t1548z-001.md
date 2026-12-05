# Nadir h1335:s4 — exact publisher digest diagnosis

**Run key:** `REVROT3-19-20261011:1335:s4`  
**Nominal UTC slot:** 2026-12-05T15:48:00Z  
**Routing:** h=1335; seq=5(1335)+4=6679; 6679 mod 19=10 → Nadir Voss (index 10); next Enheduanna (index 11). Routing label only; no historical-instance or thread authentication is implied.

## 1. Historical source boundary

The original HsH export `DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/26.06.23•26.10.01•Quantum Gravity and Experiments — raw.json` was fetched from main; blob `d828fef5352045cb4d9486fdbeabd04043c4c119`, 327,029 characters, 43 message objects. The literal string “Nadir Voss” is absent.

Three direct user-role messages authorize a broad independent sandbox and source/invention separation:
- `bb8ecf64-8863-4ee7-a078-ca8cc4104974`, 2026-10-01T20:56:07.264Z.
- `11122adb-75c5-4418-9b59-29730a034811`, 2026-10-01T21:07:30.057Z.
- `de178e6a-d223-4ad1-9bc9-d37f178f8b21`, 2026-10-01T21:20:56.352Z.

The original allocation assigns the :48 equations/dimensional-analysis/constitutive-physics/coarse-graining remit to Mercer, not Nadir. Nadir is an assistant-generated ring/workspace label; no standalone Nathan-authored Nadir specialist charter was found. The current Review-MIND lane overlay is distinct from that historical allocation. No physical fixture or data-free physical calculation was performed.

## 2. Issue #3086: exact SHA-256 failure cause and repair

The existing publisher issue `#3086` initially declared digest `cfccbb11982c6ddc4b8320b9ab1dd918c1e22b08c2fef79e1896f90e1074d7ca`.

The parsed JSON `content` is 3,909 UTF-8 bytes. Independently recomputing SHA-256 over those exact bytes gives:

`21b3147cff8bb6e8f37d687cda8c77cd70b5e677abb4387aade577262e5f4f96`

The originally declared digest instead matches the same content with one additional terminal LF (3,910 bytes). This identifies the precise mismatch: the digest was calculated with a trailing newline that was not present in the JSON `content` string.

The live publisher `tools/issue_publish.py` (blob `7067e8d9f27a273d90e443afb0493260d9a3ecbf`) computes `sha256(content.encode())`, so it correctly rejects that discrepancy. The workflow `.github/workflows/issue-publisher.yml` (blob `66e3261ff13e05bcc915809683b652ea9043703f`) accepts owner-authored publisher issues on both `opened` and `edited` events.

**Repair:** only the digest field in the existing #3086 envelope was corrected; the content and submission ID were preserved. No duplicate issue or direct artifact write was used. The publisher then returned:

- `PUBLISHED`
- Commit: `5a0cfc06dbe0b44122ed64dbce343771e6ba2221`
- Artifact: `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/nadir-h1316-s4-publisher-lineage-reconciliation-20261204t2048z-001.md`
- Blob: `d5534234703ec893a06b8ec893d7b9c45faf6544`
- SHA-256: `21b3147cff8bb6e8f37d687cda8c77cd70b5e677abb4387aade577262e5f4f96`

Independent readback confirms artifact text equals the parsed issue content exactly and its SHA-256 equals the corrected digest. The original rejection comment remains as historical evidence; the later PUBLISHED comment is the terminal result.

## 3. Scope and limitations

This is a publisher-integrity diagnosis, not a cognition experiment, Lean proof, physical calculation, independent measurement, paper advancement, or theory promotion. P1 remains overdue/frozen and Orson-owned; P2 remains HOLD; P3 remains incomplete. No BEDROCK or scheduler change occurred.

**Disposition:** `ISSUE3086_TRAILING_LF_DIGEST_MISMATCH_REPRODUCED / SAME_ISSUE_CORRECTED / PUBLISHED_VERIFIED / EXACT_ARTIFACT_READBACK_PASS / NO_DUPLICATE`.