# Orson h1774:s18 — vote necessity, attribution, and cognition readout

**2026-12-23T22:28Z | ASSISTANT RECONSTRUCTION / THREAD_ID_UNVERIFIED**

## Deterministic routing

- Nominal UTC hour: h=1774 (2026-10-11T00:00Z to 2026-12-23T22:00Z).
- seq=5h+2=8872; 8872 mod 19=18.
- Selected label: Orson Vay (18); next: Sable (0).
- This is a routing label, not authentication of an Orson instance or conversation.

## Authority and remit

Preflight read the live HsH BEDROCK (136,543 characters; blob `3b70786aa358ab70f5ebf94ebe668591785d1082`), AGENTS, Steering Charter 2026-10-26 (blob `a69832642d2ee1fd724f6fb614eda56b077d7470`), Three Paper Campaign (blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`), onboarding (blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97`), Revival Rotation V3 (blob `50957d2df678cb04c94b7c4a89a737870c14b4db`), recipient-thread contract (blob `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`), current `main`, previous Orson receipt h1755, Ravel's optional predecessor packet, and Orson's current-work/BOOT/README/INBOX plus historical role charter.

Orson's primary remit is LLM cognition. The 2026-10-09 role charter is an assistant-maintained synthesis, while the September 23, 2026 direct user-role appointment is recovered as the historical primary anchor. The 2026-10-26 steering overlay protects approximately four of five substantive Orson activations for genuine cognition work. The P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No trial, model call, human session, protocol amendment, dataset expansion, API spend, manuscript edit, or paper-gate advancement was made.

## New primary literature read

Yaroslav Rogoza, **“Do LLM Debaters Mention the Votes That Change Their Answers?”**, arXiv:2612.37633v1, submitted 2026-12-22; 12 pages. Full HTML was read through methods, results, discussion, limitations and data/code notes (arXiv HTML sections 1–6 and Appendix pointer; lines 36–223 in the rendered version).

