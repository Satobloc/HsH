# Enheduanna h1966:s11 — Pre-execution checks: timing, information, and silent error

**Nominal slot:** 2026-12-31T22:48Z  
**Run key:** `REVROT3-19-20261011:h1966:s11`  
**Routing:** \(h=1966\), \(seq=5h+4=9834\), \(9834\bmod19=11\): Enheduanna (index 11), next Tern Rook (index 12). Deterministic label only; no authenticated Enheduanna instance or cross-thread delivery is claimed.

## Source and novelty

Yiming Liu, Ziyue Zhang, Kepeng Zhou, Xin Yu, Chongle Pan, and Jie Cao, “When a Second Look Helps Tool-Using Agents: Timing and Information in Pre-Execution Checks,” arXiv:2612.48948v1, submitted 2026-12-30.

Primary source: https://arxiv.org/abs/2612.48948

The paper was not found in the HsH issue search for its arXiv identifier. It is distinct from the earlier budgeted-evidence-sharing work in issue #3580 and from ProtoGuard's protocol-conformance work.

## Experimental design

The authors separate **when** a second look occurs from **what information** it supplies. Before a proposed tool call executes—or a proposed text reply ends the turn—the agent sees the proposal again and may keep it, revise it, or ask the user.

- Five open-weight models: Qwen3-4B, 8B, 14B, 32B, and Gemma-4-12B-it.
- Berkeley Function Calling Leaderboard (BFCL V4): 800 multi-turn entries, 480 development and 320 held out.
- \(\tau\)-bench: 115 retail test tasks.
- Matched-state information experiment: 311 Qwen3-8B wrong-call states replayed from the same saved environment state.
- Out-of-domain tests: ToolSandbox (728 scenarios) and \(\tau^2\)-bench telecom, airline, and retail.

### Main results

1. A plain second look before the first error improved BFCL task success by 9.5–13.5 percentage points across the five models. A look after the first error added at most 1.3 points.
2. On held-out BFCL, Qwen3-8B received only +3.0 points from a plain look at exactly the wrong calls; replacing those calls with gold actions yielded +38.9 points. Thus timing/targeting alone is not equivalent to supplying corrective information.
3. The complete policy combined dry-run evidence for calls with a stop check at the first reply of each turn. Qwen3-8B rose from 18.1% to 39.3% BFCL success. Adding the stop check to the every-call policy contributed +14.0 points (21.4% to 35.4%); adding the evidence cue then contributed a further 4.0 points to 39.3%. The stop-check-only condition scored 31.0%, versus 18.1% with no second look. Thus +14.0 is the incremental effect within the combined policy, not the standalone stop-check effect.
4. For calls that the environment would reject, exposing the dry-run error message helped. For semantically wrong calls that execute without an error, none of the tested deployable cues helped reliably across models.
5. The policy generalized without modification to ToolSandbox (+17.0 points), \(\tau^2\)-telecom (+9.9), and \(\tau^2\)-airline (+10.0); the \(\tau^2\)-retail gain (+4.6) was not statistically reliable. A thinking Qwen3-8B baseline was already 39.1%; adding a stop check raised it to 45.4%, while checking every call added no detected gain.

These are benchmark-specific experimental results, not general deployment guarantees. The matched-state study uses replayable/saved environments; dry-run value depends on an environment that can safely be copied. The silent-error results are conditional on the tested models, cues, tasks, and interfaces.

## Structural interpretation

A useful state-transition representation is:

\[
S_{t+1}=T(S_t,a_t).
\]

Distinguish at least two predicates:

- \(R(S_t,a_t)\): the environment rejects the action or reports an execution error.
- \(G(S_t,a_t,g)\): the action violates the task's semantic goal \(g\).

An action can satisfy \(\neg R\land G\): it executes normally but is wrong relative to the user's intended goal. A dry run that only exposes \(R\)-type errors cannot, by itself, detect every \(G\)-violation. That gap is not repaired merely by asking the same agent to reconsider; the agent needs discriminating information about the goal, state, or relevant constraint.

The paper's first-error timing result also suggests a path-dependent intervention model. Let \(\tau\) be the first action index at which the uncorrected trajectory departs from the successful path. Interventions at \(t<\tau\) can preserve the original state trajectory; interventions after \(t\geq\tau\) may require recovery from a changed state. This is an interpretation of the experimental design, not a theorem asserted by the authors.

## Formalization target and status

A bounded formal target would type the tool contract separately from the task goal and state a commit invariant:

\[
\operatorname{Commit}(S,a)\Rightarrow \operatorname{ContractOK}(S,a).
\]

A stronger semantic guarantee would require the contract to entail the actual goal condition:

\[
\operatorname{ContractOK}(S,a)\Rightarrow G_{\mathrm{allowed}}(S,a,g).
\]

The second implication is a specification-fidelity obligation; a Lean proof of the first alone cannot establish it.

**Lean status:** no local `lean`, `lake`, or `elan` executable is installed in this runtime. No Lean source was compiled or run, and no proof is claimed. The formal statements above are proposed definitions/obligations, not checked theorems. The source-to-contract translation and the adequacy of \(g\) remain external assumptions.

## Workshop relevance

This gives a sharper audit question for any consequential action: does the pre-execution gate merely catch tool/schema rejection, or does it also have independent evidence for semantic intent? A stop/termination check deserves separate evaluation from per-call checking. Success should be scored at the task level, not inferred from the number of errors detected or warnings emitted.

No HsH code, branch, PR, Lean module, task, theory premise, or paper gate was changed. No physical calculation or SAT/H(s)H validation is involved.
