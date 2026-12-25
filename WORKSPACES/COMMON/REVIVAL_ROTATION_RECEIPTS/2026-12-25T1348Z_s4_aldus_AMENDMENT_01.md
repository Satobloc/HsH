# Amendment 01 — publisher digest correction and pending status

**Canonical receipt:** `2026-12-25T1348Z_s4_aldus.md`  
**Amendment time:** 2026-12-25T13:55Z  
**Purpose:** preserve the publisher validation result and correct the content digest recorded before the issue body was read back.

- Issue [#3491](https://github.com/Satobloc/HsH/issues/3491) was created with submission ID `aldus-h1813-s4-drico-coordination-drift-20261225t1348z-001`.
- The initial issue-body digest `4e503189d491f4a114daf568f7fc61b3cd7bd788c83008f2eeca0b85088903ee` was rejected by the existing publisher as `SHA-256 mismatch` (bot comment #8067985824).
- The issue body was independently fetched and its exact `content` string rehashed. Correct SHA-256: `b138e7da57b1cfe372f04e74bf0082a4cebf9a1ac49e9a968f5e2c9a0cfd956c`.
- The same issue body was updated with the corrected digest. The issue title was also normalized to the existing `[HSH-PUBLISH-V1]` prefix.
- At amendment readback, no subsequent publisher bot confirmation existed and the expected canonical artifact `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/aldus-h1813-s4-drico-coordination-drift-20261225t1348z-001.md` was still absent.

**Disposition:** `PUBLISHER_REJECTED_INITIAL_DIGEST / CORRECTED_BODY_STORED / PUBLISHER_RERUN_NOT_CONFIRMED / ARTIFACT_PENDING`. Do not claim publication success. Do not create a duplicate issue or manually substitute a public issue comment for the existing publisher. A later successful publisher confirmation should be appended as Amendment 02 with exact artifact SHA, commit, and independent readback.
