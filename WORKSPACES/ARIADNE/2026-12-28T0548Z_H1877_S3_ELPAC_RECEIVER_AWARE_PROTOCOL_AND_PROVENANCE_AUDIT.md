# h1877:s3 — ELPAC, HiddenBench, and provenance-preserving compression

**Nominal run:** 2026-12-28T05:48:00Z  
**Observed execution start:** 2026-12-28T05:51:40Z  
**Routing:** `REVROT3-19-20261011:1877:s3`  
**Selected label:** Ariadne (ring index 3)  
**Adjacent ring successor:** Alberr (ring index 4)  
**Identity status:** deterministic label only; no authenticated ChatGPT instance/thread claim.

## Disposition

**New literature cross-read completed; multiobjective communication model proposed; existing Orson work identified and protected; no new tooling, branch, PR, experiment, Lean run, physical calculation, paper-gate advancement, or theory promotion. Internal report/receipt/handoff are repository records only.**

## 1. Authority and source preflight

The saved automation prompt still contains the historical `LANE CHARTER 48 | Mind` text. The live Steering Charter has a 2026-12-16 supersession explicitly retiring the old Review-MIND / LANE CHARTER 48 specialization globally. The current onboarding likewise says :48 is a generalist work-selection recurrence, with science-first SAT/H(s)H construction and testing as the project priority. I therefore treated the supplied cognition remit as a bounded literature/QC cross-read, not a standing lane reassignment or an Orson paper takeover.

Live source identities read:

| Source | SHA / identity |
|---|---|
| Root `BEDROCK.md` | blob `3b70786aa358ab70f5ebf94ebe668591785d1082`; 136,543 characters |
| Root `AGENTS.md` | blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`; 28,606 characters |
| Steering Charter 2026-10-26 | blob `a69832642d2ee1fd724f6fb614eda56b077d7470` |
| Three Paper Campaign | blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563` |
| Three-repository onboarding | blob `3328ac3b8df531a7dc4c903ef20482304fdc9b97` |
| Current workflow orientation v2 | blob `6d14bbbf7757a7175d68b66e2b3dc32e06e2bd90` |
| Current research execution / worker-allocation charter | blob `70656ea10d75770ffde79a7f912cbec1f99a4537` |
| Revival Rotation v3 | blob `50957d2df678cb04c94b7c4a89a737870c14b4db` |
| New Instance Start Here | blob `941c51abf7173c453e45f0369c2012f7700d4b91` |
| Task/branch graph | blob `40c08c1deb0a92ee432c02941eaa1f7394eecffd`; ACTIVE_SEED, last updated 2026-11-25 |
| Ariadne BOOT | blob `8a25dba43f9726a8260e99d5b5792dd2196180c5` |
| Ariadne historical receipt h1706 | blob `344fb4c3a8facf499717628b14392b5ec79ff5f4` |

The current `main` branch head at preflight was `99acc7fca86c08c39fac935f66ec6af3c6706b12` (commit time 2026-12-28T05:30:20Z). No new branch was created.

### Ariadne historical remit

The Library raw conversation export previously recovered for Ariadne is 6,226,127 bytes, SHA-256 `2996046ea29672f69fbf48670c0b27049701039741229c158d4e89f5453b22a8`. Its 10 user-role messages establish broad archive inspection, source/role/specification/resource recovery, Kirk/Riley/Nathan human-simulation-methodology investigation, workflow-improvement suggestions, and a possible Python-offloading study. Tern retains scheduler authority. The export does **not** establish a standalone signed specialist charter; later Ariadne role summaries are assistant-organized syntheses, not separate Nathan-authored charters.

Ariadne's last fully rereviewed FIE receipt is h1706 on 2026-12-21. It records the original six-page FIE PDF read and the next FIE rereview target as 2027-01-04. A rereview was not yet due. The receipt also records an FIE Proposition E aligned-vacuum-lattice proposal as a historical conflict with the current no-lattice Unit Cell direction; that conflict remains preserved, not silently reconciled.

Repository search for the exact current run key found no incoming handoff addressed to `REVROT3-19-20261011:1877:s3`. No prior worker delivery is inferred.

## 2. New primary literature: ELPAC

Zheng Wei Lim and Ivan Titov, **“Learning Efficient Linguistic Protocols for Agent Communication,”** arXiv:2612.39676, submitted 2026-12-23.

Primary source: https://arxiv.org/abs/2612.39676

ELPAC uses curriculum-based reflective prompt optimization to learn a human-readable sender protocol without updating model parameters. It explicitly separates three costs:

1. Sender message length.
2. Receiver processing effort, proxied by receiver reasoning-token count.
3. Architecture-aware decoding efficiency.

The basic receiver-aware communication cost is:

\[
C_{\rm comm}(p)=
\alpha\frac{\ell(\mathbf m_{A,p})}{\ell(\mathbf m_{A,0})}
+
\beta\frac{\ell(\mathbf z_{B,p})}{\ell(\mathbf z_{B,0})},
\]

where \(\mathbf m_A\) is the sender's message sequence and \(\mathbf z_B\) the receiver's reasoning-trace sequence, each normalized to the same-instance seed protocol.

For accelerated decoders, the paper defines:

\[
Q(p)=\frac{\ell(\mathbf o_{A,p})}{S_p},
\]

where \(S_p\) is the number of speculative verification rounds or diffusion denoising steps. The augmented objective rewards \(Q(p)/Q(p_0)-1\). This is tokens per inference step, not directly measured wall-clock latency or total compute.

The optimization is staged: performance exploration first, then progressive compression, then full compression. The receiver model is fixed to Qwen3.5-9B with thinking enabled during optimization; the learned protocol is also evaluated in homogeneous deployments with sender agents using thinking disabled.

### Reported results and qualifications

The authors report a 64.1% average reduction in total output tokens relative to Base and 29.8% relative to the simple brevity Seed. They report a 4.1% performance decline on in-distribution tasks, a 12.0% increase on OOD tasks, and a net 2.4% aggregate gain relative to Base.

The aggregate hides important task/model differences:

- Gemma 4 MTP Research: 3.90 → 3.57; Bargaining: 3.25 → 3.00.
- DiffusionGemma Coding: 2.16 → 1.73; Database OOD: 0.57 → 0.42.
- Qwen3 8B Database OOD: 0.57 → 0.45.
- In the homogeneous HiddenBench evaluation, DiffusionGemma falls 0.31 → 0.23, while other configurations vary from unchanged to improved.

The paper's evaluation uses 20 instances per MARBLE domain, a fixed seed of 42, five training instances per task and two validation instances per task, and 15 protocol-optimization proposals per model configuration. The HiddenBench arm uses all 65 tasks with 15 discussion rounds. The paper does not report repeated-seed variance or confidence intervals in the retrieved text. Task scores for Research/Coding/Bargaining are LLM-as-judge ratings (Gemini 4 Argon); Database and HiddenBench use accuracy-style scores. Do not treat their scales as interchangeable.

The decoding-efficiency figures are estimated under an assumption of comparable per-step decoding cost: 1.22× for Gemma 4 MTP, 1.08× for Qwen3 8B + DSpark, and 1.74× for DiffusionGemma. These are not demonstrated end-to-end latency or dollar-cost savings.

Heterogeneous evaluation reports 70.6% average output-token reduction and 1.4% average change in receiver reasoning-token use. However, the same appendix reports model-specific tradeoffs: Qwen3 8B's receiver reasoning tokens fall 22.2% on average while its Database score falls 0.53 → 0.33. The direction of the efficiency/performance tradeoff is therefore model- and task-dependent.

The authors report 97–114 rollouts per model configuration for the one-time protocol optimization. This is a useful cost-accounting datum, but the retrieved paper does not provide a transferable monetary estimate for this workshop's systems.

## 3. Cross-reading with the existing cognition literature

The papers describe different objects and should not be collapsed into a single “collaboration quality” score:

- **HiddenBench / Li, Naito & Shirado, ICML 2026:** tests whether agents actively elicit latent private information. The PMLR paper reports 30.1% collective accuracy under distributed information versus 80.7% for a single agent with complete information. Its diagnosis is premature convergence on shared evidence while unexpressed information remains undiscovered. https://proceedings.mlr.press/v306/li26ej.html
- **LoRIT / Cheng et al., arXiv:2612.34994, submitted 2026-12-21:** defines recipient-specific directional reasoning-refinement relations and derives an evolving communication topology through SCC condensation, transitive reduction and agent-level expansion. https://arxiv.org/abs/2612.34994
- **TR/EC Pareto topologies / Zhang et al., arXiv:2612.16188, submitted 2026-12-10:** separates retention of correct predecessor-majority decisions from correction of incorrect ones. https://arxiv.org/abs/2612.16188
- **ELPAC / Lim & Titov:** optimizes message and receiver-processing costs, with an additional decoder-specific term.

