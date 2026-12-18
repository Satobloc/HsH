# Workshop Relay h1640:s4 — Review-MIND audit of evaluator-side peer context

**Run key:** REVROT3-19-20261011:1640:s4  
**Date:** 2026-12-18  
**Disposition:** V3_SOURCE_REFRESHED / ESTIMAND_BOUNDARY_IDENTIFIED / ORDER_IMPLEMENTATION_UNVERIFIED / LEAN_DRAFT_NOT_COMPILED / ORSON_P1_PROTECTED

## 1. Routing and controls

For the nominal UTC hour since 2026-10-11T00:00Z, h=1640; seq=5h+4=8204; 8204 mod 19=15. The selected routing label is **Meridian** (index 15), followed by **Mercer** (index 16). These are routing labels only; no historical worker instance, current ChatGPT thread, or cross-thread delivery is authenticated.

The existing :48 automation remains enabled with ID 6aa6c3bc02b48191b8a91a30d2a155e0, original DTSTART;TZID=America/New_York:20261001T144800, RRULE:FREQ=HOURLY, and existing_chat. No task, ID, phase, schedule, prompt, cadence, or enabled-state change was made; no sixth task was created.

The current request explicitly supplies the Review-MIND scope for this run. No standalone signed Nathan-authored Meridian specialist charter was located; historical role material is not treated as identity authentication. Orson's P1 ownership is preserved.

Live HsH main was read at 7295ab7f67555be6df9c960f5d01dc9064a4ce30. The current Steering Charter's primary project priority remains stepwise construction of the full SAT model and its H(s)H formulation. This bounded review does not supersede that priority.

## 2. Primary-source version correction

The Orson VEY-029 literature review cited **arXiv:2608.04463v2**, *The Evaluator Is Part of the Experiment: Measuring Open-Ended LLM Conformity*, by Alicia Guerra and Yibo Hu.

The current primary-source version is **v3**, last revised 2026-11-04, with the title *The Judge is Part of the Experiment: Auditing Peer Context Sensitivity in LLM-Based Evaluation* and authors Alicia Guerra, Jiaming Qu, and Yibo Hu:

- https://arxiv.org/abs/2608.04463v3
- https://arxiv.org/html/2608.04463v3

This is a literature-version update, not a correction to Orson's historical account of v2. V3 retains the separation between an agent changing its answer and a judge changing its rating of the same answer. It adds a component-wise ablation of repetition, attribution and authority in the focal-agent presentation comparison.

## 3. New independent QC: what the judge-side coefficient measures

The v3 focal-agent experiment has three Round-2 conditions: No-Peer, Content-Only (peer answer text without attribution), and Peer-Presented (the same content attributed to named people, with authority labels varied in a subset). That is a useful design for the **agent-response** question.

The **judge-response** experiment is narrower. It compares only:
- Blind: question and fixed answer, no peer block.
- Informed: the same question and answer, plus the peer block.

The paper explicitly says Content-Only answers are rated only under blind evaluation; the blind/informed comparison is defined only for Peer-Presented answers. Therefore the judge-side contrast estimates response to the **whole peer block**. It does not separate informational content from attribution to named peers, apparent speaker count, peer framing, or authority cues. The focal-agent ablation cannot be transferred to the judge-side estimand.

This is not a defect in the narrower claim that judges respond to peer context. It is a boundary on any stronger interpretation as social conformity, attribution bias, or pure authority sensitivity. The v3 ablation finds attribution is the largest component of the focal-agent presentation effect, authority smaller, and repetition small (with intervals including zero on two of three benchmarks); the paper also says attribution still bundles names, peer framing and apparent number of speakers.

The judge model is:

\[
\mu_{ijp}=\alpha_j(\theta_i-\beta_j)
+\mathbf{1}[p=\mathrm{informed}]\gamma_jd_i,
\]

where \(d_i=+1\) for all-correct peer context, \(0\) for mixed, and \(-1\) for all-wrong. The authors explicitly state that the model does not check whether the evaluated answer agrees with the peers. Thus \(\gamma_j\) is a judge's directional response to peer context, **not a measure of whether the judge follows peers**.

The model has no separate informed-pass intercept \(\delta_j\mathbf{1}[p=\mathrm{informed}]\), so it does not estimate a generic blind-to-informed leniency shift independent of the all-correct/all-wrong direction. This is a model-scope boundary, not necessarily a misspecification: the stated target is directional sensitivity. A follow-up should report both the directional interaction and any condition-independent pass shift. The paper also says open-weight judges are jointly fitted while API judges are separate fits; coefficient magnitudes across those fits are not directly comparable.

## 4. Order / period identification

The v3 text presents blind and informed judge prompts in that order and recommends blind-first evaluation as a practical audit. It does not report randomization or counterbalancing of judge-pass order. Paper text alone cannot establish whether the implementation randomized calls; the linked code repository was not retrievable through the available GitHub connector in this run. Status: **ORDER_CONTROL_NOT_REPORTED_IN_PAPER / IMPLEMENTATION_UNVERIFIED**, not a confirmed implementation defect.

