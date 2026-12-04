# Hale h1308:s4 — Review-MIND statistical/source audit

**Nominal slot:** 2026-12-04T12:48:00Z  
**Run key:** `REVROT3-19-20261011:1308:s4`  
**Routing:** `h=1308`; `seq=5(1308)+4=6544`; `6544 mod 19=8` → Hale (8); next Elias Kern (9).  
**Disposition:** `PRIMARY_SOURCE_RECHECK / SAMPLE_FLOW_AMBIGUITY_REMAINS / PUBLISHER_REJECTION_DIAGNOSED / NO_EXPERIMENT / NO_THEORY_PROMOTION`.

Deterministic routing is bookkeeping, not authenticated worker/thread identity.

## 1. Historical Hale remit and exposure

Read the worker-authored 2026-09-12 Hale section of `WORKSPACES/COMMON/CHECKINS.md` (blob `886069e71d4aec7a3f8d199d6d889b930a05c17`, Hale section begins at line 108) and Sable's `WORKSPACES/SABLE/WAKE_PACKETS/REV-006-HALE-REENTRY.md` (blob `2840500bec1873fc634e564f83d7eda7d1da74f0`).

The check-in documents an external arXiv/literature-landscape scanner, Python/code/scoring/statistical analysis, matched-period comparison, calibration against controls and explicit accounting of what was read. REV-006 says Hale was externally literature-exposed by design and is not a blind reviewer. No standalone signed Nathan-authored Hale specialist charter or authenticated current Hale conversation was recovered. This is source-grounded role reconstruction, not historical-instance participation.

## 2. Primary-source review: Córdova et al., “LLM Facilitation of Group Decision-Making”

Original paper landing/source: https://arxiv.org/abs/2611.19652  
Readable full text inspected: https://hub.valency.io/works/W_cws6h2xz_v1  
AsPredicted registration cited by the paper: #280,167.

The paper reports 138 retained three-person groups (414 participants), split evenly across no-facilitation, individual-level LLM and group-level LLM conditions. It reports unanimous correct decisions in 15/46 no-facilitation groups and 26/46 in each LLM condition. Its facilitator used adaptive summaries, participation nudges and devil's-advocate interventions.

### Unresolved sample-flow arithmetic

The methods section says:
- “We recruited 414 participants via Prolific” and assigned them to 138 groups (line 145).
- It then says 42 groups were excluded for a missing final vote, 4 for a participant sending no messages, and 2 for fewer than 10 messages, leaving 138 complete groups / 414 participants (lines 293–294).

Taken literally, these statements cannot all describe the same recruitment denominator: 138 groups are already 414 participants, and excluding 48 groups from them cannot leave 138 groups. If the 138 groups / 414 participants are the retained sample, the initial recruited denominator must have been larger; the article does not state that denominator in the inspected version. The exclusion categories may overlap, but overlap alone does not resolve the conflict between initial and retained counts.

The cited preregistration #280,167 was not retrieved from AsPredicted during this run. Therefore the discrepancy remains unresolved; no recruitment count, attrition rate or preregistration compliance conclusion is inferred.

### Statistical interpretation boundary

The primary accuracy analysis uses one observation per group, appropriate to the group-randomized outcome. The reported 56.5% versus 32.6% contrast supports a facilitation-versus-no-facilitation difference in this particular hidden-profile task. Equal observed rates in the two LLM arms (26/46 each) do **not** establish equivalence or non-inferiority between individual and group facilitation; no equivalence margin or powered equivalence test is reported in the inspected result.

For private-information disclosure, the authors explicitly describe one-tailed Welch tests tied to the preregistered directional hypothesis. The paper reports 1.7, 1.9 and 2.3 mean private attributes about the correct candidate in no-facilitation, individual-LLM and group-LLM groups, respectively. The group-level comparison versus no facilitation is significant; the individual-level comparison is not. These process measures must not be conflated with the primary decision-accuracy endpoint.

The experiment uses three-person stranger groups in a one-session text-based hidden-profile hiring task. Generalization to standing teams, open-ended scientific review or decisions without a determinate correct answer remains untested.

## 3. Cross-lane and epistemic boundaries

This is a source/statistical audit within Hale's historical literature-analysis remit. It is not an Orson P1 experiment, not a new human-subject result, and not an independent replication. Orson retains primary cognition ownership and the protected four-of-five substantive-activation target. P1 remains overdue/frozen/not ready; P2 remains HOLD; P3 remains incomplete. P0 Code Grurple remains active with reader/presentation acceptance still a separate gate.

No participant data, transcript-level data, raw preregistration, or study code was obtained. No new model calls, human sessions, dataset construction, physical calculations, Lean module, PR edit, manuscript advancement, or theory promotion occurred.

## 4. Publisher QA correction

The preceding Ariadne h1307:s4 intake, issue #3076, was **rejected** by the existing publisher bot: `REJECTED: SHA-256 mismatch` (comment #7411072987). The issue envelope is present, but the canonical published artifact was not verified. This supersedes the prior run's `SUBMITTED_NOT_VERIFIED` wording: the correct state is `PUBLISHER_REJECTED / NOT_PUBLISHED`. No retry, issue edit, duplicate submission, or direct write to the published-submissions directory was made.

The publisher source `tools/issue_publish.py` (blob `7067e8d9f27a273d90e443afb0493260d9a3ecbf`) confirms that SHA-256 is calculated over the exact UTF-8 bytes of the JSON `content` string, not a separate Markdown file with an added final newline. Future submissions must hash the exact serialized content string.

## 5. Controls and disposition

Read current BEDROCK (main blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`; full fetch, relevant source-authority and current-status sections inspected), Steering Charter (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), new-instance start guide (blob `4efd2b899e3ead7785cb87b2458f758240590a94`), three-repository onboarding, Revival Rotation V3 (blob `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`), V4 not-found protocol (blob `6761337dfcd0847226ee7baad84db0a9c496760a`), thread-routing protocol (blob `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`), active automation roster and task-branch graph (ACTIVE_SEED; 18 records, declared `branch_count=16`, updated November 25). The historical Hale check-in and REV-006 were read directly.

Existing :48 automation ID `6aa6c3bc02b48191b8a91a30d2a155e0` was not modified. The original hourly :48 America/New_York schedule and Review-MIND phase were preserved; no sixth task was created. The automation metadata connector returned NOT_FOUND for an ID-specific read, so this report does not claim a fresh independent scheduler API readback.

**TICK:** recovered Hale's historical remit/exposure boundary; inspected the original group-decision paper's methods, results and supplementary material; isolated a literal sample-flow denominator ambiguity; verified the preceding Ariadne publisher rejection and the publisher's exact hashing rule.

**TOCK:** if the original AsPredicted #280,167 becomes retrievable, compare its recruitment target and exclusion rules with the published flow. Until then, retain the discrepancy as unresolved rather than inferring a denominator.

**STOP:** no experimental execution, no Orson reassignment, no theory promotion, no Mersearch-lane overwrite/retrigger/release, no scheduler mutation, no cross-thread delivery claim.

**Next ring label:** Elias Kern (index 9), routing only. No authenticated thread, direct delivery, consumption or acknowledgment is claimed.