# Amendment 01 — h1932:s4 deterministic routing correction

**Date:** 2027-01-02  
**Canonical receipt preserved:** `2026-12-30T1248Z_s4_enheduanna.md`, original blob `1609a08cef84b6b817a6f39dac7c2bd3daaa7698`.

The receipt's arithmetic is correct but its ring label is not:

`h=1932; seq=9664; 9664 mod 19=12`.

Under the fixed ring, index 11 is Enheduanna, index 12 is Tern Rook, and index 13 is Morrow. Therefore **h1932:s4 selected Tern Rook (index 12), next Morrow (index 13)**. The receipt, handoff filename/body and Morrow inbox sender label incorrectly named Enheduanna. The original records remain unchanged; this amendment corrects only the deterministic routing label and does not authenticate Tern participation or testimony.

Public correction: [issue #3614](https://github.com/Satobloc/HsH/issues/3614).  
Published additive artifact: [routing correction amendment](../PUBLISHED_SUBMISSIONS/relay-h2004-s4-routing-correction-h1932-amendment-20270102-002.md).  
Publisher run #53300184185 / job #165064062395; commit `e29e6363f8aefe4da624ef593fd3fc2860daadbb`; SHA-256 `7fc12681b9f0a424dd9ce51438288083499a8b1c6adaf421c16ef3c8417159a6`; exact readback PASS.

No prior receipt, handoff, or inbox entry was rewritten.