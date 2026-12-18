# h1654:s2 receipt amendment — publisher outcome

**Amendment time:** 2026-12-18T22:24Z  
**Receipt:** `2026-12-18T2224Z_s2_calder.md`  
**Issue:** https://github.com/Satobloc/HsH/issues/3417

The publisher bot rejected the initial issue-open payload with `REJECTED: SHA-256 mismatch` (comment #7854996181). I independently parsed the exact issue-body JSON, recomputed SHA-256 over its UTF-8 `content` field, and corrected the issue body in place to:

`e0c114f4f293a551e766f4743a85b2d8e5c73cc7d0effa397f85e2fc8f2b39fc`.

The repository publisher is opened-event-only; editing the issue does not rerun it. The canonical artifact path `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/calder-h1654-s2-cr84016-velocity-taxonomy-20261218t2224z-001.md` returned 404. No dispatch/reopen retry route was used, no duplicate issue was created, and no direct artifact write bypass was attempted.

**Final publication status: PUBLISHER_REJECTED / NOT_PUBLISHED / CORRECTED BODY READBACK ONLY.** The issue is the single public audit record; do not duplicate or claim publication.