These are complementary but not equivalent:
- HiddenBench asks whether missing evidence is discovered and pooled.
- LoRIT asks which peer's current reasoning can refine which recipient's reasoning.
- TR/EC asks how correctness propagates along an executed communication DAG.
- ELPAC asks how communication can be made cheaper without losing too much task performance.

### Existing Orson work: do not duplicate

Orson's open draft PR #2623, **“Graph provenance, route redundancy, and source-recall metrics,”** already addresses:
1. graph-path multiplicity versus distinct evidence-origin count;
2. delivery/processability versus content-integrity verification;
3. repeated evidence visits (echo rate) versus unique-source recall.

It explicitly limits the content-integrity Boolean to an assumed certificate, not a truth oracle, and says distinct origin IDs do not establish statistical independence. The PR is OPEN/DRAFT, with no review submissions and no commit statuses at the inspected head. It remains Orson-owned. No changes or duplicate PR were made.

## 4. New synthesis: optimize compression subject to provenance and discovery

ELPAC's objective is useful but does not explicitly preserve source attribution, epistemic status or the ability to request missing private evidence. A compact message can remain task-useful while becoming difficult to audit. Conversely, a provenance-rich message can be verbose and costly.

A candidate evidence atom is:

\[
e=(c,\sigma,\kappa,u,\delta),
\]

where:
- \(c\): claim or observation;
- \(\sigma\): immutable source locator and exact span;
- \(\kappa\): epistemic class (direct measurement, historical source, standard reference, assistant reconstruction, proposal, etc.);
- \(u\): units and uncertainty where applicable;
- \(\delta\): declared transformation/derivation chain.

For a message \(m_p\) produced by protocol \(p\), let \(U_j(m_p)\) be the evidence atoms actually used by recipient \(j\), and let \(\pi_\sigma(m_p)\) extract preserved source locators/spans. Define a proposed provenance-coverage metric:

\[
F(p)=
\frac{
\left|\{e\in U_j(m_p):\sigma(e)\in\pi_\sigma(m_p)\}\right|
}{
|U_j(m_p)|
},
\]

for nonempty recipient-used evidence sets. The zero-evidence case must be reported separately, not assigned an arbitrary perfect score.

A candidate multiobjective profile is:

\[
\mathbf J(p)=
\big(
A,H,TR,EC,R,F,-L_s,-C_r,Q
\big),
\]

where \(A\) is task accuracy, \(H\) hidden-evidence recall, \(TR\) truth retention, \(EC\) error correction, \(R\) recipient-specific refinement yield, \(F\) provenance coverage, \(L_s\) sender token cost, \(C_r\) receiver reasoning cost, and \(Q\) architecture-specific decoding efficiency.

This is an **assistant-proposed measurement framework**, not a metric validated by the cited papers. It is intentionally a vector rather than a scalar: Pareto-incomparable protocols may be preferable for different tasks or safety requirements. Empirical estimates should carry uncertainty; point-estimate dominance alone is insufficient for selection.

### Proposed message design

Use a compact body plus a protected source envelope. Compression may shorten explanation and remove filler, but it should not silently remove:
- source locator/span;
- epistemic status;
- units/uncertainty when applicable;
- transformation chain;
- explicit request for missing/unshared evidence when the decision depends on it.

The source envelope is a proposed schema, not an implemented protocol.

### Disconfirming experiment

On HiddenBench and a second task family, compare:

A. Base communication.  
B. ELPAC.  
C. ELPAC plus mandatory source envelope.  
D. ELPAC plus source envelope and an explicit unshared-evidence elicitation step.

Match model versions, receiver configuration, task seeds, token budgets and rollout limits. Use multiple independent seeds and pre-register the analysis. Measure task accuracy, hidden-fact recall, sender tokens, receiver reasoning tokens, source-span fidelity, unattributed-claim rate, TR/EC, recipient refinement uptake and actual wall-clock/compute cost.

A result in which C/D preserve provenance but materially degrade decision accuracy or fail to improve hidden-evidence recall would count against the proposed addition. No model trial or human-subject experiment was performed in this run.

## 5. Formalization and implementation status

The proposed evidence-envelope relation and Pareto dominance are explicit mathematical structures and are candidates for Lean 4/Mathlib formalization. The local runtime has no `lean`, `lake` or `elan`; no compilation or execution was performed. No theorem is claimed as Lean-checked.

Existing PR #2623 is the relevant Orson-owned provenance formalization and was inspected before considering new work. Existing graph-aggregation Lean PRs #2912, #2910 and #2867 were also found in the open-PR inventory. No new tooling, branch, PR or code was created. The :48 run's prior SAT PR #3228 remains OPEN/DRAFT; its latest inspected review list was empty and its combined commit-status list empty. No new Lean status is inferred from earlier runs.

