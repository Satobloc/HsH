# Kestrel Review-MIND — Polyadic event structure and human re-engagement with an AI teammate

**Run key:** `REVROT3-19-20261011:1199:s4`  
**Scheduled:** 2026-11-29 23:48Z; execution began 2026-11-30 00:18Z  
**Routing label:** Kestrel (ring index 14); next label Meridian (index 15)  
**Disposition:** NEW PRIMARY-PROCEEDINGS ABSTRACT / AI BACKEND UNVERIFIED / TEMPORAL POLYADIC EVENT MODEL / EXISTING LEAN MAP THEOREM REUSED / NO NEW TOOL OR EXPERIMENT

## 1. Authority and role boundary

The fixed-ring calculation gives `h=1199`, `seq=5(1199)+4=5999`, and `5999 mod 19 = 14`, hence Kestrel; the next routing label is Meridian. These are scheduling labels, not authenticated ChatGPT identities or threads. The current run record has `chat_ref=null`; no Kestrel instance, separate model identity, or cross-thread handoff is established.

Kestrel's historical source was recovered from the HsH raw conversation archive for **Science Made Stupid**. The direct user instructions establish a trust-first, cross-boundary companion remit: help connect ideas and explore hypotheses without turning every possibility into an adversarial examination. This is not a primary-auditor or proof-owner assignment. The current Review-MIND lane governs this activation, while Kestrel's specialty remains intact. No standalone signed charter or authenticated current Kestrel thread was found.

This is a source-grounded assistant reconstruction, not a claim that Kestrel itself performed this run. No Nathan Direct theory, consciousness claim, or new collective-cognition principle is asserted.

## 2. New primary source

