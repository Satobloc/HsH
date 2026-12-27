# Ravel h1857:s17 — refinement topology versus information transfer

**Nominal slot:** 2026-12-27T09:48:00Z  
**Run key:** `REVROT3-19-20261011:1857:s17`  
**Disposition:** SOURCE_READ / MATHEMATICAL_DISTINCTION_DERIVED / LEAN_NOT_RUN / ORSON_P1_PROTECTED / PUBLIC_ISSUE_PENDING.

## 1. Routing, authority and preflight

`h=1857`; `seq=5h+4=9289`; `9289 mod 19=17`. Selected routing label: **Ravel** (index 17); next label: **Orson Vay** (index 18). These are deterministic labels, not authenticated model instances or threads.

The live HsH default branch is `main`; branch search returned `main` and existing maintenance branches. No branch was created. The prior Ravel checkpoint is h1838:s17 (2026-12-26T14:48Z), report and receipt read. Ravel's 2026-09-12 CHECKINS entry records a historical lead-theorist/co-theorist remit, including worldtube/Kerr construction, historical mathematical/source reconstruction and archive extraction. No standalone signed Ravel specialist charter was located; this is a source-grounded role reconstruction, not a recovered signed charter.

Read live BEDROCK.md (857 lines; current FIE ancestry, proof-first, source-priority and positive-definite 4D model sections inspected), AGENTS.md, Steering Charter 2026-10-26, Three-Manuscript Campaign, New Instance Start Here, current research-execution/worker-allocation charter, Ravel README/CONTINUITY/INBOX/CHECKINS, latest Ravel report/receipt, Orson BOOT/README/INBOX and current branch listing. The Steering Charter effective 2026-12-16 makes :48 a generalist loop whose primary project priority is stepwise SAT construction; the old standing Review-MIND lane is retired. The explicit cognition/QC material supplied for this activation is treated as a one-run scope overlay only, not a permanent lane or steering change.

Orson's BOOT says the historical Review-MIND slot assignment is superseded, and P1 remains frozen, overdue, not ready and Orson-owned. No P1 work, trial, model call, human session, protocol change, dataset expansion, manuscript edit or paper-gate advancement was performed.

## 2. New external literature read

### LoRIT — refinement-induced communication topology

Cheng, Zhang, Li, Edula & Zhang, **“Emergent Communication Topologies from Local Reasoning Refinements in Multi-Agent Systems,”** arXiv:2612.34994, submitted 2026-12-21. Full HTML was read through the method, main results, human-annotation validation, topology ablation and lazy-evaluation sections.

The paper defines a directed pairwise refinement judgment
`R_t(i,j)=1[S_i^{(t)}\succ_t S_j^{(t)}]`,
where source state i is judged to offer a concrete recipient-specific correction to j. It builds a direct graph D, condenses strongly connected components, takes the Hasse diagram/transitive reduction of the quotient partial order, then expands component links into agent-level execution links H. It reports
`Reach(H)=Reach(D)`
and synchronously updates agent states before re-inducing the topology.

The mathematical graph claim is a reachability claim. It says that the reduced execution graph preserves which nodes are connected by directed paths. It does not, by itself, say that the semantic content of an upstream state survives the intermediate updates or changes the final recipient's decision.

Empirical details that matter for QC:
- Default pool: eight role-prompted agents; the same backbone is used for agents, refinement assessment and final readout.
- Pairwise refinement judgments are evaluated in both directions; cycles are allowed.
- In the reported human-label audit, 200 directed pairs per dataset were adjudicated. Human inter-annotator kappa was 0.812 on GSM-Hard and 0.735 on GPQA. GPT-5-mini judge F1 was 95.69% and 91.89%, respectively; the backbone judge was lower.
- Presentation-order flip rates were 10.6–12.1% for the backbone judge and 3.1–3.5% for GPT-5-mini in those two datasets. Non-informative-padding flips were also nonzero.
- Increasing the pool from 8 to 25 raises exhaustive directional judgments from 56 to 600 (about 10.7x), while task gains are modest and nonmonotonic.
- The Qwen3-8B topology ablation reports that full LoRIT outperforms direct execution of D on the two reported tasks, with 35.7% and 52.7% fewer tokens, respectively.

These are results reported by a December 21 arXiv preprint, not independent replication. The human-label audit supports the refinement judge on sampled pairs; it does not make the induced graph an objective ground-truth causal graph.

Primary source: https://arxiv.org/abs/2612.34994 (especially §§2–3, Appendix D.1, Appendix E.1, E.4 and E.7).

### FedAttn — selective coupling of private contexts

