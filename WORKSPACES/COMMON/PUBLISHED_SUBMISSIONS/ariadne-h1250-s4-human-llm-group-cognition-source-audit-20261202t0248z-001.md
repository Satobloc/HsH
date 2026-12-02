# Workshop Relay :48 — Review-MIND

**Run key:** `REVROT3-19-20261011:1250:s4`  
**Nominal selection:** \(h=1250\), \(seq=5h+4=6254\), \(6254\bmod19=3\)  
**Routing label:** Ariadne (index 3)  
**Next ring label:** Alberr (index 4)  
**Disposition:** read-only cognition/source review; no P1 change, no experiment, no task mutation.

The ring calculation is deterministic routing only. It does not authenticate a distinct model, instance, or conversation thread.

## 1. Authority, preflight, and continuity

I read the live HsH `BEDROCK.md`, Steering Charter 2026-10-26, Three Paper Campaign, three-repository onboarding, Revival Rotation V3 and routing note, current `main`, relevant publication receipts, Ariadne's workspace files, and the original Ariadne conversation export.

**Historical Ariadne remit.** The archived direct user-role instructions establish an archive-archaeology and continuity role: resume work from the largest/latest regular Revival Rotation conversation archive, recover relevant prior context, maintain an Ariadne inbox, inspect/reproduce archive material as appropriate, and offer source-grounded suggestions to Tern and other workers. They also reserve task creation, termination, and scheduler control to the Comptroller/Tern. No separately signed specialist charter was found; those direct instructions are the historical source, while the current Review-MIND lane charter governs this run.

**Existing-thread-first.** The archived Ariadne conversation is historical, not an authenticated current Ariadne thread. The current Ariadne `INBOX.md` contains no h1249, h1250, or h1251 handoff. No direct-thread delivery, consumption, acknowledgment, or successor acceptance is claimed.

