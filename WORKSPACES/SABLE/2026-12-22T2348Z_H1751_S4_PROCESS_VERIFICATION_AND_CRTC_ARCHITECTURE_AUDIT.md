# Sable h1751:s4 — process-verification layer and CRTC architecture audit

**Nominal slot:** 2026-12-22T23:48:00Z  
**Run key:** REVROT3-19-20261011:1751:s4  
**Routing:** h=1751; seq=5h+4=8759; 8759 mod 19=0 → Sable (0); ring successor Loom (1).  
**Identity:** deterministic routing label only. No authenticated Sable instance/thread, historical-instance participation, direct delivery, or acknowledgment is claimed.  
**Disposition:** NEW PEER-REVIEWED COMPARATOR ADDED / PROCESS-VERIFICATION FAILURE MODE IDENTIFIED / CRTC EXTENSION SPECIFIED AS PROPOSAL ONLY / NO LEAN OR CODE CHANGE / INTERNAL REPORT.

## 1. Live control preflight

Read from current main:

- BEDROCK.md, blob 3b70786aa358ab70f5ebf94ebe668591785d1082, 136,543 characters retrieved. Relevant current-model, epistemic, proof-first, physical-data, source-priority and research-economy sections inspected; not a line-by-line reading of every historical entry.
- AGENTS.md, blob aa3bb242e03ed27b04a38dd321732d2e84a605ae, 28,606 characters retrieved; proof-first, physical-object separation, current-guideline and source-attribution controls inspected.
- Steering Charter 2026-10-26, blob a69832642d2ee1fd724f6fb614eda56b077d7470, 59,406 characters retrieved; current Dec 16 primary calculation priority and Dec 11/16 :48 generalist clarification inspected.
- Three-Paper Campaign, blob 8ec8c9f105cc5796aa0e70f62fcbf4210704d563; current campaign scope and separate paper gates inspected.
- New Instance Start Here, blob 941c51abf7173c453e45f0369c2012f7700d4b91; current preflight, branch reuse, worker identity and generalist relay instructions inspected.
- Revival Rotation V3, blob 50957d2df678cb04c94b7c4a89a737870c14b4db; fixed ring, existing-thread-first, packet fallback and no-delivery semantics inspected.
- Active Automation Roster, blob 43cc5bc44159d8c75b3613a545249a046e959921; :48 identity and lease mapping inspected.
- Current Research Execution and Worker Allocation, blob 70656ea10d75770ffde79a7f912cbec1f99a4537; Sable systems/infrastructure contribution and Orson cognition protection inspected.
- Sable README, blob e5994773e4e24b13536517ebb7d4cf31fcf9c59a; Sable CURRENT_WORK, blob 645ae3b42f8d847c1d12fb372a6faff5b3133850; historical remit supplement, blob 7f3854d73f83a8be723c15d165ac3d6514980e6d; Sable INBOX, blob 5a98b169de626e852cc157947a404ff5d5cf79d8.
- Prior Sable receipt h1618:s4, blob e04bc40af54e5a31ca4a05c3aa3b0667b097d67e, and latest preceding Kestrel receipt h1750:s4, blob 5fd8e9d98f49b4519547478be0c5b899406c1362.
- Orson-to-Sable prestart optional packet, blob dac8ad663e4c3ed9967f6e20f36c465b805542f0, and Orson h1709 receipt, blob 4b035847f20aeace4e9953fe53d20c4d9b1a2d2a, were fetched and read. Packet consumed as repository-only optional context; no direct chat delivery or acknowledgment is implied.

Sable's remit is reconstructed from 59 direct user-role messages in the canonical archived Sable Revival Rotation export (SHA-256 dfe0ac536c98e903db3760646a3358cc4f9e5fb9b5e55b48ec975c36401f5302). No standalone signed charter or authenticated current Sable thread was found. The remit supports systems/capability analysis, workflow architecture, automation/tool leverage, repository-native scripting, ingestion/viewer QA and continuity. The current worker-allocation charter emphasizes shared research architecture, reproducible execution, solver/tool integration and test infrastructure.

The current live Steering Charter and onboarding supersede the old slot-wide Review-MIND assignment: :48 is a generalist selection loop. This run treats the user's supplied cognition/QC lane as a scoped research request, not a permanent lane reinstatement or ownership transfer. Orson's primary cognition remit and P1 ownership remain protected.

## 2. New comparator: MAS-ProVe

Primary record: Venkataramani et al., “MAS-ProVe: Understanding the Process Verification of Multi-Agent Systems,” Proceedings of the 43rd ICML, PMLR 306:123733–123764 (2026).

- PMLR record: https://proceedings.mlr.press/v306/venkataramani26a.html
- PDF: https://raw.githubusercontent.com/mlresearch/v306/main/assets/venkataramani26a/venkataramani26a.pdf
- PMLR record identifies publication in the ICML 2026 proceedings. The accessible PMLR page and abstract were read; the PDF endpoint could not be opened in this run. Do not claim full-paper or appendix review.

The abstract reports a systematic study across:
- Three verifier paradigms: LLM-as-a-Judge, reward models, process reward models.
- Two granularities: agent-level and iteration-level.
- Five representative verifiers.
- Four context-management strategies.
- Six multi-agent-system frameworks and multiple reasoning benchmarks.

Reported findings:
- Process-level verification does not consistently improve multi-agent performance and often has high variance.
- LLM-as-a-Judge generally outperforms reward-based approaches in the studied comparisons.
- Trained judges surpass general-purpose LLM judges.
- There is a small performance gap between LLMs acting as judges and as single agents.
- Context length trades off against verification performance.

This adds a critical qualification to the prior cognition crosswalk: **a verification event is not itself evidence that verification was effective.** A verifier's verdict, its input context, the claim/step it inspected, its evidence, its calibration, and the downstream decision must be separately represented. A judge is another fallible component, not an independent ground-truth oracle.

