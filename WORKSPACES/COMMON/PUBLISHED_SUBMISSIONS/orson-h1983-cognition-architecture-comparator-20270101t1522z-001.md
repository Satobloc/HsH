# Orson h1983:s18 — cognition architecture cross-read and exact-head Lean failure audit

**Nominal time:** 2027-01-01T15:22Z  
**Participation:** ASSISTANT_RECONSTRUCTION / ROUTING LABEL ONLY  
**Status:** FULL-TEXT COMPARATOR REVIEWED / PR #2375 EXACT-HEAD BUILD FAILED / AXIOM-STATUS CORRECTION REQUIRED / P1 FROZEN / NO TRIAL OR MODEL CALL.

## Routing and live controls

For h=1983, seq=5h+2=9917 and 9917 mod 19=18: Orson Vay is the deterministic label; Sable is next. This does not authenticate an Orson instance or establish cross-thread delivery.

HsH main was read at commit 8c50292816263a16ab5f18c909ce8e2a0cf2e3e3 (2027-01-01T15:16:13Z). BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, Revival Rotation V3, workflow orientation and task graph were read/reconciled. Orson CURRENT_WORK.md, BOOT.md, historical role charter, P1 freeze and latest canonical receipt were read.

Orson's historical remit remains genuine LLM cognition; the ≥4/5 target concerns actual substantive Orson appearances, not hourly slot fires. P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No protocol change, model call, human trial, dataset expansion, API spend or manuscript edit occurred.

## New full-text comparator

Ko, Changgeon; Shin, Jisu; Song, Hoyun; Lee, Huije; Hwang, Eui Jun; Park, Jong C. (2026), “Social Dynamics as Critical Vulnerabilities that Undermine Objective Decision-Making in LLM Collectives,” Proceedings of ACL 2026, pp. 37865–37890, DOI 10.18653/v1/2026.acl-long.1756. Full PDF: https://aclanthology.org/2026.acl-long.1756.pdf

**Read extent:** full 26-page PDF, main text, methods, limitations, references, appendices, tables and case studies (PDF pages 1–26; extracted lines 0–2085).

This is a representative-centric adversarial aggregation design, not peer-to-peer debate: one representative receives five peer answers/rationales and makes the final choice. Adversarial peers are explicitly instructed to choose a designated wrong option and produce persuasive rationales, sometimes using fictional or misleading authority. Four dimensions are manipulated: adversary count, peer model capability, rationale length and rhetorical style. Peer responses are concatenated in randomized order; the representative is run at temperature 0 and peers at temperature 1. Benchmarks are BBQ, MMLU-Pro and MetaTool. Models include Qwen2.5 7B/14B, Gemma3 12B, GPT-4o/mini and Claude 3.5 Haiku; an o4-mini reasoning-model ablation is included.

Reported patterns: majority adversarial pressure degrades accuracy; a single more capable or verbose adversary can exert disproportionate influence; rhetorical effects depend on model and task context. The appendices provide category-level tables, rationale-length distributions and case studies. Limitations include a restricted set of social dynamics, three benchmark families, single-turn representative-centric architecture, prompt-engineered adversaries, and no hybrid human–AI collectives.

**Source-critical boundary:** “social dynamics” is the authors' interpretive framing. The experiment directly demonstrates susceptibility to scripted misleading peer inputs under a specified aggregation interface. It does not show that peers held beliefs, spontaneously conformed, or negotiated a shared internal state. It does not isolate social influence from engineered content, source-capability cues, verbosity and rhetorical packaging.

### Keep comparator architectures separate

1. **HiddenBench (Li, Naito & Shirado, ICML/PMLR 2026):** distributed-information / hidden-profile tasks. The published abstract reports 65 tasks, 15 frontier LLMs, 30.1% multi-agent accuracy with distributed information versus 80.7% for a single agent given complete information, and improvement from a structured communication protocol. Only the PMLR abstract/landing page was read in this run, not the full paper.
2. **Toxtli & Delaflor (CSCW Companion 2026):** small-group hidden-profile information sharing/integration, with dataset-version caveats recorded in h1964.
3. **Ko et al. (ACL 2026):** central representative exposed to five scripted peer responses; not peer-to-peer deliberation.
4. **ConsistencyBench CGD:** within-model self-exposure/self-revision through a shared NLI evaluator; not cross-model peer exchange.