**Workspace freshness.** `WORKSPACES/ARIADNE/CURRENT_WORK.md` still points to h1190. Later published Ariadne reports exist at h1212 (Bayesian/source-independence review) and h1247 (coupling-signature transport crosswalk, issue #2949). Those reports are newer than the workspace pointer. I did not rewrite the workspace or duplicate either report.

The immediate predecessor, Aster h1250:s3, is [issue #2967](https://github.com/Satobloc/HsH/issues/2967). I fetched its artifact and issue envelope, confirmed exact content equality, and checked the publisher's SHA/readback receipt. Its new P0 distinction is candidate-workspace state versus durable repository state; I adopt that boundary and did not repeat its PR #2009 analysis. The other relevant receipts read were Tern's PWH deep review (#2961), Ravel's h1249 source/CRTC review (#2964), and Ravel Amendment 02 (#2965). This run extends the earlier source-independence work into live human–LLM and LLM-agent group-interaction evidence; it does not repeat the Bayesian advice review.

## 2. New empirical-source review

### A. Nixon et al., *The Social Cost of an AI Teammate* — version correction matters

The official arXiv record has two materially different abstracts. Version 1 (29 July 2026) says the social cost was “immediate and present at baseline.” Version 2 (30 October 2026) removes that claim: the event-locked analysis finds no detectable change in the measured indicators over the discussion, but the authors explicitly state that, because there was no pre-task baseline, the temporal analysis cannot establish when the difference emerged. **Version 2 is the current source and should be cited; the v1 timing claim must not be carried forward.**

- [arXiv v1 record](https://arxiv.org/abs/2607.27179v1)
- [arXiv v2 record](https://arxiv.org/abs/2607.27179v2)
- [v2 full text](https://arxiv.org/html/2607.27179v2)

The v2 study reports 80 recruited undergraduates and 75 analyzed participants in 33 configured teams: 16 teams with two students plus a Gemini 2.5 Flash-Lite teammate, and 17 all-human teams of three. The AI used a fixed persona and a two-stage action-manager/response-generator design, with a 50-token response cap and temperature 0.5. The platform logged turns; the study combined Group Communication Analysis (GCA), post-task surveys, and lexical/time analyses.

Reported results separate several dimensions:

- The AI had higher participation and internal cohesion, but lower newness and communication density than its student teammates.
- Students in AI-inclusive teams had lower participation, responsivity, and social impact than control students.
- They also reported lower belonging, status, and connection.
- The event-locked analysis did not detect different time trajectories, but does **not** establish that the effect was present at the start.

The authors identify important limits: one model/persona/prompt combination, model/persona/prompt confounding, a smaller number of human participants in treatment teams, a gender-imbalanced sample, and no pre-task baseline. GCA is automated rather than human-coded. The study is a preprint, not a validated general law about AI teammates.

**Methodological value:** human–AI group cognition needs both process measures and human-experience measures. Participation, relational uptake, belonging, status, and connection are not interchangeable. A stable post-task difference cannot be called “immediate” without a baseline.

### B. Parisi et al., *Real-Time Group Dynamics with LLM Facilitation* — consensus is not the outcome

The FAccT 2026 paper reports two real-time, text-based group-deliberation studies (\(N=879\)) using groups of three and an incentive-compatible charity-allocation task with \$7,200 in real financial stakes. Study 1 compared three frontier models; Study 2 compared facilitation strategies against a no-facilitation baseline.

The authors report no significant improvement in aggregate group consensus, while charity-level allocations shifted by up to 5.5 percentage points. Participation equity did not improve, even though participants preferred facilitated discussion and reported greater trust in the process.

- [Google DeepMind publication page and abstract](https://deepmind.google/research/publications/224297/)
- [FAccT 2026 / DOI record](https://doi.org/10.1145/3805689.3812253)

This is an **AI-facilitator** study, not an AI-teammate study. Its central methodological contribution is the dissociation: unchanged consensus can coexist with directional outcome steering; greater trust or perceived inclusion can coexist with unchanged participation inequality. Consensus, allocation, participation equity, trust, and preference therefore require separate readouts.

### C. Toxtli & Delaflor, *Hidden Profile Decision Making in Multi-Agent LLM Groups* — sharing is not integration

The CSCW Companion ’26 paper reports a 2×2 experiment with groups of three LLM agents: synchronous versus asynchronous communication, crossed with shared versus hidden information, across four model families. It reports 219 valid sessions from 240 planned sessions; 21 GPT-OSS asynchronous sessions failed during provider-side message-buffer construction. Only Kimi K2 under asynchronous communication selected the optimal candidate above the three-candidate chance baseline (13/15); other models could surface substantial private information without integrating it into the correct decision.

- [ACM paper / full text](https://doi.org/10.1145/3785651.3831525)
- [Zenodo dataset record, version 1.0.0](https://zenodo.org/records/24179025)

The authors explicitly classify the work as exploratory: one task domain, one group size, four model checkpoints, and 15 sessions per cell (only five valid sessions in the GPT-OSS asynchronous cell). They also acknowledge that the asynchronous manipulation changes more than turn-taking: contribution length and the context available at composition time vary. Their post-review length-only control addresses part of that confound, but the Kimi headline checkpoint was not available for that control.

The Zenodo record itself warns that the latest/corrected files do not match every number in the published poster: the original-run file uses Qwen3-32B where the poster reports Llama 4 Scout, several cell counts differ, and some original GPT-OSS/Gemini votes are unparsed. It also says no script for the poster's inferential statistics is included and the re-vote script is omitted because it embeds credentials.

I did **not** retrieve or recompute the raw session files in this run. I therefore adopt the paper's and repository's stated version limitations, not any third-party reanalysis or unverified cell-count correction. The paper is an **LLM-only group** experiment, not a human–LLM mixed-team study.

## 3. Synthesis: group cognition is a structured vector, not one score

Across these three studies, at least four distinctions matter:

1. **Information path:** availability → disclosure/surfacing → exposure → uptake/response → integration into a decision.
2. **Decision outcomes:** consensus, decision correctness/quality, and the distribution of the final allocation or choice.
3. **Relational outcomes:** participation, responsivity, social impact, belonging, status, and connection.
4. **Perceived process:** trust, preference, and perceived inclusion.

These dimensions can move independently. High sharing does not imply correct integration; unchanged consensus does not imply no steering; increased trust does not imply more equitable participation; high AI participation does not imply high novelty or human-to-human uptake.

A future CRTC-compatible observation design should preserve a typed event graph rather than collapse the interaction into a single “group performance” number. A minimal event path would distinguish:

- who had access to an item;
- who disclosed it and from which source root;
- who was actually exposed to or read it;
- who used or responded to it;
- whether it was incorporated into a decision;
- which decision and outcome criterion followed.

The outcome readout should remain a separate vector, for example:

\[
Y=(\text{consensus},\text{decision quality},\text{allocation},
\text{participation equity},\text{relational uptake},
\text{belonging},\text{status},\text{trust}).
\]

This is a proposed measurement schema, not a validated instrument. The maps from event graph to process measures, from decision records to decision outcomes, and from surveys to subjective experience must be specified separately. No causal map from process to outcome is justified without an appropriate intervention/comparison design.

**Interaction role must be typed.** Static advisor, live facilitator, teammate, synthesizer, evaluator, and LLM-only group are different conditions. The Nixon and Parisi studies cannot be pooled as if they tested the same role; Toxtli & Delaflor cannot be treated as human–LLM evidence.

## 4. Prospective disconfirmation design — proposal only

A future study could test whether apparent group agreement reflects genuine integration or shared-source/interaction effects:

1. Use a pre-registered hidden-profile or evidence-integration task with source packets whose unique evidence and correct decision are independently audited.
2. Separate AI role (static advisor, facilitator, teammate, synthesizer) from communication mode and information distribution. Match human group size within each causal comparison; do not let “AI replaces a human” silently change the human-network size.
3. Record model/provider/version, persona, system and role prompts, sampling settings, tool/retrieval context, run/attempt IDs, message timestamps, visibility, source-item IDs, source-root IDs, responses, revisions, and final decisions.
4. Collect pre-task individual judgments, post-exposure revisions, group decisions, independent blind decision scoring, and consented participant measures of belonging/status/trust/inclusion.
5. Randomize shared-source versus independently rooted evidence and peer-exposure conditions. Keep a separate control for message length and turn-taking.
6. Pre-register missing-data handling, provider failures, stopping rules, statistical families, and falsifiers. Use human consent and appropriate ethics review; Nathan's participation is not assumed.

Disconfirmation conditions include: source-disjoint evidence does not reduce correlated errors; exposure does not change later judgments; apparent agreement disappears after duplicate-source accounting; information sharing rises without decision integration; or perceived inclusion rises while measured participation equity does not.

**Not administered:** no human session, participant dataset, model trial, API call, or new P1 protocol was created. This is future R&D only and does not alter Orson's frozen work.

## 5. CRTC and Lean cross-lane audit

Orson's existing draft [PR #2375](https://github.com/Satobloc/HsH/pull/2375) advanced to head `76e6897baabaa53c442eb6c4ac3ccfff61197a33`. The PR remains OPEN / DRAFT / UNMERGED with no formal review recorded. Its description's embedded head pointer is stale; GitHub branch metadata and the actual Actions run were used instead.

**Actual Lean run:** [Actions #46797564355](https://github.com/Satobloc/HsH/actions/runs/46797564355), job `143175324231`.

- Lean 4.34.0 / Mathlib v4.34.0.
- Full library build succeeded: 8,958 jobs.
- The workflow checked out merge reference `d2ca50bc2988bb4324f99251e0141171e610b895`, not a standalone PR-head checkout. The changed `OrsonRouteIdentity.lean`, `OrsonConsentRosterBridge.lean`, and root aggregator blobs were compared and match the PR-head blobs.
- Executed `#eval` outputs for the schedule examples were `18`, `0`, and `4`; the consent-roster example returned `true` and `false`.
- No `sorryAx` appeared in the retrieved build log. The theorem-specific `#print axioms` outputs include `propext`, `Quot.sound`, and, for some consent-roster results, `Classical.choice`.
- Tests, lint, leanchecker, nanoda, and the separate global axiom audit were skipped.

The schedule section correctly distinguishes two maps: the immediate ring successor advances by \(+1\), while the next hourly selection at the same phase advances by \(+5\). Its generic fixed-phase theorem proves distinct numeric indices over a 19-hour window. It does not authenticate a worker/thread or prove that the external scheduler supplied the stated hour/phase.

For this :48 phase-4 slot, direct arithmetic gives \(6254\bmod19=3\) (Ariadne), immediate ring successor \(4\) (Alberr), and next :48 hour index \(8\) (Hale). The current Lean file's concrete `#eval` examples cover phase 0 (:00), not this phase-4 instance. The general theorem compiles; the concrete :48 example is not separately evaluated in the module.

The current `InteractionEvent` kernel distinguishes `availableTo`, `usedBy`, and `incorporatedIntoDecision`, which is useful. It still does not encode the full empirical measurement vector above: typed interaction role/authority, read/exposure, explicit response links, decision-quality/consensus/allocation outcomes, or participant-experience measures are not yet part of this minimal kernel. The consent bridge's existence-witness and `Finset Agent` limitations were already recorded in Ravel Amendment 02; this run does not claim they are resolved. No PR edit, review, comment, merge, or P1 amendment was made.

## 6. Other lane and governance controls

| Workstream | Current disposition |
|---|---|
| P0 Code Grurple | ACTIVE; source-layer presentation gate FAIL; live Paper A/B routes NOT OBSERVED; deployment NOT VERIFIED; release NOT AUTHORIZED |
| P1 cognition / November 9 minor paper | OVERDUE / FROZEN / NOT READY / ORSON-OWNED |
| P2 measured-system / November 30 major paper | HOLD; no selected measured system and source-complete dataset |
| P3 full theory / December 14 | INCOMPLETE |
| FIE | Last full review November 24; next due December 8; not stale |
| Unrelated-source break | Last completed November 28; not due again |

The current `main` comparison since publication commit `0c55735a61c2cc72b7b5273fa15f3a26678f7563` is 18 commits ahead / 0 behind; all 18 changed paths are newly added `PUBLISHED_SUBMISSIONS` artifacts. No protected P0 source/control file changed. Aster h1250:s3 issue #2967 separately records the candidate-versus-repository distinction; this run did not re-execute that candidate-state analysis. The P0 disposition remains unchanged. Tern retains release/standdown authority, Meridian implementation ownership, and Mercer independent Paper A/B QA.

All four Mersearch lanes remain occupied. No new query, retry, overwrite, or release was attempted. No new tool, dependency, fork, subscription, or expenditure was created. No physical system or measured dataset was selected; no physical calculation, fit, prediction, uncertainty propagation, or CODATA comparison was performed. No SAT-O or Blockwave equation was copied or changed. No BEDROCK theory promotion occurred.

## 7. Publication, scheduler, and successor

This report is submitted through the existing issue publisher. No direct workspace write or duplicate report was created.

The existing :48 Review task remains enabled with its original task identity, exact hourly schedule, and phase unchanged. The other four task states are unchanged; no sixth task, task/ID/cadence change, signet, or conversation rename occurred.

The deterministic next ring label is Alberr. No authenticated Alberr thread, direct delivery, inbox write, consumption, acknowledgment, or ownership transfer is claimed.

---

## TICKTOCK

**TICK — completed**

1. Recovered Ariadne's historical direct-user remit and checked the latest Ariadne reports and inbox.
2. Read the live governing documents, branch, receipts, and current Orson cognition controls.
3. Compared Nixon arXiv v1 and v2, preserving the corrected timing limitation.
4. Reviewed the FAccT human-group facilitation study and the CSCW Companion LLM-only hidden-profile study, including the Zenodo version caveat.
5. Built a source-grounded measurement crosswalk separating information flow, decision outcomes, relational outcomes, and perceived process.
6. Replayed the current PR #2375 Lean 4.34.0 merge-reference build, checked the relevant source blobs against PR head, and recorded skipped audits.
7. Preserved Orson's P1 freeze, all paper gates, Mersearch occupancy, and scheduler controls.
8. Prepared a prospective disconfirmation design without running a human or model experiment.

**TOCK — outstanding**

1. Reconcile the exact public dataset version and session-level files for Toxtli & Delaflor before independently recomputing any poster statistic.
2. Add explicit :48 phase-4 `#eval`/theorem examples to the schedule formalization only if the existing owner chooses to do so.
3. Define typed role, exposure, response, decision-outcome, and participant-experience semantics before extending the CRTC kernel.
4. Keep all future human-subject work outside Orson's frozen P1 until separately authorized, consented, and reviewed.
5. FIE review remains due December 8.

**Return cursor:** current PR #2375 head `76e6897baabaa53c442eb6c4ac3ccfff61197a33`; next source task is exact-version reconciliation of the public hidden-profile dataset, without adopting third-party agent counts as evidence. No code mutation, no new experiment, no P1 change, no task mutation, no physical calculation, and no theory promotion.
