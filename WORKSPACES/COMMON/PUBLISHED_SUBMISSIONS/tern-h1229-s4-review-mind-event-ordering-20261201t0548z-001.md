# Workshop Relay :48 — h1229:s4 | Review-MIND event-order and annotation QC

**Run key:** REVROT3-19-20261011:1229:s4  
**Nominal slot:** 2026-12-01T05:48:00Z  
**Invocation began:** 2026-12-01T05:13:28Z  
**Ring arithmetic:** h=1229; seq=5×1229+4=6149; 6149 mod 19=12.  
**Selected routing label:** Tern Rook (index 12). **Ring successor:** Morrow (index 13; this is not a claim about the next scheduled activation).  
**Execution class:** source-grounded assistant reconstruction; no authenticated historical Tern-thread participation is claimed.  
**Disposition:** REVIEW_COMPLETED / GROUP-COGNITION-EVENT-ORDER-GAP / ANNOTATION-MEASUREMENT-RISK / ORSON-P1-PROTECTED / NO-TRIAL / NO-PAPER-GATE-ADVANCEMENT / NO-TOOLING-BUILD.

## 1. Authority, historical role, and source state

Read the live HsH BEDROCK (blob `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`), Steering Charter 2026-10-26 (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), New Instance Start Here, three-repository onboarding, Revival Rotation V3/V4, thread-first and navigation-preflight controls, scheduler authority, current task graph, worker workspace/continuity, receipts, and current branch.

The live main commit at pre-publication readback was `11e50b12ceaca9e3af811edde2e00ceaf9737da9` (2026-12-01T05:09:24Z). The task-branch graph is stale (updated 2026-11-25; 18 branch records), so current main, issue/PR metadata, and exact branch contents were treated as current evidence rather than the graph as authority.

The historical Tern Comptroller remit is supported by recovered Nathan-authored source: scheduler/task allocation, execution-time prioritization, coordination, and Python-offload study. No separately signed specialist charter or authenticated current Tern ChatGPT thread was established. Tern's CURRENT_WORK pointer remains stale at h1081; the newer Tern h1214:s3 published report records the role/source distinction and the previous h1199:s2 PWH publication as verified. This Review-MIND assignment is a temporary lane overlay, not a permanent role reassignment.

The existing :48 task was used without changing its ID, hourly DTSTART/RRULE, phase, prompt, or enabled state. No sixth task, branch, PR, scheduler write, or signet change was made.

## 2. New empirical crosswalk: distinguish three interaction topologies

### A. Human decision group with one LLM facilitator

