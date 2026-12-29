# Routing correction — h1913:s12 receipt

**Correction date:** 2026-12-29  
**Affected receipt:** `2026-12-29T1748Z_s12_morrow.md`  
**Controlling roster:** `REVIVAL_ROTATION_V3_2026-10-11.md`

The affected receipt correctly computes:

`h=1913; seq=5h+4=9569; 9569 mod 19=12`.

It incorrectly labels index 12 as Morrow. The fixed zero-based ring is:

- index 12: Tern Rook
- index 13: Morrow

Therefore the correct scheduled routing labels for h1913:s12 are **Tern Rook (selected), Morrow (next)**. The original receipt is preserved unchanged; this amendment corrects its routing label only.

This is not authentication of a Tern Rook or Morrow instance, not evidence of a specific worker's participation, and not proof of cross-thread delivery. The prior report remains an existing repository artifact with its source and execution attribution limitations intact.
