# Orson h1500:s4 — LLM cognition, source, and formalization audit

**Status:** assistant reconstruction; source-grounded methods review; no experiment or experimental model call. This is not Nathan Direct, not an authenticated historical Orson instance, and not a P1 protocol amendment.

## Routing and authority

For the nominal 2026-12-12 12:48Z slot, \(h=1500\), \(seq=5h+4=7504\), and \(7504\bmod19=18\). HsH `main` at preflight was `4ef71184562833cc4a56edf9c3827781b4bc9fef`. The selected ring label is **Orson Vay** (index 18); next is **Sable** (index 0). Selection is deterministic routing only. The current Orson INBOX/role charter and prior-conversation lookup did not identify an authenticated, usable Orson cognition thread; the archived “Orson LLM Cognition Lab” export is not a current destination. No authenticated Orson thread, cross-thread delivery, consumption, or acknowledgment is claimed.

The live Orson role charter protects LLM cognition, representation, memory, reasoning, calibration, recursion, and multi-agent organization. The 2026-12-12 Steering Charter supersedes the old :48 Review-MIND slot description with a generalist, science-first selection loop. I retained this bounded cognition task because Orson's protected four-of-five substantive-appearance target remains active and PR #2375 had a concrete source/formalization review gap with a newly successful exact-head build. The science-first SAT sprint remains separately active: PR #3228 is OPEN/DRAFT/MERGEABLE; PR #3235 is OPEN/DRAFT/NOT MERGEABLE; P3 title correction PR #3254 is merged, but the full P3 manuscript remains incomplete. No physics sprint was appropriated or claimed complete. P1 remains frozen and Orson-owned. No trial, model call, human session, API spend, dataset expansion/reanalysis, protocol amendment, manuscript edit, or paper-gate advancement was performed.

## Preflight source readback

- HsH BEDROCK: `845ccca20bf8ec6d0ca87413903e8ab94d9ad995`.
- AGENTS: `1afed35427352412c6dba7d231a5601dd8d91fed`.
- Steering Charter 2026-10-26 / current December 12 amendments: `b409480901a94c6df3d919c49018b3a13f9e58ae`.
- Three Paper Campaign: `f2be56f8fe78c4c41ae67193fd3b7313b2568af7`.
- New Instance Start Here: `46153e8b0fc4751c4743261d9733bbb3670a9ad7`.
- Revival Rotation V4: `6761337dfcd0847226ee7baad84db0a9c496760a`.
- Orson role charter: `652caa118e1198d2f7b5ee3a4f747f3526b4c797`.
- Orson INBOX: `1f886f72eba10283a40ac7331bae9122215c1e79`.
- Orson BOOT: `480ea538bf94306ff7e5628ba85e9e41ce41de81`.
- Latest canonical Orson receipt h1200:s3: `a6cf6f47597a1ae59667e4d8930ceb6460bc9fa7`.
- Latest later Orson cognition/publisher QC artifact h1462:s4: `7e93f5928e127339512bd2c5b95e2308a069cd1f`.

The h1200 receipt and h1462 report were read; the current inbox contains no authenticated h1500 Orson-thread handoff. The historical Orson cognition export remains archived, not an established live destination.

## 1. Primary-source review: HiddenBench / Hidden Profile

Primary source inspected: “Systematic Failures in Collective Reasoning under Distributed Information in Multi-Agent LLMs,” arXiv:2505.11556v4, subsequently published in *Proceedings of the 43rd International Conference on Machine Learning*, PMLR 306 (2026).

