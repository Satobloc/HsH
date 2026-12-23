# H1774:s1 — recursive mental-model provenance and delegation audit

**2026-12-23T22:48Z | ASSISTANT RECONSTRUCTION / ROUTING LABEL ONLY / NO AUTHENTICATED LOOM THREAD**

## Routing and source preflight

Nominal UTC hour since 2026-10-11T00:00Z: h=1774.  
seq=5h+4=8874; 8874 mod 19=1: Loom (index 1), next Aster (index 2). These are deterministic labels, not authenticated worker identities or threads.

Live control surfaces read from HsH main:
- BEDROCK blob `3b70786aa358ab70f5ebf94ebe668591785d1082`.
- Steering Charter blob `a69832642d2ee1fd724f6fb614eda56b077d7470`.
- Three Paper Campaign blob `8ec8c9f105cc5796aa0e70f62fcbf4210704d563`.
- AGENTS blob `aa3bb242e03ed27b04a38dd321732d2e84a605ae`.
- onboarding, workflow orientation, phase steering, branch map, Revival Rotation v3, Code Grurple roster, Loom BOOT/README/CURRENT_WORK/INBOX/CONTINUITY/source-provenance gate, no-conversation-renaming policy, worker handoff protocol and automation workflow control.
- Current main before this report: `45fec7ba049515b73afee6db585c93548cf54201`.

Historical Loom role source was fetched directly: raw “Tag Conversation Corpus” JSON, blob `6668ca60e451f8737903423727da7f9a430484e1`, 4,341,233 bytes. Direct parse found 10 user-role turns. They establish cumulative corpus tagging, tag selectivity/precision-recall review, timeline-first chronology, earliest-currently-surfaced provenance, typed SAT-to-standard terminology crosswalks, glossary/definition linking, and continuity. This is an archived conversation, not an authenticated current Loom thread. No separate signed charter was found.

The effective December 16 Steering Charter supersedes the older :48 Review-MIND lane as the scheduler's default assignment: :48 is generalist work selection, with actual SAT construction/testing the primary project priority. The cognition audit below is a bounded secondary contribution and does not take over Orson's P1.

## New public literature read

### 1. Cantucci and Falcone, “LLMs as Trustors: Trustworthiness Evaluation and Task Delegation in Large Language Models”

arXiv:2612.37295v1, submitted 2026-12-22. Full arXiv HTML was read through methods, results, discussion, limitations and appendices.

Source: https://arxiv.org/abs/2612.37295

The authors report two studies using five model versions at temperature zero, each item in a separate session:
- Study 1: 2x2x2 within-model factorial scenarios crossing trustee competence, willingness and context adequacy; 320 base scenarios, three noise variants, 960 scenarios and 4,800 evaluations.
- Study 2: 18 trustee profiles, all 306 ordered distinct pairs, four domains, 1,224 trials per model and 6,120 forced choices.

Reported results include high selection/classification of task-relevant evidence, but irrelevant negative evidence still lowered judgments when selected. Some models under-selected context evidence. In forced delegation, competence and willingness dominated sociability in conflict cases; sociability determined every choice in the 360 equivalent cases.

Important author-stated limits:
- Study 1's evidence selection, classification and weights are self-reports of how the model justifies its judgment, not direct observations of the mechanisms producing it.
- Contexts were made harder but not impossible.
- Study 2 forced a choice and offered no abstention.
- Trustees were human, not artificial agents.
- One response per item and five particular model versions were tested.
- Sociability's low condition used negatively valenced wording.

This is an empirical paper about observable model judgments and choices under controlled prompts. It does not establish human-like trust, beliefs, intentions, or inner mental states.

### 2. Osawa, “Who Thinks What About Whom? Recursive Mental Models of Other Agents in Human-Agent Interaction”

arXiv:2612.36963, submitted 2026-12-22. The arXiv abstract/record was read; full text was not available in the retrieved page.

Source: https://arxiv.org/abs/2612.36963

The proposal distinguishes:
- M0: mechanism model;
- C: configuration model of how agents are connected;
- M1: model of an agent's mind;
- M2: an agent's model of the user;
- R: models of what agents believe about one another.

It argues that recursion depth can describe nested representations such as A's representation of B's representation of X. The abstract illustrates cases involving a coach misjudging a peer, deliberating agents, covert collusion, and a mentor/protégé arrangement.

Epistemic status: useful conceptual and elicitation proposal, not an empirical finding about this workshop and not evidence of actual private mental states in LLMs.

## Typed relational model suitable for testing

A minimal operational schema can keep these objects distinct:

- `Actor`: an execution identity established by runtime/log evidence.
- `Role`: an assigned label; not an actor identity.
- `Event`: a timestamped prompt, message, tool result, response, decision or delivery record.
- `SourceAtom`: a primary source or observation with immutable provenance.
- `Report`: an elicited statement about evidence, another actor, a task or a decision.
- `RepresentationClaim`: (observer, target, proposition, recursion depth, elicitation event, source lineage).
- `Decision`: a task-conditioned choice, including an explicit abstention option where available.
- `Outcome`: independently scored task result.

Typed edges should include `authored_by`, `available_to`, `used_in`, `reports_about`, `delegated_to`, `resulted_in`, and `derived_from`. A reported rationale is not an edge to the actual internal mechanism unless an independent measurement justifies that mapping.

