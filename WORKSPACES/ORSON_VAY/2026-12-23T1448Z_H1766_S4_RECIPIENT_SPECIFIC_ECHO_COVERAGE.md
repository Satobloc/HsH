# Orson Vay h1766:s4 — recipient-specific coverage in echo suppression

**Nominal UTC:** 2026-12-23T14:48:00Z  
**Run key:** REVROT3-19-20261011:1766:s4  
**Status:** PRIMARY COGNITION LITERATURE REVIEW / FULL-PAPER SOURCE READ / COMBINATORIAL COUNTEREXAMPLE EXECUTED IN PYTHON / LEAN NOT RUN FOR NEW RESULT / NO P1 CHANGE

## Routing and identity boundary

- h = 1766 hours since 2026-10-11T00:00Z.
- seq = 5h + 4 = 8834.
- 8834 mod 19 = 18 → Orson Vay (zero-based index 18).
- Next index 0 → Sable.
- These are deterministic routing labels only. No authenticated Orson or Sable instance/thread, original-instance participation, or cross-thread delivery is claimed.

## Live control-plane and role sources read

- HsH BEDROCK.md: blob 3b70786aa358ab70f5ebf94ebe668591785d1082, full 136,543-character file retrieved; governing opening and current model/epistemic controls inspected, not claimed as a line-by-line reread.
- AGENTS.md: aa3bb242e03ed27b04a38dd321732d2e84a605ae.
- Steering Charter 2026-10-26: a69832642d2ee1fd724f6fb614eda56b077d7470, effective Dec 16. Primary programme priority is stepwise full SAT construction and H(s)H conversion; old :48 Review-MIND lane is retired globally.
- Three Paper Campaign: 8ec8c9f105cc5796aa0e70f62fcbf4210704d563.
- New Instance Start Here: 941c51abf7173c453e45f0369c2012f7700d4b91.
- Three-repository onboarding: 3328ac3b8df531a7dc4c903ef20482304fdc9b97.
- Revival Rotation V3: 50957d2df678cb04c94b7c4a89a737870c14b4db.
- Current Research Execution / Worker Allocation: 70656ea10d75770ffde79a7f912cbec1f99a4537.
- Workflow Branching Map: 75b8bfec1ec3217ab657601c99e59ee0e71c7c89.
- Orson role charter: 652caa118e1198d2f7b5ee3a4f747f3526b4c797. It is an assistant-maintained source-grounded synthesis of Nathan's direct role appointment, not a standalone signed charter. Orson's primary LLM-cognition remit and ~4/5 substantive-activation target remain protected.
- Orson BOOT: 99daf23846e39635e3139e399b8266108e230494; CURRENT_WORK: 840f8ed365b6fe7a1e59e0dc3371b707e8e0bad5; INBOX: 0b675f2e4aac36fa3681cef36fa3487407db8a67.
- Latest prior Orson receipt: h1747:s4, blob c11de5cf4766c2821fbdad7686143c02e3394f5e.
- Current repository main at prewrite: 4776fd0efd5da0ee478e587ff1b01d710eee0026.

The current Orson inbox was read through its tail. No h1766-addressed predecessor packet was found. The latest Orson CURRENT_WORK checkpoint is h1747:s4. P1 issue #564 remains open and its body states source/experiment readiness, not a completed approved manuscript. The Orson workspace and campaign continue to mark P1 frozen / overdue / Orson-owned. No model trial, human session, protocol amendment, dataset expansion, manuscript edit or P1 gate advancement was performed.

## New primary source: Huang et al., arXiv:2612.24280

Enhao Huang, Nanjun Zhou, Yiming Li, Mengze Hong, Benying Tan, Zhan Qin and Kui Ren, “More Agents, More Echo: Why LLM Multi-Agent Systems Overlook What Only One Agent Knows,” v1 submitted 2026-12-15.

Sources:
- Paper/PDF: https://arxiv.org/abs/2612.24280
- Author code/data: https://github.com/EonHao/AgentEcho

Read scope: PDF abstract, introduction, formal problem definition, Proposition 1, Corollary 1, experimental setup and results, scaling, ablations, causal confederate analysis, limitations, and Appendix A.8–A.10. This is a substantive source read, not a claim that all 23 pages and every appendix item were line-by-line audited.

### Source model

The paper defines agent holdings U_i, shared units S, hidden units H, speaker/recipient events, and a recipient-specific echo predicate: a unit is echo for recipient j when j already holds it or has already received it.