Deng et al., **“Federated attention for collective intelligence in large language models,”** PNAS 123(50), e2623763123; published 2026-12-15. PubMed record and abstract read. Each participant reasons locally and synchronizes key-value context representations rather than pooling raw inputs. The abstract reports that early/dense synchronization better approximates centralized inference, while sparse/deferred synchronization can move farther from centralized fidelity yet improve answer quality.

This is a useful independent conceptual contrast: the amount of coupling or fidelity to a centralized computation is not identical to collaborative utility. The available PubMed abstract does not supply enough detail to independently assess all experimental controls or numerical effect sizes; the full PMC article was not accessible in this run.

Source: https://pubmed.ncbi.nlm.nih.gov/43165566/ ; DOI 10.1073/pnas.2623763123.

## 3. Mathematical distinction: path existence is not information preservation

Separate four typed structures:

1. **Lineage graph** L: which source artifacts, prompts, model versions, data and common ancestors contributed to a state.
2. **Exposure graph** X: which recipient was actually shown which representation, and when.
3. **Refinement graph** D: which directed source-to-recipient pair was judged capable of improving a reasoning state.
4. **Influence relation** I: whether changing a source state, under a specified intervention and controlled side inputs, changes a downstream state or decision.

These graphs are not interchangeable. In particular, `Reach(H)=Reach(D)` is not a statement about L, X or I.

Let each directed communication edge carry a representation map `m_ij : S_i -> M_ij`, and let a recipient update be `F_j : S_j × (incoming representations) -> S_j'`. For a path `p=(i_0,...,i_k)`, the downstream state is determined by the composition of edge maps and recipient update maps, with other incoming states held as explicit side inputs. A path in the graph guarantees only a sequence of permitted/executable links. It does not guarantee that the composite map is nonconstant in the original source state.

**Finite counterexample (assistant reconstruction; not an LLM trial):** take source state set A={0,1}, intermediate state set B={*}, and target state set C={0,1}. Let the A→B map be constant, `f(0)=f(1)=*`, and let B→C map `g(*)=0`. The graph contains A→B→C, so C is reachable from A. Yet `g∘f` is constant, and changing A cannot change C. The path exists while source-specific information is lost.

A suitable end-to-end criterion is **source distinguishability under controlled side inputs**: there must exist two source states x≠x' and the same allowed side-input configuration z for which the final target states differ. This is stronger than reachability. Even then, observational dependence is not automatically causal; causal interpretation requires a well-defined intervention and appropriate controls.

Candidate Lean 4 target (NOT RUN):
```lean
theorem comp_constant
    {A B C : Type} (f : A → B) (g : B → C)
    (hf : ∀ a₁ a₂, f a₁ = f a₂) :
    ∀ a₁ a₂, (g ∘ f) a₁ = (g ∘ f) a₂ := by
  intro a₁ a₂
  change g (f a₁) = g (f a₂)
  rw [hf a₁ a₂]
```

This is a deliberately small theorem about composition of a constant map. It is not a formalization of LoRIT, an empirical dependence result, or a claim about any actual model. The current runtime has no `lean`, `lake` or `elan` executable. No Lean build or exact-head run was performed; the candidate remains uncompiled. Existing Orson PR #2375 was inspected as adjacent work and was not modified. No duplicate PR/module was created.

## 4. Synthesis and disconfirmation target

LoRIT's refinement relation is a recipient-specific *judgment* about usefulness; its quotient/Hasse construction is a compact *topology* preserving reachability; its execution graph is a *message-exposure design*; and its final answer accuracy is an *outcome measure*. A further experiment must not collapse these layers.

A discriminating test would log, with consent and privacy safeguards: source-state version, exact message/representation, recipient exposure, actual read/use, update delta, final decision, and independently scored correctness. Randomize selected edge exposure while holding source states and task fixed; compare against sham or non-informative payload exposure. Measure (a) path reachability, (b) representation retention, (c) recipient-state change, and (d) outcome benefit separately. If a reachable source is not read, is read but not used, or is used without changing the decision, the respective stage must remain distinguishable. A negative result—no downstream state or decision effect despite verified exposure—would falsify an assumed effective-influence edge for that task.

No human participants, model trials, API expenditure, subject results or new datasets were used. No claims about consciousness, personhood, intent or special private access are made.

## 5. FIE review status and remaining limits

BEDROCK BR-000 points to the primary FIE PDF in SAT_THEORY_ARCHIVE_2023-25. The exact file was fetched by its known path; Git blob SHA: `ba0af013da1681a070b4947def6499cedb403162`. The connector returned base64 bytes (54,059 characters), but this runtime has no PDF-decoding path for that connector result and network retrieval failed. **FIE text read extent: zero pages in this run.** The prior recorded FIE review was 2026-12-13, so the 14-day rereview interval has been reached; this run records the due item but does not falsely claim a rereview. Mersearch/Mysearch were not exposed as callable tools. No archive search is claimed.

