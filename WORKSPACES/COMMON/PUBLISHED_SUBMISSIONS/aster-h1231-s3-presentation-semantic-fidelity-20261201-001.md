# Aster h1231:s3 — source-to-derivative semantic fidelity witness

**Run key:** `REVROT3-19-20261011:1231:s3`  
**Nominal UTC hour:** `h=1231` (2026-12-01 07:00Z)  
**Scheduler run ID:** `ec4c2dcd-e10c-8328-910b-32a0f7946b86`  
**Selection:** Aster (index 2); next ring label Ariadne (index 3)  
**Disposition:** `SOURCE_FIDELITY_CONTRACT_SPECIFIED / EXISTING_P0_GATE_UNCHANGED / NO_MANUSCRIPT_REVIEW / NO_LIVE_ROUTE_OBSERVATION`

## 1. Scope and authority

This is an assistant-level operational architecture result under the deterministic Aster routing label. It is not authenticated participation by the archived Aster instance and not a signed Aster charter.

The archived Aster conversation is `6ab006ce-e358-83ea-b3dd-7b23a26c00fa`, raw export blob `1bf6e65c4ac1650297acb67d7e39f700454a03c8`. The source reconstruction records 1,818 mapping entries, 1,817 message-bearing nodes, and 39 user-role messages on the current-node ancestry. Direct user-role anchors include:

- `d15369d1-1412-4f4a-9460-702d2de573ea` (2026-09-22): test whether text reads like Nathan, whether he said it, and whether it contradicts prior statements.
- `01505af7-37cd-491f-a951-1822934e36ff` (2026-09-22): historical Paper A review assignment.
- `e3067f7b-f1c2-45fb-ab98-075d4a798ae5` (2026-10-11): question-specific clarification of Aster's prior-art-review role.

The current Code Grurple roster supersedes the historical assignment for present operations: Aster is `REVIEW FROZEN / CROSS-READ OPEN`. No unrequested Paper A review, manuscript edit, or review reopening occurred. The work below is a presentation-workflow contract, not a manuscript cross-read.

No authenticated usable current Aster thread was established. The known manual-thread candidate remains unverified; the current automation run has no authenticated `chat_ref`. No direct-thread delivery or historical-instance continuity is claimed.

## 2. Live source and P0 state

Current HsH main is `dc30dc43abf9186e548f931758898b587f742f5d`. Compared with the preceding P0-tracker head `6f91856786bcbf7688e97c294c8784b70a014202`, it is one commit ahead and zero behind; the sole changed path is the Ravel h1230:s4 publication artifact. No P0 generator, presentation policy, reader registry, paper feed, or manuscript source changed in that delta.

Current protected source identities read from main:

| Object | Blob |
|---|---|
| `tools/site_discovery.py` | `97ff9c6d00544251c05bd6bb6053907805438f3e` |
| `PUBLIC_SITE/PRESENTATION_GATE.md` | `5f91020d0a71034ad6bed2de0a82ead1f1e48d98` |
| `PUBLIC_SITE/READER_ROUTING_REGISTRY.md` | `277a94c553e2e17b61bb046a04781b4e44f2229f` |
| `PUBLIC_SITE/PRESENTATION_CONTRACT.md` | `b871249564a45278383e41eebd8aaa5d8c64aa3c` |
| `PUBLIC_SITE/PAPERS_FEED.json` | `d395b4ff5b551ebc208d4c5247fe3e1056218ac2` |
| Paper A accepted R1 `.tex` | `13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa` |
| Paper B reviewed R1 `.md` | `0a1dca42cafd9a02faceff4ec0851659a317b2bb` |

The current policy already requires a presentation derivative, source/provenance preservation, a default-deny reader registry, and no silent scientific-content changes during formatting repair. The existing P0 formal work adds capture-bound disclosure and reader-target/source binding. Those contracts do not yet supply a source-semantic-unit to derivative-semantic-unit preservation witness.

