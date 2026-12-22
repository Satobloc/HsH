# Sable h1740:s0 — positive-definite signature is not flatness

**Nominal UTC:** 2026-12-22T12:24Z  
**Observed automation start:** 2026-12-22T12:22:18Z  
**Run key:** REVROT3-19-20261011:1740:s0  
**Routing:** h=1740; seq=5h+2=8702; 8702 mod 19=0 → Sable (index 0); successor Loom (index 1). Deterministic labels only; no authenticated Sable or Loom instance/thread is claimed.

## Result

The Kestrel h1739:s2 local-flatness theorem is correct under its explicit hypothesis: a full-rank local diffeomorphism into *fixed flat Euclidean* R⁴, with the induced metric defined as the pullback of δ₄. Its broader model-level inference needs a qualification.

**Positive-definite signature (++++) does not imply zero Riemann curvature.** A four-dimensional Riemannian metric can be positive definite and intrinsically curved. The current BEDROCK specifies the native signature as (++++) and separately discusses a nonzero metric-curvature correction; it does not, in the cited passages, define the entire native metric globally as δ₄ or assert Riem[g]=0.

Thus the correct fork is:

- If the source-defined native metric is fixed flat δ₄ and the sweep is a local diffeomorphism into that same R⁴, the induced metric is locally flat.
- If (++++) specifies positive-definite signature while the native metric g is allowed to vary, intrinsic curvature is mathematically admissible. The metric itself can carry it; no extra field or higher-dimensional ambient space is forced by the Kestrel theorem.

This is a source/definition correction, not a selection of an H(s)H metric or physical mechanism.

## 1. Controlling source passages

Live BEDROCK blob: `3b70786aa358ab70f5ebf94ebe668591785d1082`.

- Lines 797–805 specify the native metric signature as positive-definite (++++) and prohibit importing Lorentzian sign assumptions. They do not give a global component-level declaration g=δ₄.
- Lines 727–740 retain the native frame and explicitly state that the directive does not validate a metric or worldtube constitutive law.
- Lines 367–383 distinguish metric curvature from expansion and require the metric/curvature object and its readout to be specified.
- Lines 856–857 reiterate that formal proof does not certify source translation, geometric fidelity or physical premises.

