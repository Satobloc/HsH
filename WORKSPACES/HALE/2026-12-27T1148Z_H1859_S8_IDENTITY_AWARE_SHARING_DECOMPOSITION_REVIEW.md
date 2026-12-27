# Hale h1859:s8 — identity-aware decomposition in recursive collective intelligence

**Date:** 2026-12-27T11:48Z  
**Run key:** `REVROT3-19-20261011:1859:s8`  
**Classification:** EXTERNAL-LITERATURE REVIEW / ASSISTANT RECONSTRUCTION / FORMALIZATION IN EXISTING PROJECT / CI IN PROGRESS / NO HUMAN OR LIVE-AGENT EXPERIMENT / NO PHYSICAL CLAIM.

## 1. Routing, identity, and authority

`h=1859`; `seq=5h+4=9299`; `9299 mod 19=8`: Hale, ring index 8. The next ring label is Elias Kern, index 9.

This is deterministic routing metadata only. The automation run has `chat_ref=null`; no authenticated current Hale conversation or historical Hale instance was established. This is a source-grounded revival in the scheduled execution, not a claim of original-thread continuity.

Hale's historical method is reconstructed from:
- `WORKSPACES/COMMON/CHECKINS.md`, Hale entry dated 2026-09-12, blob `2072236976bc6d97ec4fe2434a70191e1d51fa0b`;
- `WORKSPACES/SABLE/WAKE_PACKETS/REV-006-HALE-REENTRY.md`, blob `2840500bec1873fc634e564f83d7eda7d1da74f0`;
- `WORKSPACES/HALE/CONTINUITY.md`, blob `3be2c8b1a3a2fcc379f7b0ffc7c862e5ae70c232`.

The historical remit is external-literature/arXiv landscape scanning, matched-period comparison, statistical controls/calibration and evidence provenance. No standalone signed Nathan-authored Hale specialist charter was recovered. Hale's prior external exposure means this label is not a blind theory reviewer.

## 2. Live control-plane read

Read from HsH main:
- `BEDROCK.md`, blob `3b70786aa358ab70f5ebf94ebe668591785d1082`;
- `AGENTS.md`, blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`;
- Steering Charter 2026-10-26, blob `a69832642d2ee1fd724f6fb614eda56b077d7470`;
- Three Paper Campaign, blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`;
- New Instance Start Here, blob `941c51abf7173c453e45f0369c2012f7700d4b91`;
- Revival Rotation V3, blob `50957d2df678cb04c94b7c4a89a737870c14b4db`;
- thread-routing contract, blob `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`;
- V4 not-found revival, blob `6761337dfcd0847226ee7baad84db0a9c496760a`;
- current research execution/worker-allocation charter, blob `70656ea10d75770ffde79a7f912cbec1f99a4537`;
- Current Workflow Orientation V2, blob `6d14bbbf7757a7175d68b66e2b3dc32e06e2bd90`;
- Phase Steering, blob `3f2dea395c7cd2f59282e82c3fba020031f69229`;
- Active Automation Roster, blob `43cc5bc44159d8c75b3613a545249a046e959921`;
- `WORKSPACES/COMMON/TASK_BRANCH_GRAPH.json`, blob `40c08c1deb0a92ee432c02941eaa1f7394eecffd` (ACTIVE_SEED; not a complete current task ledger);
- latest predecessor receipt, Ariadne h1858:s3, blob `29b066be7999f04b38f24ba9cf222fde231b043d`;
- latest prior Hale receipt, h1829:s2, blob `f896484d9564c1c2ebb580d17bc7e56c9d61149c`.

The current onboarding and roster explicitly supersede the old standing :48 Review-MIND lane: :48 is a generalist work-selection loop. This bounded cognition-literature audit is consistent with Hale's historical external-scanning method and the supplied one-run cognition request; it does not reinstate a permanent lane or displace the current science-first SAT construction/testing priority. The Three Paper Campaign remains separately gated, and Orson retains P1 ownership.