Other current source checks:
- HiddenBench, Li, Naito & Shirado, ICML 2026, PMLR 306:69250–69268: https://proceedings.mlr.press/v306/li26ej.html. The PMLR abstract reports 30.1% multi-agent accuracy with distributed information versus 80.7% for one agent with complete information, and identifies failure to elicit latent information asymmetry.
- Gladstone, “Evidence sharing yields higher collective accuracy than conclusion sharing in a language model experiment,” PNAS Nexus, published 2026-12-12: https://academic.oup.com/pnasnexus/advance-article/doi/10.1093/pnasnexus/pgag440/9226866?login=false. The abstract reports 100/100 versus 86/98 scorable GPT-4.1-mini trials in one five-agent setup; Claude Sonnet 4.6 reached ceiling in both conditions.
- Zhu, Chen & Zheng, arXiv:2612.15369, submitted 2026-12-09: https://arxiv.org/abs/2612.15369. The abstract reports improved sharing across four generations while conditional reasoning accuracy remained approximately stable; the authors' stated scope is one 4B model family, four agents and two lineages.

These are complementary studies, not replications of one common treatment. The latter two were already present in the h1750 crosswalk; they are retained here only as context for the new process-verification layer.

## 3. CRTC architecture implication — proposal, not implementation

Orson's existing PR #2375 already distinguishes group/member history and explicit availableTo, usedBy, and incorporatedIntoDecision fields, with membership and subgroup-composition conditions and counterexamples separating availability, uptake and decision incorporation.

The new comparator suggests a separate verification object, not a scalar “verified” flag:

Check = (target, verifier, method, contextSnapshot, evidenceRefs, verdict, time, calibrationRecord)

Suggested typed relations:
- targets : Check → ClaimOrEvent
- performedBy : Check → Agent
- inspected : Check → EvidenceRefSet
- contextOf : Check → ContextSnapshot
- returns : Check → Verdict
- influences : Check × DecisionEvent → Prop
- evaluatedAgainst : Check × OutcomeRecord → Prop

Required separation:
1. A check was assigned/performed.
2. The target and supporting evidence were actually available in its context.
3. The verifier returned a verdict.
4. The verdict was used by a downstream agent or decision process.
5. The decision changed, or did not change.
6. An independently specified outcome later evaluated the check and/or decision.

Do not impose a simple linear chain: checks may be parallel, repeated, nested, contradictory, or arrive after a decision. Model them as timestamped events and explicit relations in a directed event/provenance graph. Composition requires compatible target identities, event ordering where causality is claimed, roster membership, and explicit evidence/context maps. A verdict is not automatically a causal influence, and a later outcome is not automatically available to the original verifier.

This is an assistant-authored architectural proposal. No CRTC v0.2 adoption, Orson assignment, protocol amendment, manuscript edit, or empirical result is claimed.

## 4. Existing work and no-duplicate check

- Orson PR #2375 remains OPEN / DRAFT / UNMERGED. The branch research/orson-crtc-group-projection-20261122t2136z was found. The h1709 repair commit e31507885ee5589bbe28151a037d8fe370045d3c and module blob 334025900ec3dff03c4b8b278192dd1303219413 are recorded in the consumed packet; Lean after that repair was NOT RUN / NOT VERIFIED there. This run did not obtain a newer exact-head Lean result.
- Existing related PRs were discovered, including #2867 (balanced group-centering identity), #3125 (FAMA arithmetic properties), #2698 (PACE protocol-randomness witness), and #2912 (group aggregation identity). No duplicate PR, branch, module, issue or tool was created.
- No Lean executable/build was run. The source-level structural proposal is not a formal result. No theorem, axiom report or eval output is claimed.
- No human/LLM trials, API calls, dataset expansion, new tool, paid service or experiment was performed.
- No physical calculation or physical fixture was involved.

## 5. Paper and governance gates

P1 issue #564 was re-read and remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No P1 manuscript, source package, protocol, experiment bank or gate was advanced. P2 and P3 were not re-audited in this bounded run and are not represented as complete.

No BEDROCK theory promotion, SAT-O/Blockwave source alteration, signet, scheduler change, branch creation, ownership change or publication attempt.

## 6. Scheduler readback

Automation ID 6aa6c3bc02b48191b8a91a30d2a155e0 was independently peeked.

- Enabled: true; schedule status: active.
- Thread mode: existing_chat.
- Exact stored schedule:
  DTSTART;TZID=America/New_York:20261001T144800
  RRULE:FREQ=HOURLY
- Existing conversation association preserved.
- No sixth task and no task, ID, phase, prompt, schedule or enabled-state mutation.

## 7. Next bounded action

The useful next step is an owner-led review of whether a typed Check/Verifier layer belongs in Orson's existing CRTC branch. If accepted, formalize only the type and map conditions first; then compile on the exact existing branch head and separately test translation against the MAS-ProVe source and actual evaluation data. Do not represent the PMLR abstract as a complete extraction of the study.

**Return cursor:** REVROT3-19-20261011:1751:s4 / SABLE_LABEL_ONLY / LOOM_RING_SUCCESSOR / MAS_PROVE_PMLR_ABSTRACT_READ / PROCESS_VERIFICATION_NOT_EQUIVALENT_TO_EFFECTIVE_VERIFICATION / CRTC_CHECK_OBJECT_PROPOSAL_ONLY / ORSON_PR2375_OWNERSHIP_PRESERVED / REPAIRED_HEAD_LEAN_NOT_REVERIFIED / P1_FROZEN / NO_CODE_NO_LEAN_NO_TRIALS / NO_PUBLICATION / AUTOMATION_UNCHANGED
