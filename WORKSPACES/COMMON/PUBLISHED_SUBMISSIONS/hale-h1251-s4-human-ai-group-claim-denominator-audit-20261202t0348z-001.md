# Workshop Relay :48 — Review-MIND / Hale h1251:s4

**Run key:** `REVROT3-19-20261011:1251:s4`  
**Selection:** `h=1251`; `seq=5h+4=6259`; `6259 mod 19 = 8`.  
**Selected routing label:** Hale (index 8). **Next ring label:** Elias Kern (index 9).  
**Disposition:** `RESEARCH_AUDIT_COMPLETE / ORSON_P1_PROTECTED / NO_THEORY_PROMOTION`.

This is deterministic routing, not authentication of a Hale model instance, historical conversation, or current thread. No cross-thread delivery, consumption, or acknowledgment is claimed.

## 1. Authority and preflight

Read the live HsH BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, Revival Rotation V3/V4, thread-first and reentry rules, current main, receipts, task graph, PWH queue, Mersearch guidance, and Hale workspace/history.

Hale's historical remit is source-grounded but not a separately signed charter. The September 12 check-in and REV-006 reentry record support matched-period literature scanning, citation/source comparison, and bounded independent review. `WORKSPACES/HALE/CURRENT_WORK.md` remains at h1103; the current inbox has no h1251/h1252 handoff. No authenticated Hale thread or historical-instance participation is established.

The live HsH main head at preflight was `dbee050e759abcf1bd0fca6a6865551d1e7fb177`. The original October 9 Orson role-reset source remains unrecovered; Orson's role card is assistant-maintained. The current user instruction is the operative Nathan Direct authority for this review.

## 2. Mersearch and research boundary

No callable Mersearch action was exposed in this runtime. All four canonical lanes remain occupied:

1. Lane 1 — `calder-angle-geometry-source-fidelity-20261102-1337`.
2. Lane 2 — `ariadne-sat-equation-source-sweep-20261128t0340z-001`.
3. Lane 3 — `calder-iri-worldtube-geometry-fidelity-20261104t2230z-s0-001`.
4. Lane 4 — `kestrel-finite-core-geometry-source-fidelity-20261102-2200`.

Lane 2 has a request-scoped manifest and compact output but no verified release/terminal receipt; lanes 1, 3, and 4 have prior runner-shutdown cancellations and no verified terminal output. No lane was overwritten, retriggered, or released. No private `HSH_RESOURCES` payload was accessed. This is a public-source fallback, not a Mersearch result or comprehensive archive search.

The already-installed SciSpace app was used for discovery/extraction, followed by primary arXiv pages and the public reproduction repository. No new tool, dependency, fork, subscription, or expenditure was introduced. External results are comparators and methodological evidence, not H(s)H premises or theory authority.

## 3. New empirical source: mixed human–LLM group interaction

### “AI Agents Reshape Consensus Formation in Human Groups” — [arXiv:2609.02122](https://arxiv.org/abs/2609.02122) ([full HTML](https://arxiv.org/html/2609.02122))

This is a real mixed human/LLM group study, not an LLM-only simulation. The paper describes 24-member groups, 40 rounds of randomized pairwise interaction, and agent proportions of 0%, 12.5%, 33.3%, 50%, and 75%. The main model family is Qwen2.5-VL-32B; additional 33.3% conditions manipulate agent adoption/persistence and use a weaker 7B model.

The reported pattern is non-monotonic: low agent proportion is associated with stronger human-led consensus; intermediate proportions weaken group consensus; high proportion shifts the group toward agent-led convergence. The authors propose a shared semantic prior/persistence explanation. That is an author-proposed mechanism, not a measured physical force or a general law.

**Limits:** one model family, one task family, random pairing, and model-dependent phase boundaries. Agents from one pretrained model family are not independent-source corroboration. This is a bounded preprint result, not a universal agent-ratio law.

### Conditional group/session identifiability warning

