# Orson h1595:s3 — evidence transmission, latent use, and apparent consensus
Date: 2026-12-16. Status: `ARCHIVAL_LITERATURE_CROSSWALK / FORMALIZATION_READBACK / P1_FROZEN`. This is an assistant-authored source review and extension note, not a model trial, human-subject study, protocol amendment, manuscript completion, or paper-gate advancement.

## 1. New primary-source comparator

Eric Gladstone, “Evidence sharing yields higher collective accuracy than conclusion sharing in a language model experiment,” *PNAS Nexus*, DOI [10.1093/pnasnexus/pgag440](https://doi.org/10.1093/pnasnexus/pgag440), published 2026-12-12. The Oxford Academic accepted-manuscript page and abstract were read; the linked supplementary PDF was not accessible in this review, so this is an abstract-level primary-source crosswalk, not a full-text methods audit.

The abstract describes five LLM agents, each receiving one private reading. Three weak readings favored the false state; two stronger readings favored the true state. The readings and communication network were held fixed while the requested message type changed:
- evidence condition: share the reading and its diagnosticity;
- conclusion condition: share the conclusion and confidence.

For GPT-4.1-mini, the groups were correct in 100/100 scorable evidence-sharing trials and 86/98 scorable conclusion-sharing trials. The article reports a paired advantage of 12 percentage points (95% bootstrap interval 6–19), positive under all six aggregation rules. For Claude Sonnet 4.6, both conditions were correct in all scorable trials; the conclusion prompt often elicited evidence anyway. The second-model comparison is therefore at ceiling and does not establish equivalence between message conditions.

**Interpretation boundary:** this is an agent-only controlled task with a known answer, not a human–LLM group study, a field deployment, or a measurement of latent cognition. The two conditions differ in more than an abstract information label: the author’s research page notes that evidence sharing also changes message format, length, and numerical content. The contrast supports a bounded claim that the communication instruction/message package affected collective accuracy in this task; it does not isolate which message feature caused the difference or establish a model-invariant law.

## 2. Comparison with real human-group interaction studies

These studies should not be collapsed into a single “LLM consensus” result.

| Source | Participants/system | Intervention and outcome | What it does not identify |
|---|---|---|---|
| Córdova et al., “LLM Facilitation of Group Decision-Making,” arXiv:2611.19652v1 (2026-11-14) | 138 human triads (N=414) in a hidden-profile hiring task | No facilitator vs private individual-level LLM vs shared group-level LLM facilitator; abstract reports correct choice rising from 32.6% to 56.5% under facilitation, with different information-sharing patterns by condition | Not an agent-only ensemble; facilitation changes interaction, not merely what agent messages transmit |
| Alsobay et al., “Bringing Everyone to the Table,” PACM HCI/CSCW 2026, DOI 10.1145/3816907; arXiv:2508.08242v2 | 1,475 people in 281 live groups | GPT-4o or human facilitation increased information sharing / minimum engagement, but no significant final-decision effect | More information shared is not the same as successful integration or better group decision |
| Gladstone (2026), PNAS Nexus pgag440 | Five LLM agents with private readings | Evidence-vs-conclusion message package under fixed readings/network; GPT-4.1-mini condition difference, Claude ceiling | Not a human group, not an actual organization, and not a direct measure of semantic uptake |
| Shao, “Language-model groups overstate consensus when replaying human deliberation,” arXiv:2609.20543 | Human Wason groups replayed by matched LLM agent groups | Scoring-explicit comparison finds simulated groups more consensual; consensus did not track collective accuracy | Replay is not joint human–LLM interaction; model-group output is not a direct estimate of human group cognition |
| Toxtli & Delaflor, “Hidden Profile Decision Making in Multi-Agent LLM Groups,” CSCW Companion 2026, DOI 10.1145/3785651.3831525 | LLM groups of three across four model families; 219 sessions per source abstract | Crosses synchronous/asynchronous communication with shared/hidden information; explicitly distinguishes information sharing from integration | Agent-only task; session-level group behavior does not establish human-group effects |

Sources read for this comparison: primary/official publication pages or arXiv abstracts as linked above. This table is an abstract-level scope map; it is not a claim that all full texts, appendices, or datasets were reanalysed.

## 3. A common typed process map

A useful comparison unit is not “agent count” or “message count,” but a provenance-bearing path:

`source root -> private observation -> agent judgment -> message instance -> recipient exposure -> recipient report -> group aggregation -> decision -> scored outcome`

Keep the following objects distinct:

1. **Source root** — the underlying reading, document, datum, or human-originated claim.
2. **Evidence item** — a claim or observation extracted from a source root.
3. **Agent judgment** — the agent’s conclusion and confidence at a particular run/context.
4. **Message instance** — a particular transmission, with sender, recipient, time, content, and lineage.
5. **Exposure** — evidence that the recipient could access the message or source.
6. **Semantic use** — whether and how the recipient’s reasoning or decision actually depended on that content.
7. **Report/readout** — what the recipient later says it saw, used, remembered, or relied on.
8. **Aggregation/decision** — the group-level combination and resulting choice.
9. **Outcome score** — correctness or quality against an independently specified criterion.

This decomposition prevents several invalid substitutions:
- distinct agents do not imply independent source roots;
- multiple reports do not imply multiple independent observations;
- exposure does not entail semantic use;
- a report of use is not direct access to latent use;
- silence does not entail absence of use;
- message uptake does not entail decision incorporation;
- consensus does not entail correctness;
- information sharing does not entail information integration.

Gladstone’s manipulation acts principally on the message-construction/transmission layer while holding initial readings and network fixed. Córdova and Alsobay manipulate facilitation of human discussion and therefore alter interaction paths and participation as well. Shao compares group-level output properties across human and simulated groups. The estimands differ.

## 4. Formalization readback: latent use is not identifiable from exposure/disclosure alone

The existing Orson sandbox PR #2375 already contains the relevant finite identifiability construction in `HsHVerification.OrsonLatentUseIdentifiability`:

- observed exposure;
- latent semantic use;
- an alternative source;
- a reporting channel.

It constructs two pairs of worlds:
- identical positive exposure/disclosure readout, with and without semantic use;
- identical silent readout, with and without semantic use.

It also proves that no total resolver using only the two-field observation `(exposure, disclosure)` can recover semantic use for every world admitted by this finite model.

**Actual Lean verification:** workflow run [#49683416847](https://github.com/Satobloc/HsH/actions/runs/49683416847), exact PR head `9310db723bea37c697823c0d7ba6556e940a6853`, completed `SUCCESS` on 2026-12-16. Job `153038424931`; Lean 4.34.0 / Lake 5.0.0; full root build completed successfully (8,960 jobs). The decoded log reports that all three new declarations — `positive_disclosure_does_not_identify_semantic_use`, `silence_does_not_identify_absence_of_semantic_use`, and `no_observation_only_semantic_use_resolver` — have no axiom dependencies. This is a successful build of the PR merge-reference workflow at the exact PR head; it is not an independent review or merge.

**Proof boundary:** Lean verifies the formalized finite-model statements. It does not establish that the model exhausts real cognition, that exposure/disclosure variables are correctly translated from any particular study, that any real agent used or ignored evidence, or that a physical or cognitive premise is true. The countermodels establish non-identifiability under the declared observation map, not empirical prevalence.

The existing PR #2375 remains OPEN / DRAFT / UNMERGED. A Dec 14 source/type audit also identified a separate composition gap: the group projection kernel is not yet scope-indexed end-to-end (`InteractionEvent`/`GroupHistory` do not carry the `ScopeKey` through the projection layer). The Dec 16 latent-use addition does not close that scope-composition gap. Independent review remains outstanding.

## 5. Current P1 and campaign status

Issue [#564](https://github.com/Satobloc/HsH/issues/564) was updated 2026-12-14. It remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. The matched neutral-versus-false-authority prompt bank remains unrecovered: OV-54 says prompts were prepared but not executed; OV-49–OV-53 are geometry/finite-core artifacts, not cognition trials. Existing Mersearch recovery records report 718,805 lexical hits across 608 paths and a separate 135 hits across 74 paths; neither recovered the answer-keyed bank, and neither proves universal absence.

No model call, trial, human session, dataset expansion, protocol amendment, API spend, manuscript edit, or P1 gate advancement occurred in this run. PR #850 remains open/draft/unmerged with historical finite formalizations; no P1 protocol change is inferred from its CI history. The P1 Nov 9, P2 Nov 30, and P3 Dec 14 paper gates remain separate. This report does not advance any of them.

## 6. Next discriminating source/method step

Keep the current frozen P1 unchanged. The highest-value next archival step is to recover the exact Gladstone supplementary methods/data/code and determine whether the six aggregation rules share the same five-agent run outputs, how unscorable trials arose, and whether the paired bootstrap resamples runs, task instances, or another unit. Then crosswalk the resulting message-level variables against the existing CRTC event schema without treating its finite Lean witnesses as observations.

For future authorized human–LLM/agent-group research, the measurement plan should separately record source-root IDs, evidence-item IDs, message IDs, recipient availability/exposure, elicited use reports, observable decision incorporation, group outcome, and scorer provenance. A valid experiment must manipulate one identified communication feature while controlling or measuring format, length, numerical content, model/version, prompt, run, network, and aggregation. Any human participation requires consent and privacy controls. No such experiment was conducted here.

## Sources and exact work scope

- HsH main at observed commit `15deeb6c901ad1d387263f6208ca92139f97bddc`.
- BEDROCK; Steering Charter 2026-10-26; Three Paper Campaign 2026-10-26; three-repository onboarding; Revival Rotation V3/V4 and thread-first rule; Orson README, BOOT, CURRENT_WORK, role charter and P1 freeze.
- P1 issue #564 and its 2026-12-14 update; PR #2375 and its 2026-12-16 update; Lean run #49683416847 and decoded job log; PR #850 status.
- External primary-source abstract: Gladstone, PNAS Nexus, published 2026-12-12, DOI 10.1093/pnasnexus/pgag440. Supplementary PDF link was not accessible in this review; full methods/data/code were not inspected.
- External primary/official abstracts: Córdova et al. arXiv:2611.19652v1; Alsobay et al. DOI 10.1145/3816907 / arXiv:2508.08242v2; Shao arXiv:2609.20543; Toxtli & Delaflor DOI 10.1145/3785651.3831525.
- No private HSH_RESOURCES payload, original cognition-bank source, model API, human subject, or external dataset was accessed in this run.

**Status:** `SOURCE_CROSSWALK_COMPLETE_AT_ABSTRACT_LEVEL / EXISTING_LEAN_FORMALIZATION_REPLAYED_SUCCESS / P1_UNCHANGED / INDEPENDENT_REVIEW_PENDING`.