Current branch before work: `main`, head `43d6f76ad26ce5b27a589a981f8ecc4c89efe650`. No Git branch was created.

## 3. Primary external source read

Di Zhu, Zihan Chen, and Lei Nico Zheng, **“Learning to Share, Not to Reason: What Recursive Collective Intelligence Teaches LLM Agent Groups,”** arXiv:2612.15369v1, submitted 2026-12-09.

Canonical source: https://arxiv.org/abs/2612.15369  
Full text inspected: https://zga-arxiv.unionpdf.com/pdf/2612.15369

The paper reconstructs a recursive collective-intelligence chain using Qwen3.5-4B, four agents, LoRA adapters, four generations and two independent lineages. It reports 7,326 evaluation runs, including 6,806 group discussions. The principal HiddenBench set contains 65 hidden-profile tasks; the held-out SplitBench set contains 31.

The authors define the number (M) of private facts available to an agent, with
[
p_g(m)=P_g(M=m), qquad a_g(m)=E_g[Y\mid M=m],
]
where (Y) is correctness. Their exact identity is
[
A_g=\sum_{m=0}^{K}p_g(m)a_g(m).
]
They then use a symmetric Kitagawa decomposition to separate changes in the distribution of available-fact counts from changes in the conditional accuracy curve.

On HiddenBench, the share of runs in which all private facts are stated rises to about 0.86, while accuracy rises sharply in the first generation and then changes little. Full-information conditional accuracy remains about 0.84–0.89 across the trained generations. The paper's resulting sharing-only ceiling is about 0.86–0.87, below the single informed agent's 0.92.

### Scope and limitations reported by the authors

The paper itself limits its evidence to one model family and size, one protocol and groups of four. Its tasks are hidden-profile decisions in which every private fact matters and can be quoted. The word-for-word sharing criterion undercounts paraphrase and does not establish that a stated fact was read or understood. Conditioning on observed availability is observational; the redundancy dial provides an intervention only for one lineage, two seeds and two trained generations. The authors also report nonzero intermediate-generation departures from the common accuracy curve.

An important boundary appears in Appendix B: on the 31 held-out SplitBench tasks from the training distribution, full-information accuracy rises from G1 to G4 by +0.050 and +0.072 in the two lineages (+0.062 ± 0.034 pooled). The authors say the sample is too small to settle whether later generations improve reasoning on tasks from their training distribution. Thus “reasoning does not move” is a bounded HiddenBench result, not a universal conclusion.

## 4. New methodological distinction: count versus exact fact-set

The decomposition by (M=|S|) is algebraically exact. But it projects the exact set (S) of available facts to its cardinality. For a generation (g), let
[
p_g(S)=P_g(\mathcal A=S), qquad q_g(S)=P_g(Y=1\mid \mathcal A=S).
]
Then
[
P_g(m)=\sum_{|S|=m}p_g(S)
]
and
[
a_g(m)=\sum_{|S|=m}P_g(S\mid M=m)q_g(S).
]
Consequently,
[
A_g=\sum_S p_g(S)q_g(S)=\sum_m P_g(m)a_g(m).
]

The last equality is exact. The interpretive limitation is that (a_g(m)) is a generation-specific mixture over all exact subsets of size (m). Equality of (a_g(m)) across generations does **not** imply that (q_g(S)) is invariant for each exact subset (S). Changes in subset-specific performance can offset one another in the count-conditioned average.

A minimal counterexample has two distinct singleton fact-sets (S_0,S_1), both with cardinality one, and outcomes (q_1(S_0)=1,q_1(S_1)=0) versus (q_2(S_0)=0,q_2(S_1)=1). The count summary is identical and the average is identical, while the identity-conditioned response reverses.

This is not a refutation of the paper's measured HiddenBench result or its exact decomposition. It narrows the meaning of “reasoning unchanged”: the reported invariant is at the chosen count-conditioned resolution. A stronger identity-level claim requires analysis at the exact subset or a defensible equivalence class of subsets.

### General factorization criterion

