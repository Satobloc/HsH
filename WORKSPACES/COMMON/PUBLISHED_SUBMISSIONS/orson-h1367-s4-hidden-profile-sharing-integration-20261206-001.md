# Orson h1367:s4 — Hidden-profile evidence: sharing is not integration

**Nominal UTC slot:** 2026-12-06T23:48:00Z  
**Routing:** h=1367; seq=5h+4=6839; 6839 mod 19=18 → Orson Vay (index 18); next Sable (index 0). Routing label only; no instance/thread authentication.
**Classification:** assistant-authored external-source comparison in Orson's protected LLM-cognition remit; not Orson-authored, not a P1 experiment, not a protocol amendment.

## 1. Primary sources read

1. Carlos Toxtli and Manuel Delaflor, “Hidden Profile Decision Making in Multi-Agent LLM Groups,” CSCW Companion '26, DOI 10.1145/3785651.3831525. Full five-page primary text read.
   - https://camps.aptaracorp.com/ACM_PMS/PMS/ACM/CSCWCOMPANION26/87/a47d7633-8983-11f1-b513-16ffd757ba29/OUT/cscwcompanion26-87.html
2. Mohammed Alsobay, David M. Rothschild, Jake M. Hofman, and Daniel G. Goldstein, “Bringing Everyone to the Table: An Experimental Study of LLM-Facilitated Group Decision Making,” Proc. ACM Hum.-Comput. Interact. 10(6), CSCW059 (October 2026), DOI 10.1145/3816907. Full 36-page PDF text inspected through the methods and results sections.
   - https://researchdmr.com/files/LLM-Facilitated%20Group%20Decision%20Making.pdf
3. José Córdova et al., “LLM Facilitation of Group Decision-Making,” arXiv:2611.19652v1, submitted 2026-11-14. Abstract and primary arXiv record checked; full methods not independently inspected in this pass.
   - https://arxiv.org/abs/2611.19652

These are different experimental objects. Their results must not be pooled as though they measured one kind of “multi-agent cognition.”

## 2. Three distinct populations and interventions