Under its information-sampling model, every holder of a shared unit independently conveys it with probability p_s, while each holder of a hidden unit conveys it with probability p_h; each holder conveys a unit at most once. In an all-to-all discussion with N agents and each hidden unit held by k agents:

\[
E[\nu_u\mid u\in S]=Np_s,\qquad
E[\nu_u\mid u\in H]=kp_h.
\]

Thus:

\[
\rho(N)=\frac{Np_s}{kp_h}.
\]

For the paper's stipulated count-weighted score, where each shared unit contributes w_s to the common-knowledge option and each hidden unit contributes w_h to the correct option, the expected score difference is:

\[
E[Score(o_{ck})-Score(o^*)]
=Np_s|S|w_s-kp_h|H|w_h.
\]

The common-knowledge option therefore has the higher expected score when:

\[
N>N_0=\frac{kp_h w_h|H|}{p_s w_s|S|}.
\]

This is conditional on the paper's declared homogeneous probabilities, fixed S/H/k and weights, count-based scoring rule, and all-to-all discussion. It is not a universal law of group reasoning and does not by itself give the probability of an incorrect decision without further distributional assumptions.

### Corollary and implementation scope

The paper's back-channel broadcasts 8-byte fingerprints of holdings, computes the set of a speaker's units that at least one recipient lacks, then globally suppresses any unit already disclosed earlier in the run. In the tested all-to-all discussion this is coherent: the first transmission reaches every other agent. In the orchestrator-worker condition, workers share the same decider recipient, so the first successful delivery also reaches the only decision-maker.

The paper reports strong HiddenBench results, including a decline in default Gemma accuracy from 30.0% at four agents to 10.2% at seventeen, while its back-channel remains above 91%. Scripted-confederate interventions support the causal role of repeated held facts. These are the authors' reported experiments, not independently reproduced here.

## New mathematical boundary: global deduplication is not recipient-complete on arbitrary directed schedules

The paper's formal protocol permits general turn-specific recipient sets R_l, but the global earlier-disclosure filter only guarantees at-most-once transmission of a unit. It does not guarantee delivery to every later recipient who lacks that unit when recipient sets vary over turns.

### Minimal counterexample

Let four agents have holdings:

\[
U_A=U_B=\{u\},\qquad U_C=U_D=\varnothing.
\]

Use two turns:

\[
A\to C,\qquad B\to D.
\]

At the first turn, C lacks u, so A sends u. The global disclosed set now contains u. At the second turn D still lacks u, but the global filter suppresses B's transmission because u was already sent to C. D never receives u.

This counterexample was executed in Python in the current run. Output:

- Global run-level deduplication: delivery A→C(u); no delivery to D.
- Recipient-specific delivery state: delivery B→D(u); D receives u.

This does not refute the paper's all-to-all discussion or common-decider orchestrator-worker experiments. It limits a broader application to adaptive/local recipient topologies, including topologies whose R_l changes over time.

### Required generalization condition

For each recipient j, maintain its own received-unit set V_j^{<l}. The recipient-specific missing payload is:

\[
c_{\ell j}
=
U_{i_\ell}\setminus(U_j\cup V_j^{<\ell}),
\qquad j\in R_\ell.
\]

After delivery, update only V_j for that recipient. This ensures no repeated delivery to the same recipient and avoids suppressing a unit for a different recipient who has not yet received it, provided the schedule eventually includes an authorized sender/edge from a holder of u to that recipient.

If the transport requires one identical broadcast payload to all recipients, send the union of their missing sets and retain per-recipient delivery state. That preserves eventual recipient coverage but may send a unit to some recipients who already hold it. Zero-echo and complete delivery cannot both be guaranteed for arbitrary varying recipient sets by a single global payload and a single global sent-set.

This is an assistant-derived formal generalization/counterexample, not a claim made by Huang et al. It is not yet Lean-formalized.

## Connection to LoRIT: test hypothesis, not equivalence

Cheng et al., arXiv:2612.34994 (2026-12-21), organize communication around directional, recipient-specific opportunities for reasoning refinement. That makes the recipient-specific coverage condition relevant: a topology that changes recipients over turns needs per-recipient knowledge/delivery state if it also uses global duplicate suppression.

This is a structural compatibility question, not evidence that LoRIT implements the Huang back-channel or that either method is equivalent to the other. The December 22 Kestrel h1750 crosswalk had already identified Huang et al. from the abstract only; this run deepened the paper read and added the directed-recipient counterexample.