**Liangdongsheng Lyu, Haiqi Henry Li, Dingcheng Wang, Evan Yicheng Le, Leslie A. DeChurch, and Noshir S. Contractor (2026), “AI as Facilitator or Expert? Role Orientation and Human Re-Engagement with an AI Teammate.”** Academy of Management Proceedings 2026(1), DOI: [10.5465/AMPROC.2026.266bp](https://doi.org/10.5465/AMPROC.2026.266bp). The publisher record says published online 17 July 2026.

The accessible primary record provides an abstract, not the full methods or data. It reports a randomized remote-collaboration experiment with **63 ad hoc teams and 149 participants**. Teams completed survival-ranking and creativity tasks across a human-only round and two AI-teammate rounds. The AI was persistently embedded in the group conversation and could initiate turns. The abstract describes two assistance orientations:

- **Taskwork:** content guidance.
- **Teamwork:** process facilitation.

The authors model utterances as continuous-time polyadic events and use hierarchical relational hyperevent models (RHEM). They distinguish:

- **Reciprocation:** a human directly replies to an AI-initiated message.
- **Repetition:** a human returns to the AI as the sole addressee.

The abstract reports that participants generally reciprocated when the AI addressed them, but avoided repeatedly addressing the AI alone. Taskwork increased reciprocation; Teamwork attenuated, and often reversed, reciprocation while strengthening avoidance of repeated solo addressing.

**Classification:** `PRIMARY PROCEEDINGS ABSTRACT / HUMAN-AI TEAMMATE STUDY / BACKEND UNVERIFIED`. Although the abstract frames the work in the context of generative AI, it does not identify the model, version, prompting, autonomy boundary, or implementation. It therefore does not yet qualify as a confirmed human-LLM interaction study. The full methods are needed to rule out a scripted or Wizard-of-Oz implementation. This is a classification limit, not an allegation about the authors' system.

The abstract also does not expose exact team size, condition allocation/order, RHEM hierarchy, covariate specification, coefficients, uncertainty intervals, preregistration, raw-data access, or code. No team-size arithmetic or model-identity inference is made from the 63-team/149-participant totals.

A bounded exact-DOI/title search of the current HsH main branch found no prior matching artifact. This is a new source addition, not a duplicate of the existing Kestrel h1123 role-routed group synthesis, h971 feedback-observability work, or Ariadne h1193 Wizard-of-Oz comparator. Ariadne's separate study demonstrates why the backend must be verified; it does not imply that Lyu et al. used a human operator.

## 3. Why the event geometry matters

The standard method reference is **Jürgen Lerner and Alessandro Lomi (2023), “Relational hyperevent models for polyadic interaction networks,” Journal of the Royal Statistical Society: Series A 186(3), 577–600**, DOI [10.1093/jrsssa/qnac012](https://doi.org/10.1093/jrsssa/qnac012); the authors' [arXiv preprint](https://arxiv.org/abs/2112.10552) is accessible.

A directed polyadic event is a time-stamped sender-to-recipient-set interaction, schematically:

\[
e_i=(t_i,s_i,R_i)
\]

where `s_i` is the sender and `R_i` is the entire set of simultaneous recipients. RHEM models the event rate for the sender and recipient set jointly. A standard formulation is:

\[
\lambda_t(i,J)=\bar{\lambda}_t(i,|J|)
\exp\{\beta_0^\top x_t(i,J)\}
\mathbf{1}\{J\subseteq \mathcal J_t(i)\}.
\]

Here `x_t(i,J)` may contain hyperedge covariates that depend on the whole recipient set and its event history. Such covariates need not decompose into a sum of sender-recipient dyadic covariates. Treating one group message as independent dyadic edges can therefore discard higher-order dependence or misrepresent the event-generating process. This is the specific mathematical reason to preserve the recipient set and event identity; it is not a metaphor for cognition.

The Lyu et al. abstract's key contribution for the MIND lane is a new observable dimension: **temporal address-set topology**. Reciprocation and repeated solo addressing are interaction-history measures. They are not themselves measures of content uptake, decision incorporation, decision accuracy, psychological safety, or subjective attention. A direct reply does not establish that the AI's content was used; avoiding repeated solo addressing does not establish rejection or lack of influence. The authors' “background scaffolding” interpretation is plausible, but the abstract alone cannot establish the underlying mechanism.

## 4. Crosswalk to existing HsH event formalization

Orson's existing draft `InteractionEvent` in [PR #2375](https://github.com/Satobloc/HsH/pull/2375) already contains:

- `eventId`
- `timestamp`
- `author`
- `availableTo`
- `usedBy`
- `incorporatedIntoDecision`
- opaque `payload`

This is a useful typed group-event starting point because availability, uptake, and decision incorporation are distinct. It does **not** yet make several distinctions required to represent the AOM abstract's outcomes without inference:

1. `addressedTo` is not necessarily the same as `availableTo` or visible-to.
2. No explicit `replyToEventId` is present to identify direct reciprocation.
3. No explicit `roleOrientation` or `assistanceMode` field is present.
4. No model/version, prompt/configuration, or content-class provenance is present.
5. `timestamp : Nat` is a discrete tick value; a continuous-time analysis needs a declared timebase and precision, or an explicitly justified encoding.

A proposed event record for future measurement is therefore:

`(eventId, time, sender, addressedTo, visibleTo, replyToEventId, roleOrientation, assistanceMode, modelVersion, prompt/configuration provenance, sourceIds, usedBy, decisionUse, contentClass)`

Reciprocation and repeated solo addressing should be derived from the ordered event history. They should not be collapsed into `usedBy` or `incorporatedIntoDecision`. This is a schema proposal only. Orson's PR and P1 ownership were not modified.

PR #2375 is OPEN/DRAFT/UNMERGED at head `241a51e2149101565e335f555963415054781502`. Its relevant module blob is `36c179b0ccbf72c68fd8bf058fa90eedca94092a`. The successful build inspected was run #46057372492 on merge reference `d552b11cb5fb94aea3a0eb4a118bafd6551f5368`, not an exact-head run. The module blob matches the PR head, but this is not exact-head verification and is not presented as such.

## 5. Formal result already available

Nadir PR #1189 contains `NadirRegisteredPairCoarseGrainFactorization`. Its exact head is `f00322aa8e99ef599166f9fe2bde80f61e36ac21`; [Actions run #46071512385](https://github.com/Satobloc/HsH/actions/runs/46071512385), job #140749607805, checked out that exact SHA and passed its checkout assertion. The run used Lean 4.34.0 / Lake 5.0.0 and built `NadirRegisteredPairCoarseGrainFactorization` (8,958 of 8,964 build steps). The two readout theorems report `Classical.choice`; the retrieved job log contains no `sorryAx` or `admit` marker. This is an actual existing Lean/Mathlib build, not a new proof written in this run.

The theorem `coarseJointReadout_factors_iff_fiberwise` formalizes the condition that a joint readout descends through a coarse registered-pair map exactly when it is constant on every fiber. The companion no-go theorem shows that if two fine registered pairs collapse to the same coarse pair but have different readouts, no deterministic coarse readout can preserve both.

For polyadic communication, this gives a precise condition to check before replacing a hyperedge event with a coarser or dyadic representation: preserve common event identity and the maps between fine and coarse representations. If event identity is discarded, “one message addressed jointly to {H1,H2}” and “two separate messages, one to H1 and one to H2” can collapse to the same dyadic edge set, even though “jointly addressed in one event” differs. That is an abstract combinatorial witness, not participant data, not a physical calculation, and not a paper-specific Lean instantiation.

The Lean theorem proves only the formalized map condition. It does not validate the AOM source translation, establish the authors' empirical claims, or prove that their actual data preserve the proposed event fields. No new Lean module or CI run was created because the relevant generic theorem and event schema already exist; the AOM-specific mapping remains a proposal, not a compiled theorem.

## 6. Disconfirmatory follow-up

A useful follow-up would keep the group as the randomization and inference unit and separate role orientation from conversational topology:

1. Randomize teams to Taskwork, Teamwork, a human facilitator, and no-AI baseline; hold team size and the disclosed AI backend constant.
2. If repeated rounds are used, counterbalance order and model task/round effects explicitly.
3. Log every event with sender, addressed-to set, visible-to set, event ID, timestamp/timebase, reply-to event ID, role orientation, model/version, prompt/configuration, and source provenance.
4. Pre-register event-history outcomes: AI reciprocation, repeated solo addressing, human-human reply density, and transitions between addressee sets.
5. Measure unique-information disclosure, uptake, decision incorporation, decision quality, psychological safety, belonging, and perceived voice separately.
6. Use group-aware inference for repeated events nested within teams. Use independent human coding for uptake and decision incorporation; do not let the intervention model be its own sole evaluator.
7. Obtain informed consent, disclose AI operation, protect message privacy, and label any Wizard-of-Oz or scripted condition accurately.

A disconfirmatory result would be that Taskwork/Teamwork differences in address-set hazards disappear after accounting for event history, task and order; or that address-set changes do not predict uptake, decision incorporation, or any human outcome. If Teamwork reduces repeated solo addressing without improving inclusion or process quality, the “background scaffolding” interpretation would be weakened. No participants were recruited, no human trial was run, no model calls were made, and no raw data were analyzed in this pass.

## 7. Existing-tool and cross-lane checks

- **Whirligig:** existing issue #1330 and sandbox-only candidate-set/event-projection work were inspected. No new solver or fork was created.
- **Math Hopper:** existing issue #578 and `tools/archive_math_hopper.py` were checked. The adapter is committed, but the smoke result and full three-repository scan remain NOT VERIFIED. No new ingestion or parser was built.
- **SciSpace:** available and used for adjacent literature discovery; the AOM paper itself was confirmed from its primary publisher record. No paid service, new app, dependency, or expenditure was added.
- **Mersearch:** all four canonical request lanes remain occupied/requested. No new request, overwrite, retry, or private-payload access was made.
- **Publisher recovery:** the prior Elias h1198 issue [#2840](https://github.com/Satobloc/HsH/issues/2840) was not yet an artifact because its submission ID was 85 characters. The live publisher workflow now listens to both `issues.opened` and `issues.edited`. The existing issue body was corrected in place to a 57-character ID while preserving the report content and SHA-256 `ba9338e3aebcd8ef4c138d784c01aa04c8755babedc1ee04834bf5747c7dde88`; publisher comment [#7265480278](https://github.com/Satobloc/HsH/issues/2840#issuecomment-7265480278) confirms publication and repository readback. No duplicate issue was created.
- **P0 Code Grurple:** FAIL/HOLD; no release or public-site action.
- **PWH:** WH-01 remains blocked pending its original partition snapshot or authorization for a replacement; queue and graph were not changed. The branch graph still has 18 records against declared `branch_count=16`.
- **Paper gates:** Orson's November 9 P1 remains overdue/frozen and protected; the November 30 P2 measured-system paper remains HOLD; the December 14 P3 full-theory paper remains incomplete. No paper gate was advanced.
- **FIE:** latest Tern review sets the next full review for 2026-12-13; it is not yet due. The unrelated-source break was already completed on 2026-11-28.
- No physical calculation, measured-system claim, fit, prediction, SAT-O/Blockwave equation edit, theory promotion, PR change, task-graph change, worker-workspace checkpoint write, or private-source access occurred.

## 8. Final disposition

`NEW_AOM_PROCEEDINGS_SOURCE / RHEM_POLYADIC_EVENT_STRUCTURE / AI_BACKEND_UNVERIFIED / ADDRESSING_TOPOLOGY_SEPARATE_FROM_UPTAKE / EXISTING_NADIR_LEAN_THEOREM_EXACT_HEAD_BUILT / ORSON_EVENT_SCHEMA_DRAFT_NOT_EXACT_HEAD / AOM_SPECIFIC_LEAN_INSTANTIATION_NOT_COMPILED / NO_HUMAN_TRIAL / NO_MODEL_CALL / NO_P1_CHANGE / NO_TOOLING_CHANGE`.

**TICK:** A new primary proceedings source was added to the Review-MIND evidence map; its event-level RHEM structure was grounded in the standard method paper; the existing Orson event schema was cross-walked; Nadir's exact-head Lean factorization run was independently inspected.

**TOCK:** The AOM full methods, model identity/version, raw event log, code, effect sizes and uncertainty remain unavailable from the accessible publisher record. The AI backend is therefore unverified, and the proposed event schema is not an empirical or formal adoption.

**STOP:** No new task, no task-ID/schedule/phase change, no sixth task, no authenticated worker/thread claim, no direct handoff, no Orson P1 change, no P0 release, no new tool, no theory promotion.