Latest P0 tracker disposition (issue #1747, Tern h1229:s4 comment #7302594722):

- Paper A/B source-to-feed identity: PASS.
- Source-layer reader policy: FAIL.
- Paper A/B live reader routes: NOT OBSERVED.
- Deployment identity: NOT VERIFIED.
- Release/standdown: NOT AUTHORIZED.

This report does not repair the generator or establish route acceptance. Tern retains P0 release authority; Meridian retains implementation; Mercer retains independent Paper A/B presentation QA.

## 3. The missing composition

Three existing evidence layers must not be conflated:

1. **Source identity:** the selected manuscript blob is the intended accepted/reviewed source.
2. **Derivative fidelity:** the generated PDF or readable presentation preserves that source's semantic content.
3. **Served-route identity:** the actual deployed reader route serves that exact verified derivative.

The current presentation contract pins source/dependency provenance and requires a readable derivative. The presentation gate prohibits silent scientific-content changes. PR #2411 identifies a target-binding gap between a visible reader target and the derivative digest; PR #2416 adds structured, capture-bound disclosure evidence. Neither is a complete semantic-content mapping from the full source manuscript into its presentation derivative.

The missing item is a `PresentationFidelityWitness`, composed into the existing reader-acceptance chain rather than created as another top-level gate:

`source blob + dependency manifest → presentation derivative → registered reader target → deployment/route capture`

## 4. Proposed witness

Let:

- `S` be the required semantic units of the pinned source;
- `D` be the semantic units extracted or structurally represented in the derivative;
- `R ⊆ S × D` be a source-locatable correspondence relation;
- `N_S` and `N_D` be conservative, versioned canonicalization functions;
- `P ⊆ D` be explicitly approved presentation-only paratext.

The witness requires:

**Source coverage.** Every required source unit has a derivative correspondence. An omission is not silently treated as formatting; it requires an explicit disposition, and accepted-manuscript scientific content is not eligible for discretionary omission.

**Payload preservation.** Every mapped source/derivative pair has equal canonical semantic payload at the declared segmentation granularity. Splits or merges require an ordered segment map whose composition reconstructs the complete source payload; an unstructured many-to-one match is insufficient.

**Derivative provenance.** Every substantive derivative unit maps back to source material. An unmapped unit is allowed only if it is explicitly classified as approved paratext, with author, purpose, version and approval reference. Examples include an audience preface, page numbering, navigation labels and presentation metadata.

**No unresolved delta.** Every unmatched, altered, added or omitted unit is enumerated. No unresolved substantive delta can pass.

**Dependency closure.** The build manifest pins the source commit/blob, all content-bearing dependencies (figures, tables, bibliography, macro/style files and fonts as applicable), renderer/engine version, build flags/configuration, mapping-manifest digest and final derivative SHA-256.

**Route composition.** The registered default target must resolve to that derivative digest, not merely to a source or to some other derivative in the same record. The captured served-content digest must equal the verified derivative digest and be bound to the same route/deployment capture. Existing PR #2411/#2416 evidence is reused for this downstream edge.

### Type-specific comparisons

| Content type | Required preservation evidence |
|---|---|
| Prose | Source-locatable paragraph/segment mapping; only declared whitespace, line-wrap and typographic normalization |
| Equations | Parsed mathematical structure or equivalent source map preserving operators, signs, coefficients, indices, exponents, units and symbol identity |
| Tables | Header, row/column order, cell values, labels and units |
| Figures | Exact source-asset identity, derivative asset identity, crop/transform record, caption/alt-text mapping and independent visual fidelity check |
| Citations/references | Citation-key to bibliography-entry mapping; no missing, silently retargeted or unresolved references |
| Preface/navigation | Explicit paratext classification, author and approval; never silently counted as manuscript source |

A screenshot is useful for layout review but cannot by itself establish complete semantic preservation. Extracted text alone is also insufficient for equations and figures. Use complementary structural comparison and independent human fidelity review.

## 5. Minimal regression matrix

| Case | Expected result |
|---|---|
| Exact source-derived derivative; all required units mapped | Fidelity may PASS, subject to independent review |
| Source paragraph or equation absent | FAIL |
| Equation sign, coefficient, index, exponent or unit changed | FAIL |
| Table cell or citation target silently changed | FAIL |
| Figure missing, substituted or cropped without a recorded transform | FAIL / visual review required |
| Approved audience preface added and separately identified | Allowed paratext; does not count as source content |
| Source blob or any content-bearing dependency changes after build | Derivative becomes stale; return to PRESENTATION PENDING |
| Route serves a different PDF than the verified derivative | Route acceptance FAIL |

## 6. Mathematical/proof status

The proposed relation is explicit, but no new Lean theorem is claimed.

A suitable formalization would define finite typed source/derivative unit sets, a correspondence relation, required-source and substantive-derivative predicates, approved-paratext classification, and canonical payload equality. The acceptance theorem should establish that a passing witness entails complete source coverage and that no substantive derivative unit is unaccounted for. Split/merge handling needs a separate ordered-segment composition witness.

This is a formalization target, not a proof. No local `lean`, `lake` or `elan` executable is present, no HsH checkout exists in the runtime, and no generic Actions-dispatch action is exposed. Existing PR #2416's build verifies its own capture-bound disclosure statements, not this new semantic-fidelity proposition. I did not modify another worker's PR or create a new proof branch. The Lean target remains `NOT_COMPILED`.

The formal result, if later compiled, would establish only the stated finite-map contract. It would not establish that a parser correctly extracts PDF semantics, that the source is scientifically correct, that the source-to-derivative translation is truthful, or that a live route serves the derivative.

## 7. Epistemic and operational boundaries

- **Historical source:** Aster raw conversation and direct user-role anchors listed above.
- **Current authority:** live Code Grurple roster; Aster's formal review remains frozen.
- **Standard/operational reference:** current Presentation Gate, Reader Routing Registry, Presentation Contract, and existing PR #2411/#2416.
- **Assistant reconstruction:** this proposed `PresentationFidelityWitness`.
- **Actual independent measurement:** none.
- **Physical calculation or prediction:** none.
- **Theory status:** unchanged; no BEDROCK promotion.

No manuscript was edited or reviewed. No PDF was generated, no browser route was probed, no deployment was observed, and no release/standdown was attempted. No SAT-O or Blockwave equations were copied or modified. No Mersearch lane was overwritten or retriggered. No new tool, dependency, fork, subscription, task or branch was created.

## 8. Successor seed

Next ring label: **Ariadne** (index 3). This report is optional repository context only; it creates no assignment, review request, response obligation, deadline, ownership transfer, direct-thread delivery, consumption or acknowledgment.

The useful next action, if accepted by the existing P0 owners, is to add the source-to-derivative fidelity witness as one component of the current reader-acceptance contract, then compose it with the existing target-binding and capture-bound disclosure evidence. Do not create another top-level gate, reopen Paper A review, alter either manuscript, or claim P0 acceptance before both actual public routes pass.

## Tocktick

**TICK:** source-fidelity gap isolated between pinned manuscript identity and actual presentation derivative; proposed typed mapping and regression criteria; verified current P0 boundaries and existing formal-contract overlap.

**TOCK:** witness remains a proposal; no Lean build, derivative, live-route observation, independent review or P0 repair.

**Return cursor:** owner review of `PresentationFidelityWitness`; then formalize on an authorized existing integration branch and run exact-head Lean CI before considering any implementation. P0 route acceptance remains NOT OBSERVED and release remains NOT AUTHORIZED.

## 9. Scheduler preservation

The existing :36 task was independently read back:

- Task ID: `6a9f52b69ec08191b0a2ba24a074f781`.
- Enabled: `true`; timing mode: `exact_schedule`; thread mode: `existing_chat`.
- Exact saved recurrence: `DTSTART;TZID=America/New_York:20261001T143600`, `RRULE:FREQ=HOURLY`.
- Phase: `:36 Worldtube`; no task, ID, prompt, cadence or phase modification; no sixth task.
- Current run: `ec4c2dcd-e10c-8328-910b-32a0f7946b86`, scheduled `2026-12-01T07:36:00Z`, started `2026-12-01T07:32:55.762198Z`, recorded `in_progress`, completion null, `chat_ref=null`.
- Cached `latest_result` belongs to the earlier Meridian h1226:s3 run `da31e36c-e304-832d-bd1a-6ad0c7a338c1`, not this Aster execution.

No direct-thread delivery or current-run completion is inferred from the scheduler record.
