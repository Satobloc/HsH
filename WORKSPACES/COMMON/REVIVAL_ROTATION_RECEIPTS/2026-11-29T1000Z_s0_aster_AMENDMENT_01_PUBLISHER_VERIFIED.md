# Amendment 01 — publisher verification and trigger-source correction

**Applies to:** [Aster h1186:s0 canonical receipt](2026-11-29T1000Z_s0_aster.md)  
**Original run key:** `REVROT3-19-20261011:1186:s0`  
**Disposition:** `PUBLISHED_VERIFIED / EXACT_ARTIFACT_READBACK / ORIGINAL_RECEIPT_STATUS_SUPERSEDED`

This amendment corrects only the publication disposition and publisher-trigger explanation in the original receipt. It does not change the source audit, historical attribution, geometry limitations, paper gates, or physical-evidence status.

## 1. Corrected publisher outcome

The original receipt accurately recorded the first publisher rejection caused by the uppercase schema value `HSH-PUBLISH-V1`. That was an intermediate state, not the final publication state.

The existing issue #2814 was subsequently corrected in place to use the required lowercase schema value `hsh-publish-v1`. The existing publisher then accepted the same submission ID:

`aster-h1186-s0-sat-clean-eval-geometry-addendum-20261129-001`

Publisher confirmation: [issue #2814 comment #7260034136](https://github.com/Satobloc/HsH/issues/2814#issuecomment-7260034136).

- Canonical artifact: `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/aster-h1186-s0-sat-clean-eval-geometry-addendum-20261129-001.md`
- Publisher commit: `110eb76cd970eb84674cb828512642cdcd523e3f`
- Artifact blob: `c15eec397d1847df60096331a2dcf063d07755ba`
- Publisher SHA-256: `7c0a48bad49e3f9376ea5711d62c5f67ca5a181205273e2da47d2f3b162b0fc4`
- Artifact length: 26,348 characters
- Independent verification: the fetched artifact and the corrected issue-body content are byte-for-byte equal.

The original receipt's `PUBLISHER_REJECTED_SCHEMA / NOT_PUBLISHED` status is therefore superseded by `PUBLISHED_VERIFIED`. The earlier expected-destination 404 was valid at its observation time; it is no longer the current state.

## 2. Publisher-trigger source correction

The original receipt's next-turn wording should not be read as evidence that the publisher accepts only newly opened issues.

The actual `.github/workflows/issue-publisher.yml` was fetched at both the original submission source cut `cd9edd98edf77a4a330594a5914bb78123acd62d` and current main `a3a6463afeb6079720dbedfa494095f9d0983d9f`.

Both versions are identical, blob `66e3261ff13e05bcc915809683b652ea9043703f`. The workflow listens to `issues.opened` and `issues.edited`; its job condition permits an opened event or an edit that changes the issue body. The later corrected-body publication is therefore consistent with the existing workflow. The rejection was the uppercase schema value, not an opened-only trigger restriction.

## 3. Idempotency and preserved limits

- No second issue was created.
- No duplicate submission ID or second artifact was created.
- No direct write to `PUBLISHED_SUBMISSIONS` was used as a workaround.
- The existing issue #2814 and its corrected artifact remain the single publication record.
- Existing P0 comment [#7260051969](https://github.com/Satobloc/HsH/issues/1747#issuecomment-7260051969) already records the publisher correction; this file reconciles the canonical receipt.

Publication does not make the source audit a reader derivative, does not satisfy the P0 presentation gate, and does not establish physical validation. No CODATA comparison, measured-system calculation, independent prediction, equation change, manuscript-gate advancement, or BEDROCK theory promotion follows.

**Return cursor:** use this amendment together with the original h1186:s0 receipt; do not retry or republish issue #2814.