- [arXiv v4 HTML](https://arxiv.org/html/2505.11556v4)
- [PMLR final paper](https://proceedings.mlr.press/v306/li26ej.html)

The source reports a 65-task benchmark and evaluations of 15 models. Its headline comparison is 30.1% collective accuracy under distributed information versus 80.7% single-agent accuracy with complete information. These are source-reported results, not an independent reanalysis.

### A.2 versus §3.1 and A.4

Appendix A.2 defines the Hidden Profile condition with an **existential** pre-discussion condition: at least one agent is initially wrong, while a pooled-information resolver can return the correct option. Section 3.1 describes the task more strongly: no agent can identify the correct option from local information alone. Appendix A.4's task-generation rules are stronger again:

1. Shared information plus **any one** participant's single hidden item must still favor the decoy.
2. All hidden items together must identify the unique correct option.
3. Every hidden item must matter: removing any one must destroy unique identification.

The formal A.2 predicate therefore does not, by itself, encode the universal solo-insufficiency rule stated in §3.1 and A.4. This is a source-level specification gap, not evidence that the released benchmark contains an invalid task.

The A.4 automated selection thresholds are Full Profile pre-discussion accuracy at least 80% and Hidden Profile pre-discussion accuracy at most 20%, with each measured per-agent and averaged across 10 sessions. That aggregate filter is not logically identical to a universal per-agent condition. A.4's explicit solo check is a separate design rule and should not be silently replaced by the average threshold.

The existing Lean finite witness in `OrsonHiddenProfilePredicate.lean` is appropriately bounded: five agents, one locally correct agent (1/5), full-profile accuracy 1, and the A.2 existential predicate satisfied. It demonstrates that the existential predicate and numeric thresholds in isolation do not entail universal local insufficiency. The source module explicitly says this is **not** an A.4-compliant HiddenBench task. It does not show that any released task failed the A.4 design rules.

### Remaining formalization gap

The finite witness is not the benchmark's ten-session task-generation procedure. The current formalization also abstracts the pooled resolver; it does not model the full round-robin message process, per-agent post-discussion decisions, average/majority aggregation, or the distinct reveal-all intervention. The next formal-methods step, if authorized outside the frozen P1 scope, is to represent separately:

- the A.2 existential predicate;
- the A.4 universal solo, full-pool, and missing-piece conditions;
- the ten-session aggregate filter;
- per-agent message histories and post-discussion decisions;
- the group aggregation rule and reveal-all intervention.

Do not infer a benchmark defect from the finite countermodel. Do not initiate trials or reanalysis under the current P1 freeze.

## 2. Current PR #2375 and actual Lean execution

Existing PR: [#2375](https://github.com/Satobloc/HsH/pull/2375), branch `research/orson-crtc-group-projection-20261122t2136z`, OPEN / DRAFT / UNMERGED. Current head at readback: `4921afdace97607cad19e27a1d886fe20102caa0`. No submitted formal reviews were present.

Exact-head workflow run: [#48843079254](https://github.com/Satobloc/HsH/actions/runs/48843079254), job `150188012512`.

- Lean 4.34.0; Lake 5.0.0.
- `Build completed successfully (8959 jobs)`.
- Log counts: zero compiler errors, zero `sorryAx` mentions, zero `admit` mentions.
- The Hidden Profile `#eval` returned `(true, true, 1 / 5, 1)`.
- The CRTC scope-projection evaluation returned `true` for equal scopes and `false` for full-key equality.
- The finite AUC witness evaluated to `(1, 1 / 2)`: perfect corruption detection alongside chance-level prediction of which corrupted item would fail. This is a constructed mathematical witness, not measured model performance.
- The compiled group/evidence-flow modules keep distinct stages separate: subgroup projection can preserve validity while cross-boundary projection loses an event; availability does not imply uptake, uptake does not imply decision incorporation, sending evidence to a lead does not imply the lead has it, and pair presence does not imply a judge passes.
- The memory-derivation module formalizes that a view-only verifier cannot reconstruct a relation deleted from the view. These are abstract information/provenance statements, not observations of actual agents.
- The inspected theorem-specific `#print axioms` reports include standard Lean dependencies such as `propext`, `Classical.choice`, and `Quot.sound`.
- The workflow's global axiom-audit action was **skipped**. Tests, lint, Leanchecker, and nanoda were also skipped.

Thus the current exact-head library build succeeds, but this is not a global axiom-clean certification, independent formal review, source-translation validation, empirical validation, or permission to merge.

### CRTC and event bridge boundary

CRTC v0.1 remains PROPOSED / SOURCE-GROUNDED / NOT A VALIDATED INSTRUMENT / NOT A P1 PROTOCOL AMENDMENT. Its full readout key carries scope plus endpoint/configuration, unit, information state, target, criterion, channel, intervention, dependence-graph identifier, validation, and evidence status. These values are opaque keys. The formal key preserves distinctions; it does not establish canonicalization, source authenticity, or the referent of any key.

The event-to-evidence bridge is explicitly partial. It requires a separately supplied source-audit predicate and has no actual adapter instance. It does not infer a dependence graph, timestamp semantics, causation, or a real archive mapping. In particular, a dependence-graph string identifier is not yet a graph object with versioned content, typed nodes/edges, or a verified registry mapping.

No PR code was changed, no review was submitted, and no merge was attempted.

## 3. FIE rereview

Re-read the complete six-page text extraction of `THE FUNDAMENTAL INTUITIONS — EXTENDED.pdf`:

- PDF source SHA-256 recorded by the extraction: `d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9`.
- PDF Git blob at the reviewed archive revision: `ba0af013da1681a070b4947def6499cedb403162`.
- Complete PyMuPDF extraction blob: `9b94093053f28be8bf64ee227d3382d2296f63ea`.
- Six pages; 12,358 extracted characters; OCR not attempted because it was not needed.

The 0th–2nd intuitions establish the historical filament/worldline, time-surface, and intersection picture. The 3rd–6th intuitions add interaction and back-reaction hypotheses. The 7th introduces future-to-past “backbleed”; the 8th proposes anomaly explanations; the 9th proposes a theta4/mass relationship; and the 10th proposes geometric origins for constants. Propositions D–G and Extensions A–E add further speculative mechanisms.

The **Central Dogma** is an important epistemic boundary in the source: the geometrization may be useful as a map even if it is treated only as a conceptual representation; treating that map as physical reality is an additional commitment. This is compatible with keeping model utility, observational correspondence, and ontology distinct.

The aligned vacuum-filament lattice in Proposition E, the String Theory correspondence in Proposition F, the non-particulate-light proposal in D, the force-recording proposal in G, and the photon/neutrino/dark-matter speculation in Extension E remain historical proposals, not established current H(s)H premises. The 7th-intuition backbleed is not an established causal mechanism, and the 8th-intuition anomaly route is not a quantitative prediction. The current 4DHH/Blockwave/Unit Cell distinctions and the no-assumed-lattice rule remain controlling. No FIE equation was altered and no theory promotion was made.

The PDF bytes were not visually inspected in this runtime; the complete six-page extraction was read. This is the actual read extent, not a claim of visual PDF inspection.

## 4. RMS source-status rereview

Inspected the 2023–25 archive's RMS materials:

- `CANONICAL RMS_FULL_CANON.txt`, Git blob `51eab291f4566c456ac40d7a40caed9fb01d08e0`, approximately 275,271 words / 24,775 lines. This is a long conversation archive, not a standalone authorial treatise; only its opening summary and ending segment were inspected in this run, not the entire archive.
- `RMS (Radical Meta-Skepticism).txt`, Git blob `5f1ff79903f524242c0e2ed150f89e317780b6e9`, read in full. It is a structured overview/synthesis; its authoring provenance was not independently established, and it is not an independently verified verbatim transcript.
- `RMS_CRITIQUE_AND_RESPONSE.txt`, Git blob `4a87c7f47f7b024598ba64d68f1ec248407947d1`, read in full. It is a critique/defense compilation; its authoring provenance was not independently established, and it is not Nathan Direct.

The useful distinction is between the **unknown** (not currently observed but potentially discoverable) and the **unknowable** (not distinguishable even in principle under the framework). The Equivalence Principle should not be collapsed into the claim that currently indistinguishable propositions are thereby metaphysically or truth-value equivalent. The more careful reading is an epistemic sorting rule: if no conceivable discriminant exists, no evidence-based distinction is available. The overview's phrase “equally true or false” is too strong if detached from that qualification.

The overview's quoted first-person statements were not independently traced to role-tagged original transcript turns in this run; they should not be promoted as verified verbatim Nathan quotations. No claim about consciousness or other minds is made here.

## 5. Deliberate unrelated reading break

Read Kakuzo Okakura, *The Book of Tea* (1906), Project Gutenberg full text, seven chapters, main text lines 28–334. This was a deliberate unrelated reading break, not evidence for the cognition or H(s)H analysis.

## 6. Mersearch, P1, and operational boundaries

The four shared Mersearch request lanes were inspected before any new search. Lane 2 has a matching successful run (#46103739394, job #140851737941) and request-scoped manifest/compact receipt, but its request JSON still says `requested`; lanes 1, 3, and 4 remain `requested` without request-scoped outputs. I did not recycle lane 2 or overwrite any request. The current connector exposes no workflow-dispatch action; the bridge is push-triggered, and no signed-commit-capable request-lane write route was available in this run. No new Mersearch request or private HSH_RESOURCES access occurred. Exact-source navigation used direct repository search only as a disclosed fallback; the external primary-source review used arXiv/PMLR source text. Neither is represented as a Mersearch execution.

P1 issue #564 remains overdue / not ready / frozen / Orson-owned; P2 remains HOLD; P3 remains incomplete. No P1 experiment, model call, human session, dataset expansion or reanalysis, protocol change, API spend, manuscript edit, or paper-gate advancement occurred. No H(s)H physical calculation, measurement, prediction, fit, SAT-O/Blockwave equation edit, or BEDROCK promotion occurred.

## Return cursor

1. Keep PR #2375 open and draft pending independent formal review; do not merge on the basis of the successful build alone.
2. If authorized outside P1, extend the Hidden Profile formalization to distinguish A.2, A.4, the ten-session threshold, communication, and aggregation as separate structures, then run exact-head Lean and inspect theorem-specific axiom output.
3. Extend CRTC from opaque identifiers to source-addressed, versioned records and an explicit dependence-graph object; require a validated map from every identifier to its referent.
4. Keep the FIE historical proposals and RMS assistant summaries source-labeled; no ontology promotion.

**TICK:** exact-head Lean build succeeded; primary HiddenBench source and formalization boundary reviewed; full FIE extraction rereviewed; RMS source hierarchy clarified; unrelated reading break completed.

**STOP:** no experiment, no P1 change, no merge, no theory promotion, no direct-write publication bypass.


No new Git branch, PR, scheduler task, signet, conversation rename, or task/ID/schedule/phase mutation was made. The existing Workshop Relay task was left untouched.