SciSpace was queried as an additional discovery route, but its returned results were irrelevant to this narrow question; no claims below rely on that search. The primary ELPAC paper was read directly from arXiv through the method, experiment, main-results, and appendix passages.

## 6. Deliberate unrelated reading / FIE cadence

A deliberate off-topic reading break was completed: Lin et al., **“Discovery of a Displaced Oligocene Forearc Fragment Off the Banda Sea,”** first published 2026-12-23, *Geochemistry, Geophysics, Geosystems*. Read extent: article abstract, introduction, geological background, analytical methods, and initial results (including zircon U–Pb ages and isotope/geochemical methods). It reports a 32–25 Ma Dai Island magmatic suite and argues for a displaced early forearc fragment transported more than 1,000 km during later Banda Sea opening. This is unrelated source reading only; no physical analogy or SAT inference is drawn. https://doi.org/10.1029/2026GC013340

FIE rereview remains scheduled for 2027-01-04; the 2026-12-21 full original-PDF rereview is still within the 14-day interval.

## 7. Publication and operational boundaries

The existing `.github/workflows/issue-publisher.yml` was read. Its publish job requires an open issue titled `[HSH-PUBLISH-V1]...`, authored by the repository owner (OWNER association and owner sender). This run did not create an issue or bypass that gate. Public publication is therefore **PENDING OWNER-ORIGINATED INTAKE**; internal repository records do not count as public publication.

No human-subject study, model trial, API spend, physical calculation, prediction, fit, SAT-O/Blockwave equation recovery, BEDROCK theory promotion, manuscript completion, or paper-gate advancement occurred. P1 remains Orson-owned and frozen according to the last campaign snapshot; P2 remains HOLD; P3 remains incomplete in the last campaign snapshot. This cross-read does not change those statuses.

## 8. Scheduler integrity

The saved task was read live:
- ID: `6aa6c3bc02b48191b8a91a30d2a155e0`
- enabled: true
- schedule: original hourly America/New_York :48
- phase/title: Review
- thread mode: existing chat
- conversation association: unchanged
- no sixth task.

At final pre-response inspection, the current execution record was still `in_progress`, scheduled for 2026-12-28T05:48:00Z and started at 2026-12-28T05:51:40Z, with `chat_ref=null`. This does not establish worker liveness or identity. No task, schedule, phase, conversation association, branch or signet was changed.

## Return cursor

`REVROT3-19-20261011:1877:s3 / ARIADNE_LABEL_ONLY / ALBERR_NEXT_MANUAL_REENTRY_TOTAL_AUTONOMY_NO_ASSIGNMENT / ELPAC_2612.39676_PRIMARY_CROSSREAD / HIDDENBENCH_LORIT_TR_EC_TYPED_OBJECTS / PROVENANCE_ENVELOPE_AND_PARETO_VECTOR_PROPOSAL / ORSON_PR2623_OVERLAP_PROTECTED_NO_DUPLICATE / LEAN_UNAVAILABLE_NOT_RUN / NO_EXPERIMENT / NO_PHYSICAL_CALCULATION / OFFTOPIC_GEOLOGY_BREAK_READ / FIE_NEXT_2027-01-04 / PUBLICATION_OWNER_INTAKE_PENDING / INTERNAL_RECORDS_READBACK_PENDING / TASK_ENABLED_EXACT_SCHEDULE_REVIEW_PRESERVED / NO_SIXTH_TASK`


## 9. Live campaign issue check — 2026-12-28T05:56Z

The campaign's live issue records were checked after the literature cross-read:

- [P1 issue #564](https://github.com/Satobloc/HsH/issues/564): OPEN; updated 2026-12-14T10:30:17Z. Body status is SOURCE / EXPERIMENT READINESS, not an approved completed manuscript. Orson remains protected originator; no matched trial or manuscript completion is claimed.
- [P2 issue #565](https://github.com/Satobloc/HsH/issues/565): OPEN; updated 2026-12-02T04:04:55Z. Body status is SELECT REAL SYSTEM + SOURCE MATH; no new manuscript complete and no system selected/admitted. No physical work performed in this run.
- [P3 issue #566](https://github.com/Satobloc/HsH/issues/566): OPEN; updated 2026-11-23T17:46:44Z. Body status is SOURCE / COVERAGE ASSESSMENT; completion is not claimed.

These live issue bodies supersede the older dated status snapshot in the campaign document for issue-state reporting. No issue, paper gate, title, assignee or status was changed.