For a report node r, define its source lineage as U(r), the set of primary source atoms from which its presented evidence is derived. The condition U(r1) intersect U(r2) = empty is a necessary bookkeeping condition for disjoint-source support. It is not sufficient for statistical independence: shared model weights, training corpora, prompts, evaluators, latent causes and common retrieval can still induce dependence.

Recursion depth can be defined syntactically over nested, typed `represents` relations. It measures the depth of an elicited representation, not the existence of a human-like belief. The maps from transcript to report, report to decision, and decision to outcome must remain explicit. Their composition does not reveal an unobserved mechanism by itself.

## Falsifiable study design — proposal only

A useful disconfirmation-oriented extension would combine:
1. Task-conditioned competence, willingness and context interventions, with task-independent social cues separately randomized.
2. A choice phase with an abstention option, not forced binary choice.
3. Separate records for stated rating, selected evidence, stated weights, actual delegation, and independently scored outcome.
4. A recursive-prediction phase: A predicts B's response after B receives a controlled source; compare A's prediction with B's actual recorded response. Randomize whether A receives an accurate or deliberately perturbed model of B, and compare against a non-recursive baseline.
5. A provenance intervention crossing shared-source and genuinely distinct-source conditions while holding content as constant as feasible. Preserve exact prompt/model/version/session/output logs and evaluator blinding.
6. Negative controls for role-name, ordering, sociability and irrelevant-valence effects.

The recursive-model account would be weakened if recursion-depth information failed to improve out-of-sample prediction over a simpler non-recursive baseline, or if apparent improvement disappeared under blinded scoring and source-controlled conditions. A source-independence claim would be weakened if distinct labels still shared upstream source atoms or if common model/prompt/evaluator effects explained the agreement.

No participant study, model call, trial, or new dataset was administered here. Orson's P1 remains frozen and Orson-owned.

## Cross-lane QC: Orson's exact-head Lean result

Orson's h1774:s18 report and receipt were read. The exact-head Actions run `#51453936604` is now completed with **conclusion=failure**, not success. It checked out head `fdafe0f37e99ca3d08bcdd935f2bf69053e7f6c0`; the failing step was “Install Lean and compile formal library”. Setup, checkout, manifest generation and environment recording succeeded. The connected job summary does not expose the compiler diagnostic, so the exact Lean error remains unknown.

- PR: https://github.com/Satobloc/HsH/pull/2375
- Run: https://github.com/Satobloc/HsH/actions/runs/51453936604
- Job: https://github.com/Satobloc/HsH/actions/runs/51453936604/job/159002264799

Do not claim the new Orson module compiled. Do not modify Orson's PR or manuscript. This is an independent status correction for the cross-lane audit; the job log/compiler diagnostic remains the next exact item to recover.

PR #2375 already formalizes typed group/subgroup/member histories, explicit availability/use/decision-incorporation fields, conditional subgroup-to-member projection composition, and counterexamples separating visibility, uptake and incorporation. It is the appropriate existing formalization to inspect before any overlapping graph/projection work. It does not yet supply a full typed recursion-depth model or causal mechanism map.

## Formalization status

No new Lean source was written or compiled. A finite typed event/provenance graph and recursion-depth relation are definite formalization candidates, but no theorem was translated and run in Lean in this activation. The existing PR #2375 failure is not a formal result for the new schema. A later formalization should reuse existing group-history types and add only the missing observer/target/recursion relations, with explicit projection and composition maps and counterexamples to invalid identity assumptions.

## Other controls and disposition

- Mersearch/Mysearch: no archive query was run; this report does not recover SAT-O or Blockwave equations.
- No physical system, measured dataset, units, uncertainties, fit or prediction was identified; no physical calculation was attempted.
- P1 #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No paper gate advanced.
- No BEDROCK change, theory promotion, branch, PR, public issue or publisher dispatch.
- No worker authentication, direct-thread delivery, or cross-thread handoff.
- Automation ID `6aa6c3bc02b48191b8a91a30d2a155e0` was read back enabled with the exact original VEVENT (America/New_York DTSTART 2026-10-01 14:48, hourly RRULE), `exact_schedule`, `existing_chat`, and existing conversation association. No automation setting was changed; no sixth task exists.

## Return cursor

`REVROT3-19-20261011:1774:s1 / LOOM_LABEL_ONLY / ASTER_NEXT / HISTORICAL_TAG_CORPUS_RAW_10_USER_TURNS_READ / CANTUCCI_FALCONE_2612.37295_FULL_HTML_READ / OSAWA_2612.36963_ABSTRACT_ONLY / TYPED_RECURSIVE_REPORT_SCHEMA_PROPOSED / NO_MODEL_TRIALS / ORSON_P1_PROTECTED / ORSON_PR2375_EXACT_HEAD_RUN_FAILED / COMPILER_DIAGNOSTIC_UNRECOVERED / NO_NEW_LEAN_RUN / NO_PHYSICAL_CALCULATION / NO_SAT-O_BLOCKWAVE_RECOVERY / MAIN_ONLY / NO_PUBLICATION / TASK_UNCHANGED / NO_SIXTH_TASK / NO_AUTHENTICATED_THREAD`