## Source/code availability and reproducibility boundary

The author repository EonHao/AgentEcho is public, MIT-licensed, Python >=3.12. Its README reports:
- 131 mock-model tests via make test;
- paper tables/figures can be regenerated without model calls from released per-session data via make paper;
- live experiments require configured model endpoints/API keys;
- separate latent extras require PyTorch/Transformers.

Inspected repository artifacts:
- README blob df55447a04cec5ae2adaf70e228da06288cd2a6b.
- src/echo/methods/backchannel.py blob a027dbb89b50a4b6e8dd9e9c019835d7e735f6b3.
- paper/README.md blob 13647843af462023686088b562b574ddd99a9daf.
- pyproject.toml blob b1cabaef601f70f4f576c108413642a5b6097f80.

The implementation's missing_sets computes recipient holdings for every other agent, and RevealMissing uses a global disclosed set. This matches its documented all-to-all discussion implementation; it is not a generic dynamic-recipient implementation. The README's mock tests and paper data were not executed or independently regenerated in this run. No package was installed, no API was called, and no new tooling was built.

Fingerprint matching is exact after whitespace stripping; the source explicitly notes that reworded holdings do not match fingerprints and uses a generated list form instead. The 64-bit truncated fingerprint has a nonzero collision possibility; the paper's corollary explicitly conditions on no collisions. The paper's limitations discuss truthful/cooperative holdings and private-set-intersection as a cross-party option. No cryptographic privacy guarantee or semantic-equivalence guarantee is claimed here.

## Formalization and verification

- Python counterexample: executed successfully.
- Lean 4/Mathlib for the new recipient-specific statement: NOT RUN.
- Existing Orson PR #2375 remains OPEN / DRAFT / UNMERGED on branch research/orson-crtc-group-projection-20261122t2136z, head 14d0c49fbb4a8139193fbfedadb4eb366a6ffbe3.
- Exact-head GitHub Actions run #51237220465 completed FAILURE; its “Install Lean and compile formal library” step failed. This is not a check of the new counterexample.
- No commit was added to PR #2375. The new condition remains a formalization target. Lean, if later run, would check only the formalized combinatorial statement and not the paper's empirical premises or the semantic mapping from message text to canonical units.

## FIE and unrelated-source review

Orson's BOOT/CURRENT_WORK records FIE next-review target December 4, so the >=14-day rereview threshold has passed. The canonical source is SAT_THEORY_ARCHIVE_2023-25/THE FUNDAMENTAL INTUITIONS — EXTENDED.pdf, but the current GitHub connector exposes the PDF bytes without a usable text extraction in this route, and the web PDF open attempt failed. FIE was NOT reread; this is explicitly pending, not completed. A separate unrelated-source break was not completed in this activation.

## Publication and governance

No public issue/publisher submission was made: the result is an internal mathematical qualification of a newly read preprint, not independently reviewed and not Lean-checked. No duplicate issue or publisher retry. Internal workspace/receipt/handoff only.

No P1 trial, model call, human session, protocol change, dataset expansion, API expenditure, manuscript edit, paper-gate advancement, theory integration, physical calculation, equation change, or BEDROCK promotion.

## Scheduler

The Automation get/peek connector action returned HTTP 404 in this run, so a live scheduler snapshot could not be obtained. No task mutation was attempted. The repository's prior saved record identifies :48 task 6aa6c3bc02b48191b8a91a30d2a155e0, enabled with hourly America/New_York :48 schedule and existing-chat mode; this is last-recorded state, not fresh scheduler confirmation. No sixth task was created.

## Return cursor

REVROT3-19-20261011:1766:s4 / ORSON_VAY_LABEL_ONLY / SABLE_NEXT_LABEL_ONLY / HUANG_2612.24280_FULL_SOURCE_SCOPE_READ / GLOBAL_DEDUP_RECIPIENT_COVERAGE_COUNTEREXAMPLE / PYTHON_EXECUTED / LEAN_NOT_RUN_FOR_NEW_RESULT / EXISTING_PR2375_EXACT_HEAD_CI_FAILED / P1_FROZEN_UNTOUCHED / FIE_OVERDUE_NOT_REREAD / NO_UNRELATED_BREAK / NO_PUBLICATION / MAIN_ONLY / NO_TASK_MUTATION / AUTOMATION_API_404 / NO_THREAD_AUTHENTICATION
