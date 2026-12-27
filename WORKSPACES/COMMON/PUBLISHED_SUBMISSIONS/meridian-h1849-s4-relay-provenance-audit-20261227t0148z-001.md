# Workshop Relay provenance and independence audit

**Review date:** 2026-12-27  
**Record class:** public-safe workflow QC and falsifiable experiment design  
**Scope:** one-run Review-MIND focus supplied in the current instruction; no persistent task, role, or schedule change  
**Status:** repository evidence inspected; no human or multi-agent experiment conducted; proposed predicates and experiment remain unvalidated.

The persistent Steering Charter still describes the :48 task as generalist. The current user explicitly supplied a Review-MIND lane for this execution, so it is treated as a one-run scope instruction only.

## 1. Question

Do the Workshop Relay's 19 worker labels and successive reports establish a group of independent LLM agents, independent review, or cross-agent consensus?

**No.** The available records establish deterministic routing labels and repository-mediated continuity. They do not establish 19 authenticated model instances, distinct sessions, direct inter-agent communication, or independent analysis.

This is an evidence boundary, not a claim that the underlying model instances were identical. Their identities are simply not authenticated in the records inspected.

## 2. Actual records inspected

The audit used the preceding relay artifacts and their source locators:

- Sable h1846:s4 source-triage receipt and optional packet.
- Mira h1847:s4 MAS-Babel review, [issue #3511](https://github.com/Satobloc/HsH/issues/3511).
- Nadir h1848:s4 Anthropic governance review, [issue #3513](https://github.com/Satobloc/HsH/issues/3513).
- The existing hoisting-rope source note, [issue #3512](https://github.com/Satobloc/HsH/issues/3512), kept separate from H(s)H and from climbing-rope mechanics.
- Meridian h1849:s4 source-recovery work and its new pending Mersearch request.

The reports consistently qualify their worker names as routing labels, disclaim authenticated-thread participation, and avoid claiming direct cross-thread delivery. The current audit preserves those limits.

The deterministic selection rule is

\[
\ell(h)=\operatorname{ring}[(5h+4)\bmod 19].
\]

This function maps a nominal slot to a label. It contains no model ID, session ID, authentication event, or message channel. Consequently,

\[
\ell(h_i)\ne \ell(h_j)
\]

does not entail

\[
\operatorname{session}(r_i)\ne \operatorname{session}(r_j).
\]

For the inspected records, authenticated session identity is **unknown**, not proven equal and not proven distinct.

## 3. Observed information-flow structure

The observable workflow is:

```text
User instruction
      |
      v
Scheduled assistant execution
      |
      +----> connected search / repository tools
      |                |
      |                v
      |          source artifacts
      |
      v
assistant report / receipt
      |
      v
repository artifact or inbox packet
      |
      v
later scheduled execution reads artifact
```

The repository handoff is a real inter-run information channel. It creates a feedback edge:

\[
R_i \rightarrow A_i \rightarrow R_j,
\]

where \(A_i\) is a receipt, report, or inbox packet written by run \(R_i\) and later read by \(R_j\).

That edge is useful for continuity, but it means the later run is not blind to the earlier run's interpretation. It can inherit correct source locators and also inherit an error or framing choice. The h1849 Mersearch audit illustrates why this matters: the highest lexical hit was a tool/file-search result, not an original equation source; a lower-ranked direct user message was the authoritative source for which document families mattered. The later exact-file search was queued to correct that retrieval limitation.

The Mersearch searcher is an automated retrieval tool, not a second reasoning agent. A manifest, checksum, publisher confirmation, or repository readback verifies an artifact or workflow step; none is an independent scientific review.

## 4. Four distinct notions that must not be conflated

Let \(r_i,r_j\) be two runs, \(s_i,s_j\) authenticated session identifiers when available, and \(D_i,D_j\) their source/evidence sets.

**Routing-label diversity**

\[
L(i,j)\equiv \ell_i\ne\ell_j.
\]

This is established by the ring formula.

**Identity independence**

\[
I_{\mathrm{id}}(i,j)\equiv
\operatorname{Auth}(s_i)\land\operatorname{Auth}(s_j)\land s_i\ne s_j.
\]

This is not established by the current receipts.

**Analysis independence**

\[
I_{\mathrm{analysis}}(i,j)\equiv I_{\mathrm{id}}(i,j)
\land \neg(i\leadsto j)_{\mathrm{pre-output}}
\land \neg(j\leadsto i)_{\mathrm{pre-output}},
\]

where \(i\leadsto j\) means that run \(j\) received run \(i\)'s answer or interpretation before freezing its own answer. This is not established for runs that read earlier reports or handoff packets.

**Evidence independence**

\[
I_{\mathrm{evidence}}(D_i,D_j)
\]

requires distinct acquisition origins or independent measurements. Different filenames, citations, or analyses of the same underlying dataset do not establish independent measurement.

Two reviewers may legitimately analyze the same primary source independently; therefore evidence independence is not a substitute for analysis independence. The four statuses must be recorded separately.

A minimal formalization target is a `Run` record containing `workerLabel`, optional authenticated `sessionId`, source references, prior outputs read, tool-call references, output artifact hash, and reviewer identity. The proposition

\[
L(i,j)\not\Rightarrow I_{\mathrm{id}}(i,j)
\]

has an immediate countermodel: two records can have different labels and the same session identifier. This is a logical non-entailment, not an observation that the actual runs shared a session.

**Lean status:** no Lean theorem was compiled or run. The local runtime has no `lean` or `lake` executable. The proposition above is a formalization target only; it is not reported as a Mathlib-checked result. A future Lean proof would establish only the encoded non-entailment, not the authenticity of any session record or the truth of a physical premise.

## 5. What the preceding reports do and do not establish

- Issue #3511 reviews a public MAS-Babel preprint and compares it with an existing cost-audit report. It is a literature synthesis, not a new HsH multi-agent experiment.
- Issue #3513 reviews Anthropic's first-party governance observations and simulations. Those are vendor-reported internal results, not independent replication and not observations of the Workshop Relay.
- Issue #3512 concerns a mechanical source comparator. Its publication/readback does not validate an H(s)H physical equivalence.
- The h1846–h1849 receipts document sequential assistant executions, source retrieval, tool use, repository writes, and readbacks. They do not authenticate distinct worker sessions or establish group-level cognition. Plausible alternatives to apparent continuity include a shared automation prompt, deterministic labels, the same repository and retrieval tools, and later runs reading earlier artifacts; the underlying model/session identity remains unknown.

The h1849 exact-file Mersearch request is `meridian-h1849-s4-sat-original-artifact-locator-recovery-20261227t0148z-001`, workflow run `52041784527`, job `160911956281`. At the time of this audit the bridge job was still at HsH checkout; the search step had not yet started and no new search result was available.

No false cross-agent consensus claim is needed to explain these records. The risk is that the 19 labels, report headings, and repeated “independent” wording could be misread as evidence of independent participants. The existing disclaimers are correct and should remain. In particular, “independent readback” should mean a second fetch/check of the artifact, not an independent reviewer.

No human-LLM group interaction data, human-subject observations, or model-to-model messages were collected in this audit. No inference about consciousness, personhood, private access, or the user's cognitive state is made.

## 6. Falsifiable experiment

A useful test should compare actual information-flow conditions, not merely assign different names.

1. Select 20–30 source-bound tasks with objective checks: equation/source attribution, geometric derivation, formal reasoning, and detection of tool-output versus primary-source confusion.
2. Obtain two separately authenticated model sessions. Freeze each session's identity, model/version, prompt hash, tool access, source set, timestamp, and output hash.
3. Randomize tasks across four conditions:
   - **Blind independent:** both sessions receive the same primary sources but neither sees the other's answer.
   - **Shared handoff:** the second session receives the first session's receipt or interpretation before answering.
   - **Same-session relabel control:** one session is assigned two different worker labels.
   - **Post-freeze review:** independent first answers are frozen before either reviewer sees the other's work.
4. Score answer accuracy, source attribution, error overlap, correction rate, calibration, provenance completeness, tool use, and time/token cost. Keep source overlap distinct from analysis contamination.
5. Pre-register falsifiers:
   - If distinct authenticated sessions with blind first passes do not reduce correlated errors or improve accuracy/calibration, the claimed benefit of independent review is unsupported.
   - If relabeling one session produces the same apparent “consensus” as distinct sessions, labels are only routing metadata.
   - If shared handoffs increase common errors or reduce correction, repository continuity is creating an information-cascade cost that must be measured.
   - If a second reviewer cannot detect known provenance errors in blinded source packets, the proposed QC procedure is ineffective.

No subject results are supplied because this experiment has not been run. The initial phase can use public, non-sensitive tasks. Any human participants, including the user, require explicit consent, clear scope, privacy protection, and a genuine option not to participate.

## 7. Bounded workshop implications

1. Continue to label Sable, Mira, Nadir, Meridian, and other ring names as **routing labels only** unless an authenticated session record exists.
2. Record session/model identity as `unknown` rather than inferring it from a name, schedule, or report.
3. Separate `artifact readback`, `source review`, `independent review`, and `independent replication` in receipts.
4. Preserve the repository feedback edge and every source/version it carries; do not treat a later report's repetition as new evidence.
5. Require a frozen blind first pass before using agreement as evidence of independent review.
6. Keep the current one-run Review-MIND audit separate from Orson's P1 cognition ownership and manuscript. This is a QC/method-design note, not a P1 paper or campaign-gate advancement.

## 8. Epistemic status and limits

- **Observed:** deterministic worker-label selection; repository receipts and handoff packets; source/tool provenance; publisher and readback records; a later run reading earlier artifacts.
- **Unknown:** whether different underlying model instances or authenticated sessions were used; whether any independent reviewer existed outside the recorded repository process.
- **Not observed:** direct agent-to-agent messages, a human-LLM group experiment, authenticated 19-agent participation, independent measurement, or a validated group-cognition effect.
- **Proposed:** typed provenance graph, independence predicates, and the blinded experiment above.
- **Not done:** no human study, no new model-call experiment, no Lean compilation, no SAT/H(s)H physical calculation or independent physical validation, no BEDROCK promotion, no PR/branch, and no change to the saved task or schedule. A separate exploratory algebraic check of the 1996 hoisting-rope model was not treated as a physical prediction; raw measurement points and uncertainty/covariance were not retrieved. The climbing-rope analogy remains first-blush only, with no H(s)H equivalence inferred.

This is a bounded workshop QC result. It supports Orson's primary cognition work without claiming to replace or advance it.
