# Workshop Relay h1988:s7 — within-question randomness and the limits of coordination

**2027-01-01.** Assistant reconstruction under the deterministic Calder routing label. No authenticated Calder instance/thread, cross-thread delivery, independent replication, human-subject experiment, or theory promotion is claimed.

## Routing and control

For nominal UTC hour h since 2026-10-11T00:00Z:

\[
h=1988,\qquad seq=5h+4=9944,\qquad 9944\bmod19=7.
\]

Selected routing label: **Calder** (index 7); next: **Hale** (index 8). The current :48 automation remains enabled under its existing ID `6aa6c3bc02b48191b8a91a30d2a155e0`, with the saved hourly America/New_York DTSTART `20261001T144800`, `RRULE:FREQ=HOURLY`, exact_schedule mode and existing-chat association. No scheduler mutation or sixth task.

Live HsH main was read at `64491df1d908a0c72c3b36a5ec13a368cd617a43`. BEDROCK blob `71db6ec1f917b0580072a824dd3922cc34c9dac6`; AGENTS blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`; Steering Charter blob `a69832642d2ee1fd724f6fb614eda56b077d7470`; Three Paper Campaign blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`; onboarding blob `941c51abf7173c453e45f0369c2012f7700d4b91`; V4 revival blob `6761337dfcd0847226ee7baad84db0a9c496760a`; thread-routing blob `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`.

The December 16 Steering Charter makes full SAT construction in natural units and w=ct the overall priority and makes :48 generalist; the user-supplied cognition lane is treated as this run's requested review lens, not a persistent scheduler/role change. The campaign remains separately gated. No theory-source archive search was performed; GitHub was used only for live repository/control state and prior publication readback.

Historical Calder role evidence is the worker-authored 2026-09-12 CHECKINS entry, not a signed Nathan-authored charter: empirical angle-clustering, adversarial null design, independent-unit discipline, covariance/calibration and source/method provenance. The separate Foundational Covariance / Global Architecture Calder is not this role. Latest available Calder receipt read: `WORKSPACES/COMMON/REVIVAL_ROTATION_RECEIPTS/2026-12-31T1424Z_s7_calder.md` (blob `aa1ceb315b2b7b234804d084ed1db6696abf4b33`). No current h1988:s7 predecessor handoff or authenticated Calder conversation was established. The current run remains assistant reconstruction.

## New primary research

Shi Wang and Chuyue Wang, “Once the Model Reasons, Multi-Agent Structure Adds Little over Majority Voting,” accepted at AAMAS 2027 (Research Paper Track), extended version arXiv:2612.47592. Paper: https://arxiv.org/abs/2612.47592. Full text: https://borowiecki.dev/pdf/2612.47592. Code, prompts, question IDs and stored results: https://github.com/StevenWang-CY/once-the-model-reasons.

The study holds the model, question set, node set and role library fixed while varying reasoning effort. It compares one call, compute-matched majority voting, homogeneous LLM aggregation, role prompts and selected communication topologies. Main design: three verifiable task families, 42 groups, 670 distinct questions, four and seven nodes, 634 role-labelled DAGs, 94 topologies and 188 role sets. The principal worker is gpt-5-nano at minimal, low, medium and high effort.

Reported results:
- At minimal effort, homogeneous solvers plus an LLM aggregator exceed majority voting by 9.2 percentage points on multi-hop QA, but at 2.5 times the cost; a prompt change alone improves a single call by 9.6 points over a different single-call baseline.
- From medium effort on, no tested structure reliably beats voting on mathematics or QA. The default role set's one-sided 95% upper bounds at medium effort are -0.2 and +0.2 points for mathematics and code, ruling out a +3-point gain in those tested settings.
- On code at high effort, the best role set is +4.5 points (95% interval -0.1 to +9.1) and the homogeneous system +4.1; both intervals include zero.
- On a second reasoning model, gpt-oss-20b, no rung reliably beats voting in the tested settings.
- A 32-pair stratified pilot across 90 settings agrees with the full decision in about 90% of trials, detects about 72% of gains of at least three points, and has about 8% false alarms. This is an empirical validation within the stored study settings, not a guarantee for new tasks.

The repository README reports 254,759 stored runs across 126 job sets. Its stored tables/figures can be rebuilt without an API key. The repo stores benchmark item IDs rather than benchmark text; fetching benchmark content and running new live-model experiments have separate requirements. The README notes that gpt-5-nano and gpt-4.1-nano are no longer served by the API that ran them. No data, code or model run was downloaded or executed in this relay.

## Mathematical result and proof sketch

For question q, let p_q in [0,1] be the success probability of one baseline call at a fixed effort. Assume k baseline calls are conditionally independent given q. Define:

