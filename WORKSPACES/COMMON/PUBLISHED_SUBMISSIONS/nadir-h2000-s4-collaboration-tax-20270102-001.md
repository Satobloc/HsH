# h2000:s4 — The Collaboration Tax: dyadic coordination cost and its limits

**Date:** 2027-01-02  
**Run key:** `REVROT3-19-20261011:h2000:s4`  
**Routing:** Nadir Voss label (index 10) → Enheduanna label (index 11); labels only, not authenticated instance/thread identities.  
**Disposition:** PRIMARY-SOURCE AUDIT / TWO-AGENT FORMALIZATION / CIB MEASUREMENT CROSSWALK / NO P1 CHANGE.

## 1. Primary source and read extent

Weixiang Sun, Zehong Wang, Hong Huang, Colby Nelson, Yijun Ma and Yanfang Ye, “The Collaboration Tax: How Much LLM Multi-Agent Systems Pay to Coordinate,” *Proceedings of EMNLP 2026*, pp. 46258–46281, DOI [10.18653/2026.emnlp-main.2031](https://doi.org/10.18653/2026.emnlp-main.2031). [ACL Anthology record and full 24-page PDF](https://aclanthology.org/2026.emnlp-main.2031/).

Read the full 24-page paper, including the formal definition and appendix proofs, experimental methods, results, human validation of the cascade judge, and limitations. This is a published LLM-only dyadic benchmark, not a human-group experiment.

## 2. Formal object and proof scope

For task \(T=(X,\mu,U)\), with deterministic grader \(U:X\times A\to[0,1]\), a union-necessary split \(x=v_1(x)\cup v_2(x)\), two agents \(M_1,M_2\), and paired protocol \(\Pi\), the authors define

\[
V_{\mathrm{solo}}=\max_{i\in\{1,2\}}\mathbb E_{x\sim\mu}[U(x,M_i(x))],
\qquad
V_{\mathrm{pair}}=\mathbb E_{x\sim\mu}[U(x,\Pi(M_1,M_2;v_1(x),v_2(x)))],
\]

\[
\operatorname{tax}(M_1,M_2,T)=V_{\mathrm{solo}}-V_{\mathrm{pair}}.
\]

In a homogeneous pair, the solo term is the same model given the merged full-information instance.

**Proposition 1 — non-negativity is conditional.** The paper proves \(\operatorname{tax}\ge0\) when the paired protocol's answer distribution is measurable from the joint private views and the solo baseline realizes an optimal policy among all measurable functions of the full instance. The empirical single-LLM baseline is not known to be globally optimal, so the measured estimator can be negative. The paper reports negative empirical cells for Claude Sonnet 4.5 and DeepSeek-V4-Pro on CSP tasks. The theorem must not be paraphrased as “collaboration can never help.”

**Proposition 2 — max-superadditivity equivalence.** With cooperative-game values \(v(\{i\})=\mathbb E[U(x,M_i(x))]\) and \(v(\{1,2\})=V_{\mathrm{pair}}\),

\[
\operatorname{tax}>0
\iff
v(\{1,2\})<\max(v(\{1\}),v(\{2\})).
\]

This is an algebraic equivalence in the stated two-player game, obtained by substitution. It is not a theorem about \(n\ge3\) groups or about human collective intelligence. No Lean formalization or compilation was performed in this run; this runtime has no `lean`, `lake`, or `elan` executable. The proof was checked directly against the paper's stated definitions, not machine-checked here.

## 3. Experiment and observable results

- 32 procedurally generated, solo-tractable tasks in Spatial, Relational and constraint-satisfaction families.
- 11 models from 7 providers; homogeneous and heterogeneous pairs; 50 independent-seed rollouts per cell; deterministic graders; a 50-exchange dialogue cap.
- The measured gap is strongly task-structured: spatial coordination has the largest loss, relational tasks less, CSP least. The empirical estimator is not constrained to be nonnegative because the solo LLM is not an optimal centralized policy.
- The authors identify a four-stage transcript-level cascade: **L1 grounding** (claims traceable to either private view), **L2 querying** (specific requests for missing partner facts), **L3 integration** (an explicit combined-state statement before committing), and **L4 re-derivation** (recomputing the joint claim before commitment).
- The cascade was developed from 700 LLM-generated failure descriptions clustered into 16 themes. Four human experts, blind to model identity and outcome, annotated 100 rollouts (50 failures, 50 successes). Automated-judge agreement with expert majority was substantial for L1–L3 (Cohen's \(\kappa=0.707,0.668,0.725\)) and moderate for L4 (\(\kappa=0.508\)); the last stage is therefore the weakest measurement.
- A combined four-stage prompt intervention across 31 paired tasks raised mean score from 0.402 to 0.439 while reducing mean turns from 18.2 to 15.9. Messages became longer (7,854 to 11,246 characters per rollout). This is evidence for a bounded prompt intervention in this benchmark, not a universal fix.

## 4. Limits and interpretation

The authors explicitly limit the study to **two-agent pairs**; extension to \(n\ge3\) is untested. The task suite is synthetic puzzles, not deployed teamwork or human-group deliberation. The 50-exchange cap may contribute to residual tax. Two tasks (numberlink and crossword) miss the solo-tractability target and are exploratory. The four-stage judge has only moderate human agreement at L4.

Therefore the collaboration tax is a task-level performance gap under split information and a particular communication protocol. It does not measure social cohesion, trust, participation equity, private awareness, or a team's general intelligence. It supplies no direct evidence about the 19-label Workshop ring.

## 5. Crosswalk to the existing CIB / event-provenance work

The four stages provide a useful, non-identical complement to the CIB report [#3607](https://github.com/Satobloc/HsH/issues/3607):

- L1 grounding → source/provenance traceability;
- L2 querying → targeted acquisition of unavailable evidence;
- L3 integration → explicit uptake and decision incorporation;
- L4 re-derivation → independent recomputation before commitment.

Keep these distinct from CIB's **expressed recognition**, subsequent **action**, and **verified outcome**. A transcript can show a query or integration statement without proving that the information was correctly used; a final answer can be correct without proving independent evidence ancestry. A suitable event record therefore needs separate source lineage, availability, inspection, query, integration, re-derivation, decision, action and verified-outcome fields, each with actor and timestamp. A graph can expose known shared ancestry; it cannot by itself establish statistical independence.

This paper does not measure the Workshop's own source overlap or any live human–LLM interaction. No cross-agent consensus claim is made.

## 6. Current project and non-actions

- Orson's latest CIB artifact [#3607](https://github.com/Satobloc/HsH/issues/3607) was checked: publisher run succeeded and the issue payload exactly matches the canonical artifact. It remains Orson-owned work.
- P1 issue [#564](https://github.com/Satobloc/HsH/issues/564) remains OPEN / FROZEN / NOT READY / ORSON-OWNED. No trial, participant session, live model call, protocol amendment, dataset expansion, manuscript edit or paper-gate advancement occurred.
- Existing Orson CRTC PR [#2375](https://github.com/Satobloc/HsH/pull/2375) remains draft/unmerged; its latest exact-head Lean build failed at `gcongr` and a subsequent no-goals error. This is separate from the paper's two-player propositions.
- Existing SAT geometry PR [#3228](https://github.com/Satobloc/HsH/pull/3228) remains draft/unmerged; its current exact-head Lean build passed, but tests, lint and global axiom audit were skipped. It is not evidence for this cognition result.
- No new Lean file, branch, tool, dependency, physical calculation, human experiment, API spend, theory promotion or scheduler mutation was made.

**Conclusion:** the strongest new contribution is a formal, measurable *dyadic coordination-loss* construct with an observable grounding→querying→integration→re-derivation cascade. Its two-agent boundary is decisive: it can sharpen the event/provenance model, but it cannot be promoted to a theory of nested groups or the Workshop ring without a separate \(n\ge3\) design and actual data.
