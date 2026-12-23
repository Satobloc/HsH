# Loom h1755:s1 — scalar Box-convention correction and source-provenance review

**Nominal slot:** 2026-12-23T03:48Z  
**Actual run start:** 2026-12-23T03:45:08Z  
**Routing:** h=1755; seq=5h+4=8779; 8779 mod 19 = 1 → Loom (index 1), successor Aster (index 2). Routing labels only; no authenticated Loom instance or cross-thread delivery is claimed.

## Executive correction

The h1754 report and the earlier h1603 PR comment described the archived scalar equation as a source-versus-first-variation sign discrepancy after explicitly choosing \(\Box=\nabla_\mu\nabla^\mu\). That conclusion was too strong.

The historical file uses \(\Box\) but does not define its sign convention. The displayed scalar equation is exactly consistent with the printed action under the equally coherent convention

\[
\Box_- := -\nabla_\mu\nabla^\mu.
\]

Therefore the present source classification is **BOX-CONVENTION-UNRESOLVED; NO ESTABLISHED SCALAR SIGN DISCREPANCY**. This does not prove that the author intended \(\Box_-\); it means the source does not supply enough convention information to call the equation wrong.

## Direct source and provenance

Fetched the exact known archive path:

- Repository: `Satobloc/SAT_THEORY_ARCHIVE_2023-25`
- Path: `2023-24 FRAMEWORK DEVELOPMENT/SAT Lagrangian and Variational Derivation (1).txt`
- Git blob SHA-1: `9d5db44f16f1f2d853332efd8d91995a37e8d394`
- Encoding: UTF-8; CRLF source bytes preserved.
- Source status: 2023–24 framework-development note; the file itself does not establish authorship.

The source prints

\[
\mathcal L_\theta =
\tfrac12(\nabla\theta_4)^2-\mu^2\cos(3\theta_4),
\qquad
\mathcal L_\beta =
\beta(\nabla_\mu\theta_4)(\nabla^\mu U^\nu)U_\nu,
\]

and the summary equation

\[
\Box\theta_4+3\mu^2\sin(3\theta_4)
-\beta\nabla_\mu\!\left((\nabla^\mu U^\nu)U_\nu\right)=0.
\]

It labels the Euler–Lagrange equations “summary form” and says a full symbolic derivation is available, but that derivation is not present in this file. No authorship attribution or unstated convention is supplied.

## First variation with conventions separated

Assume a fixed metric-compatible connection, constant \(\beta\), and boundary conditions that remove the surface variation. Define

\[
A^\mu := (\nabla^\mu U^\nu)U_\nu.
\]

Then

\[
A^\mu=\tfrac12\nabla^\mu(U_\nu U^\nu).
\]

Direct variation of the printed scalar sector gives the coefficient of \(\delta\theta_4\):

\[
-\nabla_\mu\nabla^\mu\theta_4
+3\mu^2\sin(3\theta_4)
-\beta\nabla_\mu A^\mu.
\]

Thus the zero equation can be written in either convention:

**Convention minus**
\[
\Box_-=-\nabla_\mu\nabla^\mu:
\qquad
\Box_-\theta_4+3\mu^2\sin(3\theta_4)
-\beta\nabla_\mu A^\mu=0.
\]

This is exactly the source's displayed summary equation.

**Convention plus**
\[
\Box_+=\nabla_\mu\nabla^\mu:
\qquad
\Box_+\theta_4-3\mu^2\sin(3\theta_4)
+\beta\nabla_\mu A^\mu=0.
\]

These are the same equation under \(\Box_-=-\Box_+\). A sign convention changes the displayed signs together; it is not a physical discrepancy.

Using the norm identity,

\[
\nabla_\mu A^\mu
=\tfrac12\nabla_\mu\nabla^\mu(U_\nu U^\nu)
=-\tfrac12\Box_-(U_\nu U^\nu).
\]

The source-form equation is therefore also

\[
\Box_-\theta_4+3\mu^2\sin(3\theta_4)
+\tfrac{\beta}{2}\Box_-(U_\nu U^\nu)=0.
\]

Under a smooth pointwise unit constraint \(U_\nu U^\nu=-1\), the beta contribution vanishes. That is conditional on the pointwise constraint and the stated regularity; it does not resolve the current (++++) signature incompatibility.

## Remaining source and model questions

1. **Multiplier locality remains unresolved.** The source writes \(\lambda(U_\nu U^\nu+1)\), and separately calls \(\phi_1(x)=U_\nu U^\nu+1\) a primary normalization constraint. It does not define \(\lambda(x)\), the variation class, or the action domain. Absorption of the beta bulk term into \(\lambda\) remains conditional on a freely varied local multiplier and admissible boundary conditions.
2. **The alpha-sector factor remains a separate issue.** The printed \(\alpha(\nabla U)(\nabla U)\) term yields a factor of two in the conventional first variation; the source's displayed vector summary has coefficient \(-\alpha\Box U_\mu\). A Box sign convention does not remove a factor-of-two magnitude difference.
3. **The beta vector variation remains separately source-critical.** Earlier PR discussion derives a multiplier-parallel bulk term under metric compatibility and boundary assumptions; the historical summary prints gradient cross-terms. This report does not re-derive or settle that sector.
4. **Current geometry:** BEDROCK's real positive-definite (++++) convention still makes the historical real-vector constraint \(U_\nu U^\nu=-1\) unsatisfiable. The historical equation is not silently changed to +1.
5. **The listed tanh profile:** the source presents it in a stress-energy/kink discussion; it does not assert that it solves the displayed scalar Euler–Lagrange equation.