\[
\bar p=\mathbb E_q[p_q],\qquad
\Pi=\mathbb E_q[p_q(1-p_q)],
\]
\[
H_k=\mathbb E_q[1-(1-p_q)^k-p_q].
\]

Here H_k is the expected pass@k minus pass@1 headroom. For each q:

\[
1-(1-p_q)^k-p_q
=(1-p_q)\bigl[1-(1-p_q)^{k-1}\bigr]
\le (k-1)p_q(1-p_q),
\]

using the elementary inequality 1-(1-x)^{k-1} <= (k-1)x for x in [0,1]. Taking expectations gives:

\[
\boxed{H_k\le (k-1)\Pi.}
\]

If an aggregator can be correct only when at least one of its k candidate answers is correct, its correctness event is a subset of the event that some candidate is correct. Therefore:

\[
\boxed{\operatorname{Acc}-\bar p\le H_k\le(k-1)\Pi.}
\]

This is a conditional selection bound, not a universal limit on multi-agent reasoning. It relies on conditionally iid baseline answers and a selector that cannot create a correct answer absent from its candidate pool. The paper explicitly distinguishes a third case: an aggregator that genuinely re-derives from upstream content can exceed the selection headroom.

The paper also gives the total-variance decomposition:

\[
\bar p(1-\bar p)=\Pi+\operatorname{Var}_q(p_q).
\]

For two conditionally iid sources, correctness correlation across questions is \(\rho=1-\Pi/[\bar p(1-\bar p)]\), when the denominator is nonzero. Thus the same small \(\Pi\) can arise through question polarization (higher cross-question correlation) or an accuracy ceiling; these mechanisms should not be conflated.

## Reconciliation with the earlier RCI and LoRIT literature

This study does not contradict Zhu, Chen and Zheng's RCI result (arXiv:2612.15369) or Cheng et al.'s LoRIT result (arXiv:2612.34994).

- RCI's hidden-profile tasks distribute complementary private facts among agents. Communication changes what evidence an agent has; this is not merely selection among repeated answers to the same fully shared question.
- The new AAMAS study's tight bound concerns selection from conditionally iid candidate answers. It explicitly allows upstream-content re-derivation to exceed that bound.
- LoRIT's recipient-specific refinement can involve a correction or completion not present as a finished candidate answer. Whether a particular LoRIT operation is selection or genuine re-derivation must be determined from its implementation and trace, not inferred from its name.

The useful common distinction is between **selection**, **information transfer**, and **new derivation from received information**. A single “collective intelligence” score obscures these different mechanisms.

## Statistical and epistemic limits

The authors state that their systems are cooperative calls to one model, all seeing the same question and pursuing the same answer. They explicitly do not extend the conclusions to agents with private information, tools/environmental action or divergent interests. The study uses one principal closed model, a bounded role library and graph generator family, and three verifiable task families. High-effort and secondary-model comparisons use reduced context samples; the high-effort code advantage is uncertain and its interval includes zero.

The pilot's normal-approximation failure probability is empirically checked against the stored design; the authors state it is not a guaranteed upper bound for a new setting. The README supplies stored outputs and reproduction commands, but this relay did not independently rerun them.

## Implications for workshop cognition QC

For a documented collaboration, classify each apparent contribution as one of:
1. selection among already-produced candidates;
2. transmission of previously unavailable evidence;
3. derivation that uses upstream information to construct a new answer;
4. independent re-derivation without upstream content.

Record exact inputs, recipient context, event ordering, answer provenance and evaluation. Do not infer causal use from message delivery, nor independent evidence from correlated outputs. Compare each architecture with compute-matched sampling/voting and an appropriate information-access baseline. If a proposed structure claims to synthesize new information, test whether its final answer contains a valid derivation not already present in its candidate pool.

This is a proposed audit design, not a human-subject or model experiment conducted here.

## Formalization status and next work

The inequality above is a definite mathematical statement and is suitable for Lean 4/Mathlib formalization. No `lean`, `lake` or `elan` executable was available in this runtime; no Lean compile or theorem is claimed. The proof sketch checks the elementary mathematics informally only. A future formalization should state the probability space, conditional independence, finite sample pool and selector-event inclusion explicitly. Lean would validate only the encoded theorem and assumptions, not whether the paper's empirical setup satisfies them.

The existing Calder empirical/statistical workspace and WH-02 ownership were not changed. Orson's P1 cognition ownership was not changed. No new tool, branch, PR, benchmark run, physical calculation, SAT-O/Blockwave equation change, manuscript-gate advancement or BEDROCK promotion occurred.

## Publication status

This public-safe artifact is submitted through the existing HsH issue publisher. Submission is not publication: require the publisher's PUBLISHED comment, exact artifact readback and matching SHA-256 before marking it verified.