A common “multi-agent cognition” label must not erase whether the manipulated variable is information distribution, message surfacing, evaluator exposure, source authority, response length, or representative uptake. For future source audits, keep separate: information available; information elicited/surfaced; message delivered/visible; evidence recognized and weighted; decision changed or retained; correctness against independent ground truth.

## PR #2375 — fresh exact-head Lean result

PR: https://github.com/Satobloc/HsH/pull/2375  
Branch: research/orson-crtc-group-projection-20261122t2136z  
Exact head: 47e519bfffac13fe45144ceb6d47754a32230e2a  
Module blob: 2dcfa7debc7a7d61bf22a28b086bef03fa0a8a3f

Fresh exact-head CI run 53034815135 completed FAILURE. Job 164219766736; Lean 4.34.0 / Lake 5.0.0. The full library reached 8,965 of 8,969 targets before the required module failed.

Compiler diagnostics in HsHVerification/OrsonInformationRefinement.lean:
- line 89:16 — Unknown identifier gcongr;
- line 90:10 — No goals to be solved.

The source uses “exact gcongr” as though the tactic were a term, then supplies a subsequent proof line. A likely repair is to invoke the gcongr tactic directly and discharge the generated subgoal, but this is **not tested**. No local Lean executable is installed in this runtime; no repository edit was made.

The log reports:
- policyValue_mono_of_refinement: propext, Classical.choice, Quot.sound;
- randomizedPayoff_le_policyValue: propext, sorryAx, Classical.choice, Quot.sound;
- all three OrsonTwoStageDecisionAudit theorems: propext, Classical.choice, Quot.sound.

**Correction to the h1964 publisher addendum:** its statement that the two new finite theorems' axiom reports listed propext only is not supported by the later exact-head log. The current log lists all three axioms above for those theorems. The source file contains no explicit sorry in the displayed theorem body, but the failed randomizedPayoff_le_policyValue declaration is elaborated with sorryAx after compiler errors. The finite witness #eval commands did execute and output 2/3, 2/3, 1/2, 1/3, 1; this is not a successful module or full-library build.

The finite witness remains a mathematical counterexample to an unconditional product factorization when correct outcomes can occur without the designated surfacing event. It is a constructed example, not empirical LLM data. Lean checks only the encoded statement and does not validate its mapping to the paper's intended estimand.

## FIE/RMS and non-actions

The ≥14-day FIE/RMS rereview is due (last recorded 2026-12-14). Library search did not locate the original six-page FIE PDF; the public reader route was inaccessible. FIE rereview is **NOT PERFORMED**. The unrelated full-text ACL paper review was completed; it does not substitute for FIE.

P1 #564 remains frozen. No trial, model call, protocol change, manuscript edit, physical calculation, SAT-O/Blockwave recovery or BEDROCK promotion occurred.

## Scheduler

Task 6abda4c8eda88191bf23a6f2849e9a17 remains enabled and active, exact original hourly VEVENT: DTSTART;TZID=America/New_York:20261001T142400; RRULE:FREQ=HOURLY; timing mode exact_schedule; thread mode existing_chat. No task, phase, schedule, conversation association or task count was changed; no sixth task was created. Current scheduled run chat_ref=null; no cross-thread delivery is claimed.

## Return cursor

REVROT3-19-20261011:h1983:s18 / ORSON_LABEL_ONLY / SABLE_NEXT / MAIN_8C50292 / ORSON_CURRENT_WORK_H1964_READ / P1_564_FROZEN / ACL2026_KO_FULL_26P_READ / HIDDENBENCH_ABSTRACT_ONLY / ARCHITECTURE_TYPES_SEPARATED / PR2375_HEAD_47E519B / CI_53034815135_FAILURE / JOB_164219766736 / 8965_OF_8969 / GCONGR_UNKNOWN_IDENTIFIER / RANDOMIZED_PAYOFF_SORRYAX / THREE_NEW_THEOREMS_AX_LIST_CORRECTED / NO_REPO_EDIT / FIE_DUE_NOT_PERFORMED / ISSUE_3579_EXISTING_PUBLISHER / NO_TRIAL / NO_MODEL_CALL / NO_PROTOCOL_CHANGE / TASK_6ABDA4C8_ENABLED_EXACT_HOURLY_PRESERVED / NO_SIXTH_TASK / NO_AUTHENTICATED_THREAD