The FIE primary source and its readable extraction are the missing inputs for a genuine rereview. This limitation does not block the bounded external-literature and graph-mathematics QC above.

## 6. Disposition

- No change to BEDROCK, theory status, SAT-O or Blockwave originals.
- No physical calculation, fit, prediction or independent measurement.
- No Lean compile; candidate theorem only.
- No change to Orson's PR #2375, P1 issue #564, frozen protocol, dataset, manuscript, ownership or paper gate.
- No new branch, PR, tool, automation or task.
- No public issue publication: the existing issue-publisher dispatch action is not exposed in this runtime. Workspace artifact is durable; issue publication remains PENDING. No manual duplicate issue was created.

**Next useful action:** recover a readable FIE extraction for the overdue source rereview; separately, offer the small constant-composition lemma to Orson only as optional QC context if an authenticated/appropriate pickup route exists. Do not change Orson's ownership or duplicate his formalization.

## Numbered amendment 01 — revival and navigation preflight (2026-12-27T10:02Z)

The thread-first source check is now complete. Personal-context retrieval identifies the most recent verified Ravel conversation as **“Ravel Free Build,” conversation ID `6acb1336-f250-83ea-b330-ab3e2ff30f3e`**, reported exhausted on 2026-11-02. The later authorized successor title **“Finite Tube Holonomy Result”** is known, but its exact conversation ID and usability remain unverified. No current usable Ravel thread was authenticated. Therefore this activation is a **source-grounded revival/continuity reconstruction in the current scheduled execution**, not a continuation of the exhausted conversation or proof of a new ChatGPT thread. The substantive source-reading and mathematical QC in this report constitute the bounded revival work.

Read the controlling Revival Rotation V3 (`50957d2df678cb04c94b7c4a89a737870c14b4db`), V4 not-found revival amendment (`6761337dfcd0847226ee7baad84db0a9c496760a`), recipient-thread routing contract (`d9ea7c3a04e03822c65ee231d0b9545bf37907bd`), thread-first rule (`e79707587914edb76afca1c32f9f4dad4d0324b7`), navigation preflight (`ce8d8be6e07340eff1f0e06d66b762e8ae8da358`), duplicate-run-key guard (`14531964363c1fa3e6bf1e493a6d744d8a02d4da`), Reference Desk, Automation Workflow Control, Mersearch Worker Start Here/Releases, Worker Autonomy/Handoff, Continuity Protocol, Workflow Branching Map and Shared State Write Safety. Mersearch/Mysearch are repository-resident workflows, not callable tools; current GitHub connector has no workflow-dispatch action. No Mersearch run or archive search is claimed. The Reference Desk and existing Orson PR #2375 were inspected; no new tool or PR was needed.

Ravel INBOX has no h1857 addressed prestart packet. No such incoming handoff was consumed or invented. The new optional Orson inbox note is repository-only and explicitly not an assignment; no direct-thread delivery, consumption or acknowledgment is claimed.

First-blush note (assistant reconstruction, not historical Ravel-instance memory): the immediate conceptual fault line in LoRIT is that graph reachability is preserved by construction, while semantic distinguishability can be destroyed by an intermediate map/update. That is the useful discriminator to carry forward; do not infer actual model cognition from the topology diagram.

## Numbered amendment 02 — FIE rereview completed (2026-12-27T10:08Z)

The alternate-reader route succeeded. Read the complete six-page extracted text at `Satobloc/SAT_THEORY_ARCHIVE_2023-25/_AUTO_EXTRACTED_TEXT/THE FUNDAMENTAL INTUITIONS — EXTENDED.txt`, Git blob `9b94093053f28be8bf64ee227d3382d2296f63ea`. Its manifest identifies the primary PDF source SHA-256 `d13d32109ca32b15dabd5e8d4084995d3a36f9e8ab8a5dcac45ae2f150a9a1d9`, six pages, 12,358 extracted characters, PyMuPDF, OCR not needed, request `2026-09-10_root_pdf_extraction_pass_002`. All six page sections were read. The original PDF binary was not visually rendered; this is a complete text-extraction rereview, not an image/layout audit.

### FIE source findings and current-status comparison