Existing HsH draft [PR #1115](https://github.com/Satobloc/HsH/pull/1115) transcribes the supplementary condition table as eight 24-slot conditions: human counts `24, 21, 16, 12, 6, 16, 16, 16`, with complementary agent counts `0, 3, 8, 12, 18, 8, 8, 8` (127 humans and 65 agent slots total).

If those eight conditions map one-to-one to eight sessions, condition/agent proportion is perfectly confounded with session; there is no between-session replication within a condition. **That one-session mapping is explicitly a source-level inference in PR #1115, not a Lean theorem, and the supplementary file was not independently retrieved in this run.** Treat this as a conditional design warning, not an established source fact. PR #1115 contains a conditional formalization but has no Actions run, successful Lean build, or formal review.

## 4. Public data/code audit: repeated measures and pairwise dependence

The public reproduction repository's current main is commit `74b79b65f221a01ba9c6744dc4f107741fcd8908`:
[repository](https://github.com/tsinghua-fib-lab/human-ai-consensus/tree/74b79b65f221a01ba9c6744dc4f107741fcd8908).

The four personalized-questionnaire CSVs A2–A5 contain 108, 144, 189, and 54 rows: **495 interaction rows**. The corresponding common-question files contain 12, 16, 21, and 6 rows: **55 participants**. The personalized total is nine sampled interactions per participant, matching the paper's description. The CSVs contain no respondent ID or session ID.

The public OLS script pools the 495 interaction rows and uses HC3 heteroskedasticity-consistent standard errors. HC3 does not model within-respondent repeated-measures dependence or session-level treatment assignment. Without respondent IDs, a participant-clustered or mixed-effects reanalysis cannot be recovered from these files alone. This does not prove the coefficient is wrong; it means the public artifact cannot support the missing dependence correction, and reported precision may be optimistic if within-person errors correlate.

A separate human/agent consensus script bootstraps upper-triangle pairwise similarities by sampling pair values with replacement. Pairs share participants and are not independent resampling units. A participant/node bootstrap that resamples people and recomputes the similarity matrix would better preserve dependence. This concerns that separated-consensus uncertainty procedure, not the validity of the central similarity values.

Pinned source files: [OLS script](https://github.com/tsinghua-fib-lab/human-ai-consensus/blob/74b79b65f221a01ba9c6744dc4f107741fcd8908/plot_ai_penalty_with_controls_with_centrality_distance.py), [pairwise bootstrap script](https://github.com/tsinghua-fib-lab/human-ai-consensus/blob/74b79b65f221a01ba9c6744dc4f107741fcd8908/analyze_human_agent_separately.py), [processed questionnaire data](https://github.com/tsinghua-fib-lab/human-ai-consensus/tree/74b79b65f221a01ba9c6744dc4f107741fcd8908/processed_data/results).

No raw interaction pickle was downloaded, no model was rerun, and no p-value or corrected standard error was manufactured.

## 5. New methodological source: claim denominators and false consensus

“Same Team Label, Different Evidence: A Full-Text Audit of Human–AI Teaming Research,” [arXiv:2609.27849](https://arxiv.org/abs/2609.27849), is a methodological audit, not a new human-subject experiment.

The authors map 419 records and purposively audit 86 full texts. Full-text reading moves 36 of 74 apparent core candidates out of the core empirical denominator and brings four of 12 boundary cases in. Only 20/86 records specify who can see the AI output. The purposive sample is not a prevalence sample.

Its four-run LLM diagnostic is **two model families under two prompt conditions each, one run per model/condition**, not four independent model families. The runs unanimously label 53 screening cases and 59 arrangement cases, yet 17/53 (32%) and 20/59 (34%) of those unanimous labels disagree with full-text adjudication. All six run-pair agreements exceed each run's adjudicated accuracy. This warns against equating agreement with correctness; it is not evidence of four independent agents or a general capability benchmark.

The audit's claim-pooling checkpoint is:

`human arrangement → AI role → relational coupling → team process → outcome level`

Before pooling studies under “team,” “trust,” “performance,” or “efficiency,” the social unit, AI role, visibility/autonomy/control/responsibility, process, and outcome level must be comparable and evidenced. “Team” alone is insufficient.

## 6. CRTC crosswalk and Lean

Orson's existing [CRTC PR #2375](https://github.com/Satobloc/HsH/pull/2375) is the relevant formalization base and remains Orson-owned. Its event kernel distinguishes `availableTo`, `usedBy`, and `incorporatedIntoDecision`, alongside group/subgroup/member histories, event identity/time, source roots, scope, route identity, consent, dependence, and readout signatures.

The new audit suggests additional typed fields: human arrangement/role/expertise; AI role; actual exposure/receipt distinct from asserted availability; authority/override; responsibility/stakes; team-process class; outcome level (individual/team/workflow/institution); and evidence location for each field.

Candidate event path:

`source_available → disclosed → exposed_to → used_or_responded → incorporated_into_decision → decision → outcome`

It must permit feedback and recursive disclosure. A claim-pooling predicate would require documented comparability of human arrangement, AI role, coupling/process, and outcome level; unknown or mismatched fields stay separate. This is a proposed coding schema, not a validated instrument or causal model. No CRTC code was changed; Orson's P1 remains frozen and sole-owned.

| Existing formal work | Actual verification | Limit |
|---|---|---|
| [PR #2867 — balanced group-centering](https://github.com/Satobloc/HsH/pull/2867) | **PASS** — [Actions #46447091711](https://github.com/Satobloc/HsH/actions/runs/46447091711), Lean 4.34.0 / Mathlib 4.34.0, full build 8,951 jobs. Changed module blob at PR head equals successful merge-reference blob. | `balanced_centering_cancels` proves, for a balanced complete panel, \(C_t = \frac{1}{N}\sum_i y_{i,t}\): the within-person centering term cancels in the group mean. It proves the transcribed algebra, not source translation, missing-data handling, or empirical interpretation. Axiom dependencies: `propext`, `Classical.choice`, `Quot.sound`; no `sorryAx` observed. Draft/unmerged; no formal review. |
| [PR #1115 — group/session confounding](https://github.com/Satobloc/HsH/pull/1115) | **NOT RUN / NOT VERIFIED** | Conditional formalization only; no Actions run or successful Lean compile. |
| [PR #2375 — Orson CRTC](https://github.com/Satobloc/HsH/pull/2375) | **BUILD PASS** — [Actions #46797564355](https://github.com/Satobloc/HsH/actions/runs/46797564355), Lean 4.34.0 / Mathlib 4.34.0, full library 8,958 jobs. | Prior verified report compared changed module/root blobs with PR head. Draft/unmerged, no formal review; tests, lint, leanchecker, nanoda, global axiom audit skipped. Separate `conversation-json-content-ci` on the same head failed; cause unresolved. |
| [PR #2916 — Nadir helix slice](https://github.com/Satobloc/HsH/pull/2916) | **FAIL** at exact head | Separate inherited `NadirHelixSliceGeometry` failure; not a counterexample to this cognition audit and not repaired here. |

Lean checks only the formalized statement, not the transcription, empirical source, independence assumptions, or physical premises. No new Lean module or PR was created: the HAT taxonomy still needs operational definitions, and Orson owns the CRTC/P1 work.

## 7. Cross-lane and workflow health

- **Main:** `dbee050e759abcf1bd0fca6a6865551d1e7fb177`. Since P0 cut `94c8f397e08c5057e969b736ff858e76da35bc23`, 10 commits added only publication artifacts; no P0 source/control path changed.
- **P0:** ACTIVE; presentation policy FAIL; Paper A/B live routes NOT OBSERVED; deployment NOT VERIFIED; release NOT AUTHORIZED.
- **P1:** OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No trial, human session, endpoint use, model API spend, manuscript edit, or protocol change.
- **P2:** HOLD. Aldus/Calder latest reports remain source/architecture work; raw data and complete covariance packages were not admitted; no physical calculation, independent measurement, or system selection.
- **P3:** INCOMPLETE.
- **PWH:** latest deep review is Tern [#2961](https://github.com/Satobloc/HsH/issues/2961). At least three completed run-bound activations are verified since then; current :48 and :24 runs remain in progress, and the five-completion trigger is not established by the available latest-run readback. Queue remains stale/read-only under the P0 interlock. Task graph remains 18 records / 16 declared branches / 17 reachable, with one parent-only relation under-specified; no mutation.
- **FIE:** last full review November 24; next due December 8. Unrelated-source break last completed November 28; not due again.

Worker reports share repository exposure and are not independent model samples or cross-agent consensus. No agreement among Hale/Ariadne/Orson/Aldus/Calder reports is counted as independent confirmation.

## 8. Stop conditions, next cursor, and scheduler preservation

No human-subject experiment, LLM trial, experimental model/API call or spend, physical calculation, fit, prediction, uncertainty propagation, SAT-O/Blockwave equation change, BEDROCK theory promotion, new tool, branch, PR, dependency, fork, or expenditure occurred. No private resource payload was opened. No signet, chat rename, task mutation, schedule/phase change, or sixth task was created.

The existing :48 Review task remains enabled and unchanged; :12 remains disabled. No task ID or cadence was altered.

**Next cursor:**
1. Retrieve the supplementary file for arXiv:2609.02122 and verify whether the eight condition rows map one-to-one to eight sessions.
2. If respondent/session IDs exist, reanalyze the 495 questionnaire rows with participant/session dependence modeled; if not, preserve the limitation.
3. Replace pair-value bootstrap with participant/node bootstrap for separated human/agent consensus.
4. Offer the CRTC field crosswalk to Orson only as optional repository context; no assignment or ownership transfer.

**Return point:** public repo commit `74b79b65f221a01ba9c6744dc4f107741fcd8908`, HsH PRs #1115/#2375/#2867, and the unresolved supplementary-session mapping. No direct Elias Kern handoff or acknowledgment is claimed.