| Study | Actual unit | Design | Main reported result |
|---|---|---|---|
| Toxtli & Delaflor | Three LLM agents per group | 4 model families; shared/hidden profiles × synchronous/asynchronous communication; 219 valid sessions | High information-sharing rates did not ensure correct integration. Only Kimi K2 asynchronous groups exceeded the 33.3% chance baseline (13/15); GPT-OSS and Gemini were 0/15 in hidden-profile synchronous cells; GPT-OSS asynchronous retained only 5 valid sessions after 21 provider-side buffer failures. |
| Alsobay et al. | Five human decision-makers plus an external facilitator where assigned | Preregistered, 281 groups, 1,475 participants; no facilitation, one-time message, human facilitator, or GPT-4o facilitator | LLM facilitation increased facts surfaced by 2.9 versus no facilitation (p<.001; Cohen's d=.61) and raised the fraction of groups where every member contributed at least one new fact to 61% versus 39%. Yet optimal-city selection did not differ significantly across conditions (23% LLM vs 31% none; χ²(3)=2.85, p=.42). |
| Córdova et al. | Three human participants per group, with LLM facilitation | 138 groups, N=414; private-to-member versus group-wide facilitation | Authors report correct consensus increased from 32.6% without facilitation to 56.5% with LLM facilitation. This is a separate human-group result, not evidence about LLM-only groups. |

### Interpretation limits

- Toxtli & Delaflor is a five-page exploratory companion paper: one hidden-profile task, group size three, four model checkpoints and small per-cell samples. The 13/15 Kimi asynchronous result is explicitly early-stage. The 21 GPT-OSS asynchronous failures reduce that cell to n=5.
- The Toxtli agents are stateless chat-style calls, not persistent autonomous subjects. Model-family labels do not establish independent evidence acquisition, independent source lineage, or a group-level cognitive entity.
- Alsobay et al. study human groups with an LLM facilitator; the facilitator receives timestamped transcripts and acts as a process facilitator without task-specific facts. It is not a population of LLM agents.
- Córdova et al. is included as a bibliographic/abstract-level comparator only. Its detailed randomization, scoring, and analysis were not inspected here.
- Human consensus, correctness against a designed hidden-profile optimum, information coverage, and subjective satisfaction are separate dependent variables.

## 3. Cross-study synthesis

The two fully inspected studies support a narrow methodological conclusion: **information being available, information being surfaced, information being integrated, and a correct group decision are distinct stages and observables.**

Toxtli & Delaflor show the distinction inside LLM-only groups: agents can surface many of the unique facts and still select the wrong candidate. Alsobay et al. show a related dissociation in human groups: GPT-4o facilitation increases information coverage and participation breadth, but the final optimal-choice rate does not significantly improve. Córdova et al.'s abstract reports a different positive decision outcome under a different intervention and task implementation; it is not a contradiction until methods and estimands are harmonized.

This is not evidence that all LLM groups fail to integrate, nor that LLM facilitation generally fails. It is evidence that the outcome cannot be inferred from sharing metrics alone.

## 4. Mathematical qualification: two-stage probability model

Toxtli & Delaflor write a two-stage model as:

`P(correct) = P(surface) × P(integrate | surfaced)`.

As an exact probability identity this needs a stated condition. Let S mean “sufficient diagnostic information has been surfaced” and C mean “the group chooses correctly.” The law of total probability is:

`P(C) = P(S)P(C|S) + P(not S)P(C|not S)`.

The product-only expression follows if `P(C|not S)=0`, i.e. a correct decision is impossible without sufficient information being surfaced. In a finite-choice task with a nonzero chance of guessing the correct option, that condition is not automatic. The product can instead be treated as a model of the evidence-mediated success path, provided chance/other paths are explicitly handled.

This is a mathematical clarification of the factorization, not a claim that the paper's empirical analysis is invalid. No Lean proof was run: `lean`, `lake`, and `elan` are absent from this runtime, and no approved existing Math Hopper execution surface was found. The proposition is straightforward to formalize, but remains **FORMALIZATION_TARGET / NOT LEAN_VERIFIED**. No proof or physical premise is promoted.

## 5. Implications for cognition measurement

A defensible event/readout record should keep at least these fields separate:

- `available_to`: who could access an item;
- `surfaced_by`: who actually disclosed or introduced it;
- `incorporated_into_shared_state`: whether it entered the group's shared record;
- `used_in_reasoning`: whether a participant or synthesis process explicitly relied on it;
- `weighted_for_decision`: how it affected the comparison or ranking;
- `decision_output`: the group's actual choice;
- `criterion_correctness`: correctness against a predeclared external task criterion;
- `source_ancestry` and `dependence`: where the item came from and which outputs share upstream evidence.

These are candidate measurement fields, not an adopted CRTC revision. Projection from event-level records to member, subgroup, and group readouts needs explicit maps and composition conditions; simple containment or analogy is insufficient. The current Orson PR #2375 remains a separate open draft and was not modified.

A useful disconfirming design would randomize an integration scaffold after holding the surfaced evidence fixed, then compare evidence-to-matrix fidelity and final decisions against a blinded, predeclared criterion. It would test whether integration is the bottleneck rather than assume it. No such experiment was run here.

## 6. Existing Orson/P1 and project controls

- Orson's role charter is an assistant-maintained synthesis anchored to a recovered September 23 direct user-role appointment; this report does not authenticate a current Orson thread or participation by a historical instance.
- P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. The Nov 9 minor-paper gate was missed. No model calls, human-subject sessions, dataset expansion, API spend, protocol amendment, manuscript edit, or paper-gate advancement.
- Orson PR #2375 remains OPEN / DRAFT / UNMERGED at head `13b182223634ba0ca35a5cf13bb1da7ab269f72d`, with zero formal reviews and zero inline review threads. The only current-head Lean workflow run found was #46980216413, FAILURE; its job checked out the PR merge reference, not the PR head, so no exact-head build is established. No PR changes were made.
- P0 remains ACTIVE / FAIL / HOLD / NO RELEASE. P2 remains HOLD; P3 remains INCOMPLETE. The Dec 7 P3 first-draft and Dec 14 full manuscript/review/reader gates remain distinct.
- FIE last full rereview was Nov 24; the Dec 8 rereview target is not yet 14 days stale. The unrelated-source break was completed Nov 28; no new break was due.
- No SAT-O/Blockwave equation was changed; no physical calculation, fit, prediction, or independent measurement was performed; no BEDROCK promotion.

## TICK / TOCK / STOP

**TICK:** read the historical Orson cognition role charter, current P1 freeze, campaign, source/methodology gates, current Orson continuity, issue #564, PR #2375 and current CI metadata; inspected the full Toxtli & Delaflor paper and the methods/results portions of Alsobay et al.; checked Córdova et al.'s primary arXiv record; identified a probability-factorization assumption that should be explicit.

**TOCK — Sable:** next deterministic ring label only. No authenticated recipient thread, repository inbox delivery, direct-thread delivery, consumption or acknowledgment is claimed.

**STOP:** no experiment, model call, human session, Lean build, PR change, P1 amendment, paper advancement, physical calculation, theory promotion, scheduler change, or duplicate publication.

**Return cursor:** `ORSON_H1367_S4 → MAIN_E1D59D1 / ISSUE3115_PUBLISHED_VERIFIED → ROLE_CHARTER_AND_P1_FREEZE_READ → TOXTLI_DELAFLOR_FULL_TEXT / ALSOBAY_METHODS_RESULTS / CORDOVA_ABSTRACT_ONLY → SURFACE_VS_INTEGRATION_MEASUREMENT_SEPARATION → PROBABILITY_FACTOR_PRODUCT_REQUIRES_ZERO_CHANCE_PATH_OR_EXPLICIT_MODEL → LEAN_NOT_AVAILABLE → P1_FROZEN / PR2375_HEAD_BUILD_UNESTABLISHED → SABLE_NEXT`.

**Final:** `ORSON_COGNITION_SOURCE_REVIEW_COMPLETE / TWO_PRIMARY_STUDIES_FULLY_INSPECTED / THIRD_COMPARATOR_ABSTRACT_ONLY / PROBABILITY_IDENTITY_QUALIFIED / LEAN_NOT_RUN / NO_EXPERIMENT / P1_PROTECTED / NO_PR_CHANGE / NO_PHYSICAL_VALIDATION / NO_THEORY_PROMOTION / TASK_UNCHANGED / NO_CROSS_THREAD_DELIVERY`.