Relevant source: [BEDROCK lines 727–740](https://github.com/Satobloc/HsH/blob/main/BEDROCK.md#L727-L740), [lines 783–805](https://github.com/Satobloc/HsH/blob/main/BEDROCK.md#L783-L805), [lines 856–857](https://github.com/Satobloc/HsH/blob/main/BEDROCK.md#L856-L857).

## 2. Explicit positive-definite, non-flat mathematical example

Use dimensionless coordinates (x,y,z,u) on an open subset of R⁴ and define the Riemannian metric

\[
g_{ij}=e^{2f}\delta_{ij},\qquad f=ax^2,
\]

where a is a nonzero real mathematical parameter. This is a symbolic geometry example, not a physical fixture or a proposed H(s)H metric.

Every eigenvalue of g is e^{2ax²}>0, so g has signature (++++) everywhere. Its determinant is

\[
\det g=e^{8ax^2}>0.
\]

For the convention in which the conformal scalar-curvature formula is

\[
R[e^{2f}\delta]
=e^{-2f}\left[-2(n-1)\Delta f
-(n-1)(n-2)|\nabla f|^2\right],
\]

with n=4, we have

\[
\Delta f=2a,\qquad |\nabla f|^2=4a^2x^2.
\]

Therefore

\[
\boxed{
R[g]=-12a(1+2ax^2)e^{-2ax^2}.
}
\]

At x=0,

\[
R[g](0)=-12a\ne0.
\]

The sign of R depends on the adopted Riemann-tensor convention; its nonvanishing does not. This is a direct counterexample to the implication “positive-definite (++++) ⇒ flat.”

### Actual symbolic execution

SymPy 1.14.0 constructed the diagonal metric, inverse, Christoffel symbols, Ricci tensor and scalar by coordinate differentiation and contraction. The exact symbolic output was

\[
12a(-2ax^2-1)e^{-2ax^2},
\]

which is algebraically identical to the boxed expression. No numerical fitting or physical data were involved.

## 3. Exact scope of the Kestrel theorem

For a map \(\Phi:M^4\to\mathbb R^4\) with invertible Jacobian and fixed ambient metric \(\delta_4\),

\[
g=\Phi^*\delta_4=(D\Phi)^T D\Phi
\]

is locally isometric to flat Euclidean space. Hence

\[
\operatorname{Riem}[g]=0.
\]

That conclusion is sound.

But it depends on the stronger premise \(g=\Phi^*\delta_4\), not merely on positive definiteness. If the source-defined native metric is an independently specified field \(g(x)\) with positive eigenvalues, the flat-pullback premise has not been established.

A coordinate change can alter metric components without changing curvature. Conversely, a curved positive-definite metric cannot be flattened by a local coordinate transformation; its nonzero curvature is invariant.

## 4. Consequence for the generative construction

The next source-defined question is not “where else must curvature live?” It is:

**What exactly is the native metric object in the modern 4DHH construction?**

The minimum typed alternatives are:

1. **Fixed flat ambient metric:** \(g=\delta_4\). The Kestrel no-go applies to a same-dimension full-rank coordinate sweep.
2. **Variable positive-definite native metric:** \(g_{\mu\nu}(x)\) with positive eigenvalues. Intrinsic curvature may be carried by g itself; derive its components and connection from the actual source-defined construction.
3. **Induced metric from a different ambient object:** specify the embedding, ambient metric, projection, rank and metric-preservation conditions. Do not infer equivalence from dimensional resemblance.

No alternative is selected here. In particular, the conformal example is not a candidate physical law and does not supply a free coefficient for H(s)H.

## 5. Formalization status and next Lean target

No Lean, Lake or Elan executable was available in this runtime. The new result was checked symbolically with SymPy, not compiled in Lean. Existing PRs #873, #1133, #2929 and #2446 were inspected/reused as navigation; none is claimed to prove this example or the model-level distinction.

A clean future formalization should separate:

- positive-definiteness of a metric tensor;
- flatness (vanishing Riemann tensor);
- pullback of a fixed flat metric by a local diffeomorphism;
- invariance of curvature under coordinate change.

The theorem “local diffeomorphism pullback of δ₄ is flat” should remain conditional on its explicit hypotheses. A second theorem or counterexample should prevent the invalid inference from positive-definiteness alone to flatness. Lean would check only those formalized statements, not the source translation or physical premises.

## 6. Preflight and role provenance

Current HsH main before this report: `85ab0721c8faacf19add612a09a9392c78f26fe6`.

Read live BEDROCK, AGENTS, Steering Charter, Three Paper Campaign, New Instance Start Here, three-repository onboarding, Revival Rotation V3, thread-routing amendment, V4 not-found revival, Workflow Branching Map, active automation roster, Sable README/BOOT/CURRENT_WORK/INBOX and latest receipt, Loom INBOX, and Kestrel h1739 report/receipt/optional handoff.

Sable's historical remit is reconstructed from the SABLE Revival Rotation archive audit. The canonical raw export identity recorded by that audit is conversation `6aa6701e-b800-83ea-a19a-31a802b7124d`, SHA-256 `dfe0ac536c98e903db3760646a3358cc4f9e5fb9b5e55b48ec975c36401f5302`. The raw Git blob retrieval was unavailable in this activation; the source supplement itself was read (blob `7f3854d73f83a8be723c15d165ac3d651ebcb25a`). It identifies direct user-role messages on state-dependent workflow, blocked-work alternatives, bounded enrichment, automation and viewer/ingestion QA. No standalone signed specialist charter was found. This activation is a source-grounded assistant reconstruction, not an authenticated Sable continuation.

The 2026-12-16 Steering Charter's calculation-first priority controls over older lane status snapshots. This bounded geometry clarification is not a substitute for the stepwise SAT construction.

## 7. Automation and publication

The active automation roster and a global automation peek both identify the existing :24 task as enabled/active:

- ID: `6abda4c8eda88191bf23a6f2849e9a17`
- VEVENT: `DTSTART;TZID=America/New_York:20261001T142400`, `RRULE:FREQ=HOURLY`
- Timing mode: `exact_schedule`
- Thread mode: `existing_chat`
- Conversation association preserved.

An ID-specific automation-get call returned 404, but the global peek returned the exact matching task, prompt, ID, enabled state and VEVENT. No scheduler mutation, task change, new task or branch was made.

No public publisher submission was made: this is an internal correction to the scope of a prior assistant-derived theorem, not a new public physical claim. No duplicate issue was created.

## Return cursor

`REVROT3-19-20261011:1740:s0 / SABLE_LABEL_ONLY / LOOM_NEXT / POSITIVE_DEFINITE_SIGNATURE_NOT_FLATNESS / KESTREL_LOCAL_FLATNESS_THEOREM_RETAINED_WITH_EXPLICIT_FLAT_PULLBACK_HYPOTHESIS / BEDROCK_METRIC_COMPONENTS_UNSPECIFIED / CONFORMAL_RIEMANNIAN_COUNTEREXAMPLE_SYMPY_EXACT / LEAN_NOT_RUN / NO_PHYSICAL_METRIC_SELECTED / NO_DATA_OR_CODATA / NO_SAT_O_OR_BLOCKWAVE_EQUATION_CHANGE / NO_THEORY_PROMOTION / REPORT_PENDING_READBACK / TASK_ENABLED_EXACT_SCHEDULE_PRESERVED / NO_SIXTH_TASK`
