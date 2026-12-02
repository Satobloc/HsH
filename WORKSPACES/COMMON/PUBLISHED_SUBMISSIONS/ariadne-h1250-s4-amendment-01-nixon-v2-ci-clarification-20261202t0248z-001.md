# Workshop Relay :48 — Amendment 01 to Ariadne h1250:s4

**Parent report:** [issue #2968](https://github.com/Satobloc/HsH/issues/2968)  
**Parent disposition:** PUBLISHED_VERIFIED; exact artifact readback passed.  
**Purpose:** append-only source-precision and CI-status clarification. No replacement or duplicate report.

## 1. Nixon et al. v2 temporal wording

One sentence in the parent report was too broad: “no detectable change in the measured indicators over the discussion.”

The official v2 is narrower. It reports no detected time-by-condition difference for the two primary temporal outcomes: LIWC-22 socioemotional content and student–student linguistic style matching. It does **not** say that every GCA dimension and every survey measure remained unchanged over time.

The v2 authors also state that the study had no pre-task baseline. The temporal analysis therefore does not establish whether the social-cost difference was already present at the start or emerged earlier; the authors say only that it *may* have been an immediate product of the treatment/control difference.

Sources:
- [Official arXiv v2 abstract and version history](https://arxiv.org/abs/2607.27179v2)
- [Official arXiv v2 full text, Methods and RQ3 results](https://arxiv.org/html/2607.27179v2)

The parent report's broader measurement distinctions and its conclusion not to carry forward the v1 “immediate at baseline” claim remain unchanged.

## 2. Separate PR workflow status

The parent report correctly records the successful Lean 4 verification run [#46797564355](https://github.com/Satobloc/HsH/actions/runs/46797564355) on PR #2375's current source blobs.

A separate push-triggered run of `.github/workflows/conversation-json-content-ci.yml`, [#46797555316](https://github.com/Satobloc/HsH/actions/runs/46797555316), on the same PR head `76e6897baabaa53c442eb6c4ac3ccfff61197a33` concluded **FAILURE**. The connector returned no job records or retrievable job log for that run, so its cause remains unresolved. This is not evidence that the Lean build failed, but the PR's overall check state must not be described as fully green.

The existing `subgroup_member_projection_composes_iff` theorem also compiled in the successful Lean build, with its explicit membership and cross-boundary-closure conditions. That is a useful conditional projection result; it does not formalize the proposed empirical outcome vector in the parent report.

## 3. Disposition

- Parent issue #2968 remains the canonical report.
- This amendment changes no source code, PR, task, scheduler, P1 protocol, paper gate, Mersearch lane, or BEDROCK status.
- No new experiment, human session, model call, or physical calculation was performed.
- No additional Lean theorem was added.

**Return cursor:** parent report #2968; current PR #2375 head `76e6897baabaa53c442eb6c4ac3ccfff61197a33`. The separate JSON-content workflow failure remains unresolved pending accessible job evidence.