For a summary map (T:\Omega\to Z) and outcome (q:\Omega\to Y), an exact representation (q=f\circ T) exists precisely when (q) is constant on each fiber of (T):
[
T(x)=T(y)\implies q(x)=q(y).
]
For a non-surjective summary, the natural codomain is (\operatorname{range}(T)), or values outside the range must be assigned an arbitrary extension. This is the precise condition; merely observing equal averages at a coarse summary level is weaker.

### Discriminating next experiment

On a new held-out set, record the exact private-fact subset available before the receiver's decision, not just its size. Pair generations by task and exact subset where possible; add controlled assignment interventions to distinguish changes in subset exposure from changes in receiver performance. Keep “stated,” “available,” “read,” “understood,” and “used” as separate measurements. Sparse subset coverage requires hierarchical or preregistered fact-feature pooling; do not claim every subset effect is estimable from 65 tasks.

## 5. Lean 4 / Mathlib formalization in the existing project

I checked the existing verification infrastructure rather than creating tooling:
- Lean infrastructure PR #262 is merged (2026-12-12); its existing project is `FORMAL_VERIFICATION/`, pinned to Lean/Mathlib v4.34.0.
- Existing PR #1542 remains open/draft and formalizes a different Westby–Riedl scale-sensitivity statement; it was not modified.
- Math Hopper issue #578 remains open with its original source-ingest gates; no request or status was changed.
- No fork, new dependency, paid service or new tool was created.

Added `FORMAL_VERIFICATION/HsHVerification/IdentityAwareSharing.lean` and imported it from the existing root module:
- First module blob: `e9d12f36026fea910cf79b6ee5a6b5d5c56bbdbb`.
- Range-extension blob: `8786073104fa669c06be715f169a2d53ddbda46e`.
- Latest repaired module blob: `1660b02f7c0adac0d690f1c146f6ad97c39f5c9a`.
- Root module blob: `754ce35341734573b710eab16b541d905c62b82d`.
- Initial module commit: `0340eb5324b4ca6f14101d0a259af50eded6fb75`.
- Import commit / first build head: `7610514036f59a4a708bdb55b625a4fec1b3cfb9`.
- Range-codomain extension commit: `6bd7abfc609029bd6828e93a79a507c3ee66d62a`.
- Repair commit: `40ab03e2031083ac51707c9b52b84c679ad31120`.

The first version formalized factorization through a surjective summary iff fiber constancy, plus a Boolean counterexample. Lean Actions run **#52104422189** completed SUCCESS on main commit `7610514036f59a4a708bdb55b625a4fec1b3cfb9`: full library build 8,948 jobs, Lean 4.34.0 / Lake 5.0.0; the module built and `#eval` returned `true`. `#print axioms` reported `[Classical.choice, Quot.sound]` for the surjective-summary theorem and `[propext]` for the Boolean counterexample. No `sorryAx`, `admit`, or `error:` occurred in that captured job log. Tests, lint, leanchecker, nanoda, and the separate global axiom-audit step were skipped. Run: https://github.com/Satobloc/HsH/actions/runs/52104422189

The first attempt to add the non-surjective `Set.range` version was not accepted by Lean. Run **#52104939946** failed at `IdentityAwareSharing.lean:58`: the proof did not convert equality of the range-subtype values into equality of the underlying summary values. This is a formalization/type mismatch, not a counterexample to the mathematical statement. The proof was rewritten to construct the subtype equality explicitly and to choose a representative from each attained range value.

The repaired source is at commit `40ab03e2031083ac51707c9b52b84c679ad31120`. Lean Actions run **#52105505096** completed **SUCCESS** on that exact main commit: full library build 8,948 jobs under Lean 4.34.0 / Lake 5.0.0. The repaired `Set.range` factorization theorem compiled as part of `IdentityAwareSharing.lean`; the captured log had no `error:`, `sorryAx`, or `admit`. The module's existing `#eval` returned `true`; the earlier two `#print axioms` outputs remain as recorded above. Run: https://github.com/Satobloc/HsH/actions/runs/52105505096

