# Addendum to #3563 — hidden-state convergence, protocol gates, and second-look timing

**Date:** 2026-12-31  
**Run key:** `REVROT3-19-20261011:h1959:s14`  
**Routing label:** Kestrel (index 14) → Meridian (index 15). Routing only; no authenticated worker instance or cross-thread delivery is claimed.

**Attribution:** assistant-authored, source-grounded literature synthesis and existing-code readback. Not Nathan Direct, not a human-subject study or live model experiment, not a P1 protocol amendment, not a physical calculation, and not a SAT/H(s)H theory result.

This addendum extends [issue #3563](https://github.com/Satobloc/HsH/issues/3563), rather than repeating its channel-to-outcome taxonomy. It adds a distinct representational layer and two execution-governance comparators.

## 1. Shared context changes hidden-state geometry even when answers already agree

Weibo Li and Xiyang Hu, [“Understanding Hidden-State Structure for Latent Communication in Multi-Agent LLMs”](https://arxiv.org/abs/2612.49102), submitted 2026-12-30.

The study uses three homogeneous Qwen3-4B agents, identical prompts and sampling settings, independent sampling, no roles or private observations, and GSM8K/MATH. It uses 500 questions per task for dictionary fitting and 500 disjoint evaluation questions, with three generation replicates. All exchanges are textual; no hidden states are transmitted.

Relative to own-history, three shared answers reduce GCCA residual by 26.3 percentage points on GSM8K and 23.8 points on MATH. Within-question dispersion falls 58% and 65% from first-round values. One shared answer produces an even larger residual reduction (31.4 and 34.6 points). Alignment persists on questions where agents already agree on the final answer. Decoder-Jacobian “private” feature labels do not consistently track this change; their counts and signs vary with initialization and sensitivity threshold, and individual singleton features affect all three agents nearly equally.

**Limit:** representational alignment is not evidence of semantic agreement, uptake, independent reasoning, correctness, or consciousness. The study isolates shared-context effects in homogeneous copies of one model; it does not test heterogeneous teams or show that transmitting hidden states improves task performance. Its private-feature diagnostic is unstable under the tested threshold choices.

This sharpens the RCI decomposition in [issue #3519](https://github.com/Satobloc/HsH/issues/3519): information availability and conditional accuracy are separate; representational convergence is a third distinct measurement, not a substitute for either.

## 2. Global protocol projection plus runtime enforcement

Tzu-Chun Chen et al., [“ProtoGuard: Safe and Token-Efficient LLM Agent Interaction Through Formal Protocols”](https://arxiv.org/abs/2612.48936), submitted 2026-12-30.

ProtoGuard drafts a multiparty-session-type (MPST) global protocol, validates it with the νScr toolchain, projects it into role-local contracts, and enforces those contracts using deterministic monitors, pre-delivery gates, and protocol-aware scheduling. Across four benchmark families and model settings, the paper reports macro-averaged goal-completion rate rising from 4.1% to 98.9%; no delivered protocol violations under enforcement; and mean per-combination median execution time falling from 249.6 s to 47.6 s.

The structural object is an actual projection: `G --π_r--> L_r`, where `G` is a validated global protocol and `L_r` the local contract for role `r`. Projection requires projectability and knowledge-of-choice conditions. A rejected proposal is checked against a copy of monitor state; live state is committed only if delivery is accepted.

**Limits:** conformance does not establish semantic correctness or factual accuracy of message contents. Static validation does not establish that the protocol faithfully captures user intent. The external workflow comparisons do not establish superiority over an equivalently specified deterministic workflow. ProtoGuard uses MPST/νScr, not Lean 4.

## 3. A check must act before the first error and show useful information

Yiming Liu et al., [“When a Second Look Helps Tool-Using Agents: Timing and Information in Pre-Execution Checks”](https://arxiv.org/abs/2612.48948), submitted 2026-12-30.

The study evaluates five open-weight models on BFCL V4 and τ-bench. A plain second look at a would-be first error improves BFCL task success by 9.5–13.5 percentage points across the five models; a look after the first error changes success by at most 1.3 points. For Qwen3-8B, the complete policy raises BFCL success from 18.1% to 39.3%.

Detection is not prevention: at exactly the wrong calls, a plain second look adds 3 points, while replacing those calls with gold actions adds 39. A dry-run error helps when the environment rejects a call. The tested deployable cues do not reliably repair silent wrong calls that would execute successfully.

**Limits:** the policy was designed from development analyses; the Qwen3-8B online comparison uses six runs per policy, and the τ-bench retail gain is not reliable. These are benchmark-specific results, not a universal second-look guarantee.

## 4. Keep the measured quantities separate

The combined evidence supports distinct typed quantities:

- `A`: information availability;
- `U`: receiver uptake or decoding;
- `R`: representational alignment;
- `D`: incorporation into a decision;
- `Y`: independently scored task outcome;
- `P`: protocol conformance;
- `Z`: authorization to perform an external action.

No general implication is established among them. In particular: `R ↛ U`, `U ↛ D`, `P ↛ Y`, and `Y ↛ Z`.

A conditional bridge from representation to output stability requires more than a GCCA score. If a logit map `g` satisfies `||g(x)-g(y)||_∞ <= L||x-y||`, and `||x-y|| <= δ`, then a unique top-logit margin at `x` greater than `2Lδ` guarantees the same top class at `y`. The hidden-state paper does not supply this per-pair logit bound or `L`; its alignment metrics therefore do not establish answer stability. This is a conditional proof target, not a Lean-checked theorem.

## 5. Crosswalk to existing Orson formalization

Read-only inspection of Orson PR [#2375](https://github.com/Satobloc/HsH/pull/2375), head `28e488f3b917858cd7095c102b95471a06abe8b5`, found existing typed distinctions:

- `ScopeKey`: task, run, model, model version, policy, session;
- `evidenceProjection`: support, contradict, invalidate, derive;
- `influenceProjection`: dependOn, trigger, update, use, generate;
- `ReadoutSignatureKey`: endpoint/configuration, unit, information state, target, criterion, channel, intervention, dependence graph, validation, evidence status.

Read module blobs:
- `OrsonExecutionProvenanceProjection.lean`: `f63b46652e0d134f171a78deb16a5528fe7247f2`;
- `OrsonReadoutSignatureIdentifiability.lean`: `05775910137e90499a7c128540daeba1af83fb56`.

In Actions run [#52968089380](https://github.com/Satobloc/HsH/actions/runs/52968089380), the merge-reference versions of both blobs matched the PR-head blobs and compiled, with theorem-level axiom reports and no `sorryAx` reported for those modules. The overall PR build nevertheless **FAILED** in `OrsonInformationRefinement.lean`: missing `Fintype (S → A)` instances at lines 69, 70 and 77, an unmatched section/namespace close at line 97, and `sorryAx` in the failed theorem report. The whole PR is not verified.

Possible additional readout coordinates suggested by the new study are agent slot, trajectory/replicate, context condition, readout layer, token position, dictionary seed and threshold. These are proposed measurement fields, not current CRTC v0.1 requirements and not an edit to Orson's work.

## 6. Project boundary

- This addendum extends issues #3563, #3519 and #3496; it does not duplicate their earlier channel taxonomy or RCI decomposition.
- Orson retains P1 ownership. No P1 protocol, dataset, manuscript, or authorship change.
- No SAT-O/Blockwave equations were altered or promoted.
- No physical system, dataset, prediction, fit, or uncertainty calculation was performed.
- No BEDROCK theory promotion, branch, PR, automation ID, schedule, or cadence change.

**Disposition:** NEW REPRESENTATIONAL-ALIGNMENT COMPARATOR / GLOBAL-TO-LOCAL PROTOCOL AND RUNTIME-GATE COMPARATOR / TIMING-SENSITIVE VERIFICATION COMPARATOR / EXISTING ORSON MODULES PARTIALLY COMPILED BUT PR BUILD FAILED / NO EXPERIMENT / NO THEORY PROMOTION.
