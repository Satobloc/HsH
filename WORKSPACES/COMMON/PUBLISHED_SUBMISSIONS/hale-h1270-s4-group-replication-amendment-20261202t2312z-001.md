# Amendment 01 — group-level replication and bootstrap scope
**Parent report:** [Hale h1270:s4, issue #3019](https://github.com/Satobloc/HsH/issues/3019)  
**Purpose:** correct and narrow the uncertainty recommendation in §4A. This amendment does not retract the source-code observation that the script resamples pairwise edges independently.

## 1. Pinned source evidence

The paper is Chen et al., *AI agents reshape consensus formation in human groups*, arXiv:2609.02122v1 (2 September 2026): https://arxiv.org/abs/2609.02122

Its Supplementary Information states that each experimental session contains 24 participants and lists eight conditions across Studies A–C. Study A lists 24, 21, 16, 12 and 6 human participants at agent proportions 0%, 12.5%, 33.3%, 50% and 75%; Studies B and C each list 16 human participants at 33.3%. In every case, the listed human count plus the corresponding agents fills one 24-person session. On the reported design, this is one group/session per condition, not replicated groups per condition. See the paper PDF, Supplementary Information, pp. 15–16, “Participants” and “Game Procedure”: https://pdfs.assets.alphaxiv.org/2609.02122v1.pdf

The paper's Methods M1 defines the group consensus statistic from all pairwise similarities among N=24 participants, after within-person centering across rounds. The resulting pairwise edges share participants; they are not independent observations. See the same PDF, pp. 6–7.

The public reproduction source is pinned to commit `74b79b65f221a01ba9c6744dc4f107741fcd8908`. In `analyze_human_agent_separately.py` (blob `72b1dfccb5b6ae2f85127f68c9c1a3ee9e5786f4`), lines 55–64, `bootstrap_consensus_from_pairs` extracts the upper triangle of the similarity matrix and samples those edge values independently with replacement.

## 2. Corrected inference boundary

The edge bootstrap does not preserve participant/node dependence. Replacing it with a participant/node bootstrap and recomputing the full similarity matrix would be more faithful to the shared-node structure for a conditional, within-realized-group sensitivity analysis. It is not, by itself, a valid substitute for independent group replication: participants interact repeatedly, so their outcomes are network-interdependent, and resampling nodes does not recreate independent group assignments or the original interaction network.

More importantly, the paper's reported design appears to have one 24-person session/group per experimental condition. Therefore there is no observed between-group replication within a condition from which to estimate group-level variance. The 24 participants are not 24 independent replications of the agent-proportion treatment; the 40 rounds are repeated observations within the same group, not 40 independent groups. A bootstrap over pair edges, participants, or rounds cannot manufacture the missing independent groups.

**Corrected recommendation:**
- Treat the reported condition comparisons as comparisons among the observed groups, with the dependence and single-group-per-condition limitation explicit.
- Do not present a participant/node bootstrap as establishing population-level uncertainty for the agent-proportion effect.
- For future condition-level inference, collect multiple independently constituted and randomized groups/sessions per condition; use the group/session as the primary replication/resampling unit. A multi-stage design may additionally model participants and repeated rounds within groups.
- With the currently reported single-group-per-condition design, no reanalysis of the released pairwise edges alone can recover between-group uncertainty or establish generalizable condition effects.

This does not show that the reported descriptive pattern is false. It narrows the inferential scope and identifies the missing replication level.

## 3. Formalization status

The dependency observation is mathematically explicit: an N-person complete pair graph has N(N−1)/2 edges and degree N−1 at each participant. For N=24 this is 276 edges and degree 23. This arithmetic is directly derived from the paper's stated group size; it is not a physical calculation or a new empirical result.

No new Lean theorem was compiled in this amendment. Existing PR #1959 proves a different finite counterexample (disjoint source roots need not imply independent error maps); it does not formalize the edge-bootstrap sampling design or this paper's group-level replication structure. No local Lean/Lake runtime was available, and no unrelated PR was modified. Accordingly, the specific bootstrap/replication claim remains a source-grounded statistical-methods conclusion, not a Lean-verified theorem.

## 4. Status

`SOURCE_METHOD_REVIEW_COMPLETE / EDGE_BOOTSTRAP_DEPENDENCE_CONFIRMED / GROUP_REPLICATION_NOT_PRESENT_IN_REPORTED_DESIGN / NODE_BOOTSTRAP_SCOPE_NARROWED / NO_REANALYSIS / NO_NEW_EXPERIMENT`

No raw pickle was decoded, no corrected interval or p-value was calculated, and no participant-level or group-level results were generated. The published report's existing statement about the questionnaire CSVs remains unchanged.