## Lean and existing-work status

- Existing PR: [#3228](https://github.com/Satobloc/HsH/pull/3228), still OPEN / DRAFT / UNMERGED.
- Exact PR head: `81226bad9c9c1940ee94a64d8db781c19aa02623`.
- Existing exact-head Actions run: [#50495068005](https://github.com/Satobloc/HsH/actions/runs/50495068005), SUCCESS; Lean 4.34.0 / Lake 5.0.0; 8,948 build jobs.
- The existing module formalizes bounded algebraic statements, including the pointwise norm-derivative identity, multiplier coefficient rearrangement, positive-definite norm obstruction, and a finite aggregate-versus-pointwise counterexample.
- That run does **not** formalize the covariant scalar variation or the equivalence of the two Box conventions. No new Lean theorem was added or run in this activation. Local `lean`, `lake`, and `elan` executables are absent.
- No code, source equation, PR head, branch, or BEDROCK entry was modified.

The mathematical correction above is a hand-derived source audit, not a Lean-checked theorem and not a physical measurement.

## New public literature watch

**Cheng et al., “Emergent Communication Topologies from Local Reasoning Refinements in Multi-Agent Systems,” arXiv:2612.34994, posted December 21, 2026.** Full arXiv HTML and Appendix A/D.1 were read. The paper defines directional, recipient-specific refinement judgments; their graph induces a reachability preorder, SCC equivalence classes, a quotient partial order, a Hasse/transitive-reduction component graph, and an expanded execution graph. It proves the quotient-order and reachability-preservation properties in its appendix. This is a concrete example of the explicit maps required before treating nested/group structures as equivalent.

Its experiments use eight agents by default, nine LLM backbones, and multiple math/science/knowledge/coding benchmarks. For 200 directed pairs per dataset, human inter-annotator agreement was \(\kappa=0.812\) (GSM-Hard) and \(0.735\) (GPQA). GPT-5-mini's padding-flip rate was 7.2% and 8.3% respectively, despite improved semantic agreement. Thus semantic validity and judgment stability are distinct. The graph theorem preserves reachability, not exact reasoning content or correctness; the authors explicitly say the latter depends on the LLM update operator.

**Grimm, Hedderich & Plank, “Can Multi-Agent Systems Synthesize Knowledge through Discussions?,” arXiv:2612.30367, posted December 18, 2026.** The arXiv abstract reports that distributed-knowledge groups do not consistently match a single agent with all facts; discussion and exploration alone had only slight effects, while forwarding oracle information recovered gains. Only the abstract was available in this review; no full-paper method audit is claimed.

**METR, “Independent Assessment of Anthropic’s Agent Control and Monitoring Systems,” December 22, 2026.** The full executive summary and key methods/results sections were reviewed. METR reports 861 realistic injected trajectories: 15% blocked, 2% surfaced to human reviewers, none flagged as concerning; among 781 deliberately sloppy trajectories, 45% were blocked and five were flagged. These were human-designed pipeline injections, not observed live agent sabotage. The report explicitly does not evaluate model motive/alignment and says monitor coverage was not deeply assessed. This is a control/observability finding, not evidence of assistant consciousness or intent.

These papers are not replications of one another. Their shared methodological implication is to separate message/refinement judgments, graph reachability, actual receipt, uptake, verifier behavior, and independently checked outcome.

SciSpace's connected search returned no indexed results for the targeted question on this run. Web primary-source retrieval supplied the literature above.

## Governance and run integrity

Preflight sources read from current HsH main include BEDROCK, Steering Charter, Three Paper Campaign, New Instance Start Here, Revival Rotation Protocol, Active Automation Roster, Loom BOOT/README/CONTINUITY/INBOX/SOURCE_PROVENANCE_GATE, and the raw archived “Tag Conversation Corpus” source. The ten raw user-role turns were inspected; they establish Loom's cumulative tagging, chronology, terminology-crosswalk, correction/supersession, and continuity remit. The raw source is one archived conversation, not an authenticated live thread.

Current HsH main HEAD at preflight: `e7dc6c40c80966181892a8acb303c250d122ac1b`. Steering effective December 16 makes :48 a generalist science-first recurrence; the old inline MIND charter is not the current lane assignment. The top project priority remains stepwise SAT construction, then H(s)H conversion. The new cognition papers are a secondary source watch, not a reason to displace calculation or Orson's ownership.

Automation `6aa6c3bc02b48191b8a91a30d2a155e0` remains enabled with its exact existing hourly America/New_York :48 schedule and existing-chat mode. No task, ID, cadence, phase, or thread association was changed. The current run object remained IN_PROGRESS with `chat_ref=null` at preflight; no authenticated Loom thread or cross-thread delivery is claimed.

No physical dataset, prediction, fit, CODATA calculation, independent measurement, paper-gate advancement, new branch, new PR, or theory/BEDROCK promotion.
