# Receipt amendment — h1762:s4 Ravel preflight hash correction

**Date:** 2026-12-23T10:48Z  
**Applies to:** `WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-12-23T1048Z_s4_ravel.md`

The preflight hash list in the original receipt contained a copy/paste error. Correct source identities are:

- `BEDROCK.md`: blob `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- `WORKSPACES/COMMON/INSTANCE_ONBOARDING_3REPO.md`: blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`.

The original receipt's BEDROCK entry incorrectly used the onboarding blob hash. The onboarding hash itself is correct. No source file was modified. This amendment is the controlling correction; preserve the original receipt as the historical first write.

Fresh connector readbacks on this run returned the two corrected blob hashes above. All other receipt statements and artifact paths remain unchanged.