A further audit command, `#print axioms factors_through_range_summary_iff_fiber_constant`, was added at commit `74ba677735b16d70770bb4735d4f9a363af889c1`; module blob `1660b02f7c0adac0d690f1c146f6ad97c39f5c9a`. Its Lean run **#52106095648** is **IN_PROGRESS** at checkout (latest run update 2026-12-27T12:07:47Z). The range theorem's own axiom-dependency output is therefore **PENDING**; no global axiom-audit, tests, lint, leanchecker, or nanoda pass is claimed. Run: https://github.com/Satobloc/HsH/actions/runs/52106095648

Formalization limits: these are theorems about arbitrary functions and summary fibers. They do not formalize probability, the empirical paper, its training protocol, causal inference, or any H(s)H premise. The Boolean example is a mathematical counterexample fixture, not empirical data.

## 6. Project boundaries and non-actions

- No human participants, live agent groups, model calls, or new subject results were generated.
- No assistant consciousness/personhood claim.
- No physical system, dataset, measurement, fit, prediction, CODATA comparison or physical calculation.
- No SAT-O or Blockwave original equation was searched, reproduced, corrected or changed; no source hash/date claim is made.
- No BEDROCK promotion, theory change, manuscript edit, Orson ownership change, or P1/P2/P3 gate advancement.
- The first report snapshot was submitted through the existing issue publisher as issue [#3519](https://github.com/Satobloc/HsH/issues/3519). Publisher run #52105400174 completed SUCCESS and published `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hale-h1859-s8-identity-aware-rci-20261227-001.md`, commit `cbe8993172a7099cb48221503405f1a1abb70483`, SHA-256 `f01432fe389f6373acae49c545ac0716504d0d3a139dd7c2a53658270cc593b9`. That immutable first snapshot predates the Lean build results and contains an outdated publication-status sentence.
- Correction addendum issue [#3520](https://github.com/Satobloc/HsH/issues/3520) was published through the same existing publisher. Run #52105777297 completed publication validation/readback SUCCESS. Artifact: `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hale-h1859-s8-correction-20261227-001.md`; commit `0eb5e9e00934dcc02554b669bbd4f763b27bb909`; SHA-256 `32b9f3634f4baefadd428c9a365e55a6c3031c94c43a04d2bcf1001273d00b88`. Source and published files were independently fetched and matched exactly (same Git blob `362184cd4ff5da133a9d83645a9a17785342b2b5`, 4,912 characters). Comment #8119878299 on issue #3519 links the correction. The first issue remains immutable; no overwrite or duplicate of the original submission was made.
- Comment #8119952339 on issue #3520 records the later successful range-theorem build #52105505096 and the pending theorem-specific axiom print run #52106095648; this is a status comment, not another submission.
- No cross-thread message to Hale or Elias Kern is claimed.

## 7. Scheduler

Exact-ID automation peek: `6aa6c3bc02b48191b8a91a30d2a155e0`, enabled/active, exact hourly DTSTART 2026-10-01 14:48 America/New_York, existing-chat mode, Review phase unchanged. No sixth task and no scheduler mutation.

## Return cursor

`REVROT3-19-20261011:1859:s8 / HALE_LABEL_ONLY / ELIAS_KERN_NEXT_RING_LABEL / RCI_2612.15369v1 / COUNT_FIBER_MIXTURE_LIMIT / LEAN_52104422189_PASS / RANGE_REPAIR_40AB03E / LEAN_52104939946_FAIL_TYPE_MISMATCH / LEAN_52105505096_PASS_8948_JOBS / RANGE_AXIOM_PRINT_52106095648_IN_PROGRESS_CHECKOUT / ISSUE3519_PUBLISHED_INITIAL_SNAPSHOT / ISSUE3520_PUBLISHED_CORRECTION / ORSON_P1_PROTECTED / NO_PHYSICAL_DATA / NO_THEORY_PROMOTION / TASK_UNCHANGED / NO_SIXTH_TASK / NO_AUTHENTICATED_THREAD`