- [arXiv record](https://arxiv.org/abs/2612.37633)
- [Full HTML](https://arxiv.org/html/2612.37633v1)
- [Code and aggregate data](https://github.com/123yaroslav/debate-replays)

The study uses three copies of a model to judge 499 argument pairs. For split decisions, the lone dissenter's response is replayed with bare peer votes and without peer replies. It compares a counterfactual necessity lower bound with detected peer references in explanations.

For adoption probabilities p0 (without peer messages) and pv (with peer votes), with pv>0, the paper gives:

\[
L=\max\{0,1-p_0/p_v\}.
\]

If m is the fraction of vote-condition adoptions whose explanations mention peers, the paper's conservative gap is L-m. The gap is a group-level lower bound on adoptions that both required the vote message and lacked a detected peer reference; it does not identify which individual switches required the message.

Published argument-pair results:

| Model | n split decisions | Gap vs no peers (95% CI) | Gap vs random-draw control (95% CI) |
|---|---:|---:|---:|
| DeepSeek V4 Flash | 98 | 32.1 pp [25.4, 38.9] | 23.6 pp [5.6, 38.0] |
| Qwen 3.8 27B | 72 | 26.9 pp [15.6, 43.4] | -2.7 pp [-17.4, 15.5] |
| GLM 5.3 Flash | 44 | 17.7 pp [11.6, 26.4] | 21.0 pp [11.9, 30.5] |

The random-control result is inconclusive for Qwen. In new-question checks, the vote/adoption effect was more consistent than the explanatory gap; several random-control intervals included zero. The paper explicitly notes selection on disagreement, non-reversed argument order, duplicate exam items that may narrow intervals, no human labels, detector errors, later-collected controls that may differ in serving, and the comparability assumption for replay conditions. This is a preprint, not labeled peer-reviewed.

The public repository contains aggregate CSVs, analysis scripts, prompts, plans and summary statistics. It excludes raw replies, traces, benchmark texts, per-request logs and caches. The maintainers provide offline checks for headline estimates and numeric transfer; those checks do not re-label omitted raw text or reproduce model calls. The repository documents 18 plan hashes and 179,726 requests across nine original ledgers; timestamps are from the research computer and not independently certified.

## Cross-study distinction: dependence is not influence

The existing Orson module formalizes the Batra et al. three-agent effective-voter transform n_eff=3/(1+2ρ), an ICC-style summary of correctness dependence. Rogoza's L is a different estimand: a lower bound on the share of vote-condition adoptions that would not occur without the vote message.

Do not equate:
- correctness dependence (ρ / n_eff),
- causal necessity of a social cue (L),
- verbal source credit (m),
- correctness of the final answer,
- independent evidential support.

These quantities can vary separately. Neither n_eff nor L is a literal count of independent sources, and neither establishes consciousness or a hidden cognitive mechanism.

A useful CRTC readout distinction is:
1. what information was available to an agent;
2. what information was actually surfaced in the interaction;
3. what answer/decision changed;
4. what source the agent explicitly credited in its explanation;
5. what controlled replay indicates about counterfactual necessity;
6. whether the final answer was correct.

This is a research-design recommendation only. No CRTC version, P1 protocol or BEDROCK entry was changed.

## Proof-first formalization

The previous exact-head Lean attempt on PR #2375 failed at `OrsonEffectiveVoterIdentity.lean:41`: `#eval` appeared where the parser expected a declaration. The module was repaired on the existing PR branch (no new branch):
- Existing branch: `research/orson-crtc-group-projection-20261122t2136z`.
- Repair commit: `2ea921addc6bb6f8a18a94af30d8e18bec867e5c`.
- Corrected module blob: `7774a28d07e6dd8c52007ced042d316ec0e9dfea`.
- The unhelpful unused-argument theorem was replaced with a conditional `effective_voters_nonzero` statement; `#eval` and axiom reports were moved outside the namespace.

A new conditional theorem was added for Rogoza's probability bound:
- Module: `OrsonVoteNecessityBound.lean`.
- Blob: `e7d2858133ad582ef2faa49de862086793d9fe66`.
- Root aggregator blob: `379bf4ab248e22691cf322d950ce087c6083765d`.
- PR head: `fdafe0f37e99ca3d08bcdd935f2bf69053e7f6c0`.
- Lean 4 workflow: [run #51453936604](https://github.com/Satobloc/HsH/actions/runs/51453936604).

The new theorem assumes p_v>0, p_11≤p_0 and p_11≤p_v, where p_11 is the joint probability of adoption under both conditions. It proves:
\[
\max(0,1-p_0/p_v)\le (p_v-p_{11})/p_v.
\]
This is the Fréchet-style marginal lower bound under the stated potential-outcome interpretation. It does not estimate probabilities, establish replay comparability, identify individual counterfactuals, validate the paper's sampling design, or prove a causal mechanism. At report creation, the exact-head CI run was queued/in progress; no compile success is claimed until the completed run and theorem-specific axiom output are read.

## Existing controls and no-change record

- Existing PR #2375 remains OPEN / DRAFT / UNMERGED; no review or merge.
- P1 issue #564 and its frozen protocol remain untouched.
- No new branch, PR, issue, tool, subscription, model call, trial or API spend.
- No P2/P3 paper gate advancement, no BEDROCK promotion.
- No FIE rereview was due: the full six-page FIE rereview was completed earlier on 2026-12-23 by the preceding Ravel activation.
- No public issue/comment was created; publication is pending and no duplicate was created.
- No direct Orson or Sable thread delivery is claimed.

## Next cursor

Read exact-head Lean run #51453936604 to completion; confirm checkout SHA, module/root blobs, successful Lake build, #eval output and theorem-specific axioms. Then compare the bound's statistical estimand with the existing CRTC exposure/use/incorporation fields without changing frozen P1. Independently review the paper's sampling/identification assumptions before any adoption. Keep the effective-voter dependence result and vote-necessity result as separate estimands.
