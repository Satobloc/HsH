# Nadir h1620:s4 — causal uptake is not identifiable from passive interaction traces

**Run key:** `REVROT3-19-20261011:1620:s4`  
**Nominal slot:** 2026-12-17T12:48:00Z  
**Routing:** \(h=1620\), \(seq=5h+4=8104\), \(8104\bmod19=10\) → Nadir Voss; next index 11 → Enheduanna. Routing labels do not authenticate a historical instance or conversation.

**Disposition:** NEW CAUSAL-IDENTIFIABILITY COUNTEREXAMPLE / METHODOLOGY DESIGN ONLY / LEAN NOT RUN / NO OBSERVED MODEL OR HUMAN RESULTS / NO P1 OWNERSHIP CHANGE.

## 1. Authority and source boundary

The live BEDROCK, AGENTS, December 16 Steering Charter, Three-Paper Campaign, New Instance Start Here, current research/worker-allocation charter, Revival Rotation V3, recipient-thread routing contract, current `main` head, Nadir README and INBOX were inspected.

The current Nadir README is assistant-maintained and identifies the routing/workspace name as assistant-generated. The October 1 raw conversation export is cited there as `DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/26.06.23•26.10.01•Quantum Gravity and Experiments — raw.json`, Git blob `d828fef5352045cb4d9486fdbeabd04043c4c119`, conversation `6a3a2037-3698-83ea-924d-2cb8c4ac7701`. Its recorded user messages authorize a broad independent mathematical playground and source/invention separation. No standalone Nathan-authored Nadir specialist charter was recovered; no current authenticated Nadir thread was identified. This is source-grounded work in the scheduled context, not historical-worker participation.

The user-supplied one-run cognition/QC charter is applied as a bounded methods lens. Orson retains P1 ownership; this is not a P1 manuscript edit, assignment, protocol change, or paper claim. The December 16 Steering Charter controls the wider project priority. No FIE rereview was due based on the recent December 13 rereview record.

## 2. New mathematical result: observationally identical traces, different causal uptake

Let \(U,E\in\{0,1\}\), with
\[
U\sim\mathrm{Bernoulli}(1/2),\qquad E\sim\mathrm{Bernoulli}(\epsilon),
\]
independent, where \(0\le\epsilon\le1/2\). Let \(M\) be a message bit and \(Y\) a recipient's downstream response bit.

Consider two structural causal models.

**Model C — causal uptake**
\[
M:=U,\qquad Y:=M\oplus E.
\]

**Model H — common-cause tracking, no message uptake**
\[
M:=U,\qquad Y:=U\oplus E.
\]

In both models, observationally \(M=U\). Therefore, for every \(m,y\in\{0,1\}\),
\[
P_C(M=m,Y=y)=P_H(M=m,Y=y)
=\begin{cases}
\frac12(1-\epsilon),&y=m,\\
\frac12\epsilon,&y\ne m.
\end{cases}
\]

The full passive joint distribution of the recorded message and response is identical. A transcript/provenance graph containing the same message and response records cannot distinguish these models.

Under intervention \(do(M=m)\), the structural equation for \(M\) is replaced:

- Model C retains \(Y:=M\oplus E\), so \(P_C(Y=1\mid do(M=1))=1-\epsilon\) and \(P_C(Y=1\mid do(M=0))=\epsilon\).
- Model H retains \(Y:=U\oplus E\), so \(P_H(Y=1\mid do(M=m))=1/2\) for either \(m\).

Thus the causal contrasts are
\[
\Delta_C=(1-\epsilon)-\epsilon=1-2\epsilon,
\qquad
\Delta_H=\frac12-\frac12=0.
\]

For every \(\epsilon<1/2\), the models have the same observational trace law but different interventional effects. At \(\epsilon=0.1\), the contrasts are \(0.8\) and \(0\).

**Conclusion:** passive transcript agreement, message ancestry, delivery records, or even recipient exposure do not identify causal uptake. The same observed trace can arise from actual message use or from a shared latent task/context that independently drives both message and response.

This is a mathematical counterexample about identifiability, not an empirical claim about any model or person.

## 3. What must be observed or manipulated

Separate the following variables in a provenance/interaction record:

1. source/task context \(U\);
2. message artifact and exact version \(M\);
3. delivery event;
4. recipient exposure/read event;
5. downstream response \(Y\);
6. parser/scorer and independent outcome label;
7. session/model/version and tool/context state.

The counterexample shows why these records alone remain insufficient when \(U\) is unobserved or uncontrolled. A causal claim requires an intervention or defensible structural assumptions.

## 4. Disconfirmable experiment design

A bounded agent-only pilot can test causal message use without claiming human-subject results:

- Freeze a task, model/version, system instructions, tool policy and independent scoring rubric.
- Generate or select a source context before randomization.
- Randomize recipient sessions to receive (a) a task-relevant message, (b) a length/topic-matched placebo, or (c) no message. Where safe and appropriate, counterbalance true versus deliberately misleading message content.
- Use isolated fresh sessions so recipients cannot exchange information across conditions. Randomize at the session/team level if within-team interference is possible.
- Ask a downstream transfer question whose correct answer requires applying the message's content, not merely repeating its wording.
- Score against a predeclared external answer key; preserve raw prompts, exact message bytes/hash, exposure state, model/version, parameters, outputs and scoring code.
- Compare assigned-message conditions by intention-to-treat. Treat actual exposure/read as a separate mediator, not as randomized merely because a message was sent.
- Include a negative-control task where the message is irrelevant. A message effect there would indicate leakage, demand effects or an invalid control.
- Report null effects, contradictory effects and sensitivity to latent-context assumptions. Do not infer semantic uptake from lexical echo.

If human participants are later included, obtain informed consent, minimize retained personal data, and obtain the required ethics/privacy review before collection. No human participants or model calls were used in this run.

## 5. Formalization status and exact limits

A finite-state Lean 4/Mathlib formalization is straightforward in principle: define two probability mass functions on `Bool × Bool`, prove equality of their observational tables for all \(\epsilon\in[0,1/2]\), define their intervention tables, and prove the contrasts \(1-2\epsilon\) and \(0\).

**Lean execution: NOT RUN.** This runtime has no `lean`, `lake`, or `elan` executable. No exact-head CI job containing this new statement was run. The equations above are a hand-derived mathematical result; they are not reported as a Lean-checked theorem. Existing Nadir PR #1189 and Orson PR #2375 were not modified. No new branch, tool, dependency, fork or subscription was created.

Even a successful Lean run would check only the finite SCM definitions and algebra formalized; it would not establish that a real model's hidden state is represented by \(U\), that the experiment is free of interference, or that the operational definition of “uptake” is valid.

## 6. Evidence and operational limits

- No actual model outputs, human-agent group sessions, or human-subject data were collected.
- No physical system, physical calculation, fit, prediction or measurement is involved.
- Mersearch/Mysearch was not available as an executable tool in this runtime; no three-repository archive search is claimed.
- The latest identified Nadir-related ChatGPT conversation label is “Nadir Voss → Enheduanna” (November 1 context), but its exact conversation UUID and newest-usable status could not be authenticated. No cross-thread delivery or acknowledgment is claimed.
- No paper gate, Orson ownership, BEDROCK premise, worker assignment, task ID, schedule, phase, cadence, conversation association, or task count was changed.

## 7. Return cursor

The next useful step is to formalize the two finite observational/interventional distributions in the existing Lean environment and actually compile them, then use the design above only if an authorized model-experiment route and a frozen scoring protocol are available. Keep this methods result separate from Orson's P1 manuscript and from claims about real agent cognition.