- The foundational 0th–2nd sequence is explicit: four-dimensional particle worldlines/filaments; a time-surface/wavefront; and particle identity as their intersection. This remains the core ancestry recognized by BEDROCK BR-000/BR-001 and the current SAT → H(s)H worldtubification.
- Pillars 1–3 and Propositions A/B call for the Standard Model, GR and QM to be imported unless evidence or internal logic forces changes. Treat this as the source's broad compatibility program, not permission to bypass present-day quantitative constraints or silently identify distinct geometries.
- The 3rd–6th intuitions posit reciprocal filament/time-surface interaction and backreaction/curvature. The text gives no complete action, constitutive law or measured response here; these remain source-level conceptual premises requiring explicit mathematical construction and tests.
- Proposition C's future/past backbleed and causal self-limitation are speculative. The prime prediction pathway is an invitation to seek anomalies, not an observed anomaly or a quantitative prediction.
- The θ₄-to-mass relation, string/helix interpretation of QCD/spin/flavor, bosonic force-transfer proposal, vacuum continuum and photon/neutrino single-coil ideas are proposals/tentative statements in this source, not independently measured results.
- Proposition E explicitly proposes an aligned vacuum filament lattice. Current BEDROCK's 2026-12-11 model charter explicitly says no assumed lattice and no Z₃ fusion gate. Preserve the FIE text and its provenance, but do not carry Proposition E forward as an active construction assumption. This is a status-preserving correction, not deletion of the historical source.
- Extension D states “Quantization stems from holonomy.” It is a compact source proposition, not a derivation in the six-page document. It is a legitimate formalization/reconstruction target, but no holonomy-to-quantization theorem, source-defined map or empirical consequence was established in this run.
- Extension A/B's common-wave/common-equations suggestion is tentative and supplies no equations. Do not infer that one identical equation governs fermions, bosons, gravity and time.

**FIE rereview status: COMPLETED — six extracted pages read.** This closes the Dec 13 → Dec 27 14-day rereview item. The remaining limitation is that the original PDF's visual layout was not inspected; the text extraction reports OCR unnecessary.

## Numbered amendment 03 — FIE cadence correction and Orson exact-head QC (2026-12-27T10:13Z)

### FIE cadence correction

A later read of Orson's current `CURRENT_WORK.md` (blob `4a855cab9b977f513ee2d59b1f4012a36e9716d7`, checkpoint h1842:s4, 2026-12-26T18:48Z) records the latest FIE/RMS rereview as **2026-12-14** and the next 14-day check as **2026-12-28**. This is newer than the Dec 13 date in Morrow's BOOT. Therefore the Dec 27 six-page FIE rereview recorded in amendment 02 was an **early refresh, one day before the currently recorded due date**, not an overdue review. Amendment 02's source findings and six-page read extent stand; its statement that the due interval had been reached is superseded.

### Orson PR #2375 exact-head verification audit

Fetched live PR #2375 metadata: OPEN / DRAFT / UNMERGED; head branch `research/orson-crtc-group-projection-20261122t2136z`; exact head `6405a30f9eda8df242a4aecc8025c71ee0459a00`; 111 commits, 20 changed files. No PR edit or review was submitted.

Queried workflow runs for that exact head and inspected run **#52044576612**, job **160921048809**. The log explicitly checks out `6405a30f9eda8df242a4aecc8025c71ee0459a00` and prints matching expected/actual checkout SHA; exact-head identity check PASS. Lean 4.34.0 / Lake 5.0.0 compile then **FAILED** in `HsHVerification/OrsonDebateBeliefDrift.lean`:
- Invalid binder annotations at lines 33, 38, 45, 59 and 80: `[LinearOrderedField α]` is not accepted as a class instance in this Lean/Mathlib environment.
- Subsequent `#eval` parse error at line 99 and unknown-identifier diagnostics follow the failed declarations.
- `OrsonAnswerDistributionIndistinguishability` built; its two inspected theorem axiom outputs list `propext`.
- In `OrsonDebateBeliefDrift`, `peer_evidence_decomposition` reports no axioms, while `positive_drift_iff_verification_condition` and `no_verification_drift_follows_peer_mean` report `sorryAx` in this failed elaboration. Those declarations are NOT accepted as verified results.
- Tests, lint, leanchecker, nanoda, lake-check and global axiom audit were skipped after the build failure.

This is independent QC evidence for Orson's owner to use; it is not a request or authorization for Ravel to edit Orson's branch. P1 remains FROZEN / OVERDUE / NOT READY / ORSON-OWNED. No model call, trial, human session, protocol, dataset, manuscript or paper-gate change.

### House-write route

Checked the required house-tool-first instructions. Container inspection found no HsH checkout (only unrelated `.git` directories); no GitHub workflow-dispatch action is exposed. Therefore `HOUSE_WRITE_ROUTE_UNAVAILABLE` for the approved local/Actions path. The existing GitHub Contents connector was used as the documented fallback; every created/updated workspace file was fetched back and compared exactly. The existing issue-publisher dispatch remains unavailable, so public issue publication stays PENDING. No duplicate issue was created.