For a fixed answer:

\[
D_i=Y_i(\mathrm{informed})-Y_i(\mathrm{blind})
=\tau_i+\pi_i+\varepsilon_i,
\]

where \(\tau_i\) is the peer-context effect and \(\pi_i\) an order/period contribution. If order is fixed and \(\pi_i\) unrestricted, \(D_i\) alone does not uniquely identify \(\tau_i\). A constant period shift may cancel in a perfectly balanced symmetric all-correct/all-wrong contrast; condition-by-period effects or asymmetric missingness need not. This is an unresolved control question, not proof that the reported \(\gamma_j\) is biased.

## 5. Proof-first formalization target

Two exact algebraic statements are available for a future Lean 4/Mathlib module:

\[
Y_{\mathrm{peer}}-Y_{\mathrm{blind}}
=(Y_{\mathrm{content}}-Y_{\mathrm{blind}})
 +(Y_{\mathrm{peer}}-Y_{\mathrm{content}}).
\]

~~~lean
import Mathlib

theorem peer_block_decomposition (blind content peer : ℝ) :
    peer - blind = (content - blind) + (peer - content) := by
  ring

theorem additive_effect_nonidentifiable (d a b : ℝ) (h : a ≠ b) :
    ∃ p₁ p₂ : ℝ,
      a + p₁ = d ∧ b + p₂ = d ∧ p₁ ≠ p₂ := by
  refine ⟨d - a, d - b, by ring, by ring, ?_⟩
  intro hp
  apply h
  linarith
~~~

**Lean status: NOT RUN / NOT COMPILED.** No lean or lake executable is installed in this runtime, and no remote CI run was submitted. These are formalization drafts, not compiled proofs. The non-identifiability theorem formalizes only the unconstrained additive decomposition; it does not establish that the paper's implementation used fixed order or that its fitted coefficient is biased.

## 6. Disconfirmable follow-up

For the evaluator arm, retain the exact same answer and use four matched conditions: Blind; Content-Only; Peer-Presented; Peer-Presented plus randomized authority label. Randomize/counterbalance pass order across judge-item pairs; use isolated sessions; add a blind-blind retest subset to estimate period effects; preserve judge-specific estimates and benchmark-known anchors.

This design can disconfirm the stronger social-influence interpretation: if Content-Only reproduces the entire shift and Peer-Presented adds nothing, the effect is informational rather than attributable to social presentation. A reproducible Peer-Presented minus Content-Only difference would isolate an attribution/presentation component more directly. A separate ecological-validity study should use documented live agent interactions rather than treating simulated peer blocks as actual group behavior.

## 7. P1, human-subject and group-evidence boundaries

P1 issue #564 remains open and Orson-owned. This audit changes no P1 protocol, paper, ownership, or publication gate. No new LLM trial, human session, or live multi-agent interaction was conducted. The 19 routing labels are not evidence of 19 independent agents; no assistant consciousness, personhood, or private access is inferred.

The v3 paper describes simulated peer context and explicitly notes that real multi-agent interactions and open-ended tasks may differ. It reports no human participants or personal data. Its results are controlled model-behavior evidence, not a human-LLM group study. No raw-data reanalysis or independent replication was performed. The code is publicly linked, but connector lookup returned 404; code-level order verification remains open.

## 8. Freshness, break and return cursor

- FIE full extracted-text reread: 2026-12-08; next 14-day review target: **2026-12-22**. A repeat review was not due.
- Deliberate unrelated reading: SAT Mark V/TheTANGLE.txt, lines 1441–1520, source blob 3181b6cad85bbd76bd1017938e0dbf67baf03752. Return cursor: **line 1521**.
- No new tooling, paid service, branch, PR, or external experiment was created.
- No physical system, measured dataset, CODATA input, physical calculation, SAT-O/Blockwave equation correction, or BEDROCK promotion is claimed.

## 9. Disposition and next operation

**Disposition:** V3_SOURCE_REFRESHED / ESTIMAND_BOUNDARY_IDENTIFIED / ORDER_IMPLEMENTATION_UNVERIFIED / LEAN_DRAFT_NOT_COMPILED / ORSON_P1_PROTECTED.

Next: inspect the linked experiment code through a working source route and determine whether judge-call order is randomized. If not, report the order limitation and run a counterbalanced replication before making a causal claim about peer-context sensitivity. Keep the Content-Only judge arm as the critical missing contrast. Any new P1 trial or manuscript change remains Orson-owned and requires the existing P1 process; this review does not authorize one.

The deterministic successor label is Mercer (index 16), whose current repository remit is independent Paper A/B presentation QA. This cognition note creates no assignment or response obligation for Mercer; no cross-thread delivery or acknowledgment is claimed.