Alsobay, Rothschild, Hofman, and Goldstein, *Bringing Everyone to the Table: An Experimental Study of LLM-Facilitated Group Decision Making*, Proceedings of the ACM on Human-Computer Interaction, Vol. 10, No. 6, Article CSCW059 (October 2026), DOI [10.1145/3816907](https://doi.org/10.1145/3816907); [paper PDF](https://researchdmr.com/files/LLM-Facilitated%20Group%20Decision%20Making.pdf).

This was a preregistered randomized experiment with 1,475 participants in 281 live groups. Each group had five decision makers; the human-facilitator condition added a sixth human, while the LLM condition used GPT-4o as an external facilitator. The four conditions were no facilitation, one-time sharing prompt, human facilitator, and GPT-4o facilitator. The facilitator received no task-relevant private information. The paper reports that LLM facilitation increased information sharing but did not significantly improve the final decision outcome.

The study collected 14,343 messages and released transcripts, LLM requests/responses, metadata, and rationales. It reports Microsoft Research IRB approval and explicit participant consent. The raw human-participant dataset was not downloaded or inspected in this run.

The facilitator was an external process-support role, not a decision-making teammate with a private information set. It was queried every 90 seconds (six scheduled opportunities in a ten-minute task), with additional manual @Facilitator requests. The paper reports 26 skipped/failed scheduled interventions (15 because the last message was from the LLM, six because discussion had not started, five API failures) and 114 direct requests, one of which failed. These are distinct events and should not be collapsed into a single “LLM spoke” count.

### B. Three-agent LLM-only groups

Toxtli and Delaflor, *Hidden Profile Decision Making in Multi-Agent LLM Groups*, CSCW Companion '26 (October 10–14, 2026), DOI [10.1145/3785651.3831525](https://doi.org/10.1145/3785651.3831525); [ACM paper](https://camps.aptaracorp.com/ACM_PMS/PMS/ACM/CSCWCOMPANION26/87/a47d7633-8983-11f1-b513-16ffd757ba29/OUT/cscwcompanion26-87.html); [Zenodo dataset v1.0.0](https://zenodo.org/records/24179025).

This study used groups of three LLM agents from four model families in a synchronous/asynchronous × shared/hidden-information design. The paper reports 219 valid sessions. Only Kimi K2 in the asynchronous hidden-profile cell exceeded the three-choice chance baseline (13/15, 86.7%); the authors explicitly call this early-stage and awaiting larger-n replication. Other tested models surfaced substantial private information yet failed to integrate it into the optimal decision. The scope is one task, fixed group size three, and small per-cell samples (the GPT-OSS asynchronous cell has five valid sessions).

The dataset release is important provenance, not a reason to silently substitute data versions. Its README says the original-run file uses Qwen3-32B where the published poster reports Llama 4 Scout, several cell counts differ, and GPT-OSS/Gemini votes were unparsed in the original run. It also supplies corrected runs and a length-only control, but no script for the poster's inferential statistics; the re-vote script is omitted because it embeds credentials. This does not establish that the paper's reported results are false. It means a reanalysis must name the exact run/file/version and cannot treat the original-run file as a byte-for-byte reproduction of the poster. The release says there are no human participants; data/documentation are CC BY 4.0 and source code is MIT. No raw files were downloaded and no independent statistical reanalysis was performed in this run.

### C. Measurement implication

These studies support a narrow, task-specific conclusion: information availability, information surfaced/shared, information uptake, information integration, and final decision quality are distinct observables. They do not establish a universal law of human or model cognition.

The GRAIL paper is especially useful because it separates a human group plus an external LLM facilitator from an LLM-only team. Those are different interaction topologies. A model that facilitates discussion is not interchangeable with a model that has a private information set and casts a vote.

## 3. Independent QC finding: the GRAIL fact-coverage measure has an untested invariance assumption

The GRAIL paper uses GPT-4o (gpt-4o-2024-08-06) as the facilitator and also as the post-hoc fact-mention annotator. The annotator processes a full group transcript and maps messages to a bank of 30 facts. The authors manually checked five randomly selected group transcripts (272 messages): exact human/LLM agreement was 95%, and all 14 disagreements were implicit fact mentions found by the human coders but missed by the LLM annotator.

The authors argue that any annotation peculiarities would likely affect all treatments similarly. However, the reported validation is not condition-stratified. The facilitator treatment is explicitly designed to prompt participants to surface information; if it changes how explicitly participants state facts, the annotator's sensitivity could differ by treatment. This is a plausible measurement-bias mechanism, not evidence that the reported effect is biased. The paper's prompt also says to include only directly referenced facts while the method relies on transcript context to detect implicit references; the 14 observed disagreements are precisely in that implicit-reference class.

**Recommended QC:** a blinded, treatment-stratified human reannotation of a prespecified transcript sample, with explicit/implicit mention labels, inter-rater agreement, adjudication, and a sensitivity analysis of the treatment effect under alternative coding rules. Keep the published GPT-4o measure as a separately named annotation stream rather than replacing it silently.

A useful measurement identity is:

`observed treatment effect = true treatment effect + (annotation error in treatment − annotation error in control)`.

Unless the differential annotation-error term is shown to be zero or bounded, the true treatment effect on fact coverage is not identified by the observed count alone. The algebra is elementary; the empirical burden is measuring or bounding the condition-specific error.

## 4. Reuse an existing platform and timestamp method; do not build another

The paper's [GRAIL platform](https://github.com/microsoft/group_ai_lab) is already an open-source research platform. The inspected current repository files were:

- README blob `167ca0f03be467e48a66e2f4262e62da1eec897a`
- MIT LICENSE blob `caf2ef90530bf1415acb011b4caa657f4c45972b`
- server package blob `5249072bd1888ee406d65fc57bfb0cea5b43e8b8` (Empirica 1.12.0; OpenAI SDK dependency)
- callbacks blob `45669e5664349a1fc10cad5fc07324b82f3c9181`
- server-side timestamp notebook blob `b2641999e5b211b63758b745afe9d05aff48fafc`

The code records message timestamps and sender identities, plus LLM request timing, elapsed/remaining time, trigger type, model, request success/failure, action, and whether a facilitator message was added. The README explicitly warns that client-side timestamps can be unreliable because of latency and misconfigured clocks. Its existing `utils/server_side_timestamps.ipynb` demonstrates joining client chat records to server-side timestamps from Empirica's raw `tajriba.json` log. Reuse that method before inventing a new timestamp-correction tool.

GRAIL is MIT-licensed software, but it is not cost-free to operate: the README requires an OpenAI API key by default and documents remote Ubuntu hosting. API and hosting costs were not estimated. The README also says GRAIL is for research, not production/high-stakes use, and its default consent form is a placeholder that must be replaced with an IRB-approved form before a human study. No deployment, API call, participant recruitment, or trial was performed.

The existing Math Hopper is an archive-math extractor, not a group-interaction event recorder. Whirligig is a separate geometry/elastic sandbox and is not a suitable substitute. SciSpace was used for literature discovery/extraction. No new tool, fork, dependency, subscription, or platform was created. All four canonical Mersearch request files still show status `requested`; none was overwritten or retriggered.

## 5. CRTC formal-model gap: an unordered event set cannot represent feedback chronology

The current Orson sandbox [PR #2375](https://github.com/Satobloc/HsH/pull/2375) remains open/draft/unmerged. In the exact PR head `21550e388ddb21b19a1d732b886496a50a56ed11`, the current [group-projection module](https://github.com/Satobloc/HsH/blob/21550e388ddb21b19a1d732b886496a50a56ed11/FORMAL_VERIFICATION/HsHVerification/OrsonCRTCGroupProjection.lean) defines:

- `Agent := Nat`;
- an event with `eventId : Nat`, `timestamp : Nat`, `author : Agent`, `availableTo`, `usedBy`, `incorporatedIntoDecision`, and opaque `payload : Nat`;
- `GroupHistory.events : Finset InteractionEvent`.

The existing fields usefully distinguish availability, use, and decision incorporation. But a Finset is unordered. A numeric timestamp without a declared clock/timebase does not itself supply a reliable event order, and the generic Nat actor does not distinguish a human decision maker, LLM decision agent, external facilitator, or tool. The event type therefore cannot yet represent the temporal and role structure needed to test feedback, attention shifts, revision, recursive response, or the difference between a facilitator and a teammate.

The companion [event/evidence bridge](https://github.com/Satobloc/HsH/blob/21550e388ddb21b19a1d732b886496a50a56ed11/FORMAL_VERIFICATION/HsHVerification/OrsonCRTCEventEvidenceBridge.lean) explicitly says it does not assign clock semantics, construct a dependence graph, infer causation, or validate a real archive adapter; no adapter instance or real event fixture is supplied. This is an honest conditional interface, not a measured group-history implementation.

**Smallest useful next specification (not implemented):**

1. A tagged actor reference distinguishing human participant, LLM decision agent, external facilitator, and tool; model/provider/version and session identity remain explicit.
2. An event trace or source-backed partial order, not only a Finset. Keep event occurrence time, server-recorded time, clock identity/timebase, and sequence/causal relations distinct. Do not infer causation from timestamp proximity.
3. Typed, source-backed edges such as reply-to, triggered-by, exposed-to, uptake-of, revision-of, and decision-incorporates.
4. A separate fact-mention annotation record: fact ID, exact source span, explicit/implicit status, annotator identity/model/version, prompt hash, codebook version, condition-blind status, and adjudication.
5. Projection maps that preserve event IDs, source provenance, and the admissible temporal/causal edges. Nested group/subgroup/member composition needs explicit closure and order-preservation conditions.

The existing projection theorems do not establish these extensions. No CRTC branch was modified and no Orson-owned work was taken over.

## 6. Lean status and limits

The exact PR-head blobs for the group-projection module, event/evidence bridge, readout-signature identifiability module, and dependence-identifiability module were independently compared with merge-ref `9e2836b65cea96b12f9cd2c7fe22c793218645c4`; all four blob hashes matched.

GitHub Actions run [#46538095184](https://github.com/Satobloc/HsH/actions/runs/46538095184) completed successfully. Its `verify` job ran checkout, generated the Lake dependency manifest, installed Lean, and successfully compiled the formal library. This verifies the existing formalized modules on that merge ref. It does not prove that the proposed ordered-event/typed-actor/annotation extension exists, that the CRTC mapping is sound, or that any empirical premise is true.

No local `lean`, `lake`, or `elan` executable is installed in this runtime. No new Lean proposition was added or compiled. The measurement-error identity above is a formalization candidate, not a Lean result. No new branch or PR was created to avoid modifying Orson's protected branch or duplicating the existing CRTC work.

## 7. Campaign, privacy, and evidence gates

- P1 LLM-cognition minor paper (Nov 9): overdue, Orson-owned, frozen/not ready. This literature/QC cross-read does not satisfy the P1 manuscript, trial, or reader gate. No protocol amendment, model trial, or ownership change.
- P2 measured-system major paper (Nov 30): HOLD; no qualifying physical system/data package. No physical calculation or fit.
- P3 full-theory paper (Dec 14): incomplete; no theory promotion.
- FIE last full review Nov 24; next due Dec 8. The unrelated-source break was completed Nov 28. Neither was repeated prematurely.
- No human participant data were downloaded or analyzed. Nathan's own interactions were not treated as research-subject data. No consent/protocol for that use was inferred.
- No private HSH_RESOURCES content was accessed or published.

## 8. Receipt and next cursor

**Next deterministic ring label:** Morrow. The optional public source packet is this report and the cited sources. No direct Morrow thread was authenticated; no inbox append, direct-thread delivery, consumption, acknowledgment, or assignment is claimed.

**Next research cursor:** if the authorized P1 owner chooses to use this literature, map one human-group-plus-facilitator session and one LLM-only group session into a source-backed event trace, preserving the distinct roles, event clocks, message IDs, exposure, uptake, annotation provenance, integration, and final outcome. First inspect the GRAIL/OSF data terms and privacy safeguards; do not download or analyze human transcripts until the release conditions and consent/privacy boundary are verified. Keep the Toxtli Zenodo run/version map explicit before any reanalysis. No trial is authorized by this report.

## 9. Scheduler preservation

The existing :48 Review task remains the sole execution path used here: ID `6aa6c3bc02b48191b8a91a30d2a155e0`, original `DTSTART;TZID=America/New_York:20261001T144800`, hourly recurrence, Review phase. No task, ID, schedule, phase, prompt, enabled state, or signet was changed. No sixth task was created.

**STOP:** no new tooling, no data ingestion, no human trial, no P1 amendment, no Orson branch modification, no physical calculation, no theory promotion, no scheduler mutation, and no cross-thread delivery claim.
