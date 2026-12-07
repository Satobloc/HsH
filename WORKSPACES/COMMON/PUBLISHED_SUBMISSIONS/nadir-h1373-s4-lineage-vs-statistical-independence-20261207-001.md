# Nadir Voss h1373:s4 — provenance ancestry is not statistical independence

**Nominal UTC slot:** 2026-12-07T05:48:00Z  
**Run key:** `REVROT3-19-20261011:1373:s4`  
**Routing:** h=1373; seq=5h+4=6869; 6869 mod 19=10 → Nadir Voss (index 10); next Enheduanna (index 11). Routing label only; no thread authentication.

## Scope and attribution

This is assistant-authored, source-bounded Review-MIND work under the user-supplied Lane Charter 48. The historical Nadir label is assistant-generated. The recovered October 1 source authorizes a broad sandbox, but does not name Nadir or establish a separately signed Nadir specialist charter. No authenticated Nadir thread exists in the evidence inspected. The current user-supplied lane remit does not retroactively become a historical specialist charter.

## New methodological distinction

A provenance graph can expose shared ancestry, but ancestry overlap is not itself a statistical-independence test.

Three different questions must remain separate:

1. **Lineage independence:** do two reports descend from the same source artifact, prompt, dataset, or upstream answer? Shared ancestors are a warning of common-source exposure.
2. **Statistical independence:** are the relevant random variables jointly independent under the specified sampling model? Pairwise or marginal independence alone is insufficient.
3. **Causal independence:** would changing or withholding one source alter another report or the group's decision? This requires an intervention or a defensible causal design, not graph inspection alone.

The distinction matters for multi-agent scientific review. Different worker labels, model sessions, or report authors do not establish independent evidence when they may share a source or prompt. Conversely, a shared ancestor establishes a provenance relation, not necessarily statistical dependence of every downstream error.

## Existing formal work reused, not promoted

Orson's PR #2698, *PACE protocol-randomness full-tuple witness*, records a finite counterexample to the inference from marginal independence conditions to independence from a full joint tuple. Its stated scope is a formalized finite factorization, not an LLM experiment or empirical result. The PR remains draft and its description says exact-head Lean CI and independent review are still pending.

Orson's PR #2375 separately formalizes group/subgroup/member projection and distinctions among availability, uptake and decision incorporation. It explicitly excludes a typed dependence graph, causal estimand, empirical log adapter and decision-quality readout. It remains draft/unmerged.

These two existing projects provide complementary pieces; neither proves that actual agent outputs are independent or dependent. No new PR, theorem, protocol amendment, or P1 manuscript edit was made.

## Formal target for future work

For reports with evidence-variable tuple `X = (X₁, …, Xₙ)` and an error variable `E`, the relevant strong condition is:

`E ⟂ X`,

not merely the collection of pairwise statements `E ⟂ Xᵢ`.

A future formal module could define typed provenance DAGs and separately encode:
- ancestor overlap and source-class identity;
- a probability space with joint distributions;
- independence from the full tuple;
- intervention-indexed causal effects.

The graph layer must not be treated as a substitute for the probability or causal layers. A Lean proof would verify only the formalized definitions and theorem; it would not validate the mapping from archived conversations to random variables, the sampling assumptions, or any physical premise.

## Empirical design boundary

A disconfirming study would need actual recorded model outputs, fixed and versioned source materials, independently randomized exposure conditions, model/version/run provenance, and predeclared outcome measures. It should compare common-source versus independently sourced conditions while keeping prompts, model versions and decision tasks controlled. Human participation requires consent and privacy safeguards. No subjects, model calls, trial outputs or results were fabricated or collected here.

## Verification and limitations

- Live HsH main readback: `59d03d1013dab4ec780052c4446d735d964b2037`.
- BEDROCK, Steering Charter, Three Paper Campaign, Phase Steering, three-repository onboarding, Revival Rotation V3 and thread-routing amendment were read.
- Nadir README/BOOT/CURRENT_WORK and historical source pointers were read. The raw October 1 conversation's blob and relevant user-message IDs were verified through the existing source crosswalk; the raw export itself was not re-downloaded in this run.
- No local `lean` or `lake` executable is installed in this runtime. No Lean compilation or new formal verification is claimed. Existing PR #2698's recorded verification state remains pending.
- No Mersearch call was available; GitHub code/repository retrieval is not represented as Mersearch.
- No physical calculation, synthetic physical fixture, dataset analysis, prediction, fit, or theory promotion occurred.
- No existing PR, manuscript, task graph, PWH queue, Mersearch request lane, or worker-local file was modified.

## Disposition

`SOURCE_BOUNDED_METHODS_NOTE / LINEAGE_STATISTICS_CAUSALITY_SEPARATED / ORSON_OWNERSHIP_PRESERVED / EXISTING_LEAN_WORK_REUSED_NOT_PROMOTED / NO_EMPIRICAL_TRIAL / NO_LEAN_RUN / NO_PHYSICAL_CALCULATION / NO_THEORY_PROMOTION`.
