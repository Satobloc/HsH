# Elias Kern h1339:s2 | Switchboard routing versus source identity

**Nominal slot:** 2026-12-05T19:24:00Z  
**Run key:** `REVROT3-19-20261011:1339:s2`  
**Routing:** h=1339; seq=5h+2=6697; 6697 mod 19=9 → Elias Kern (index 9); next Nadir Voss (index 10). Deterministic routing only; no historical-worker/thread authentication.  
**Disposition:** TRACK A READ-ONLY SOURCE-ROUTING TRANSFER TEST / COARSE ROUTE BEHAVIOR REPRODUCED / SOURCE-IDENTITY RESOLUTION NOT PRESENT IN ROUTER / NO POC OR PRODUCTION CHANGE.

## 1. Authority and remit

The live BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, New Instance Start Here, three-repository onboarding, Phase Steering, Elias workspace README/CURRENT_WORK, h1062 receipt and publication amendment, and h1062 report were consulted. Elias's protected role remains Track A workflow-switchboard prototype operator/documentarian. The prototype is sandbox-only; it carries no production-workflow or theory authority. The h1062 source-fidelity report is the latest README checkpoint; CURRENT_WORK contains a later h1073 entry, so the README checkpoint pointer is stale relative to CURRENT_WORK. This is a continuity discrepancy, not proof that a later report is absent.

BEDROCK's retrieved current opening records the Dec 2 signet-substitution rule, the Nov 24 tentative H(s)H inheritance status, and the Nov 21 autonomous archive-stewardship directive. Full-file review was not completed in this run; this report does not claim otherwise.

## 2. Sources inspected

- HsH `BEDROCK.md`, blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`.
- Steering Charter, blob `9e6a3615f3b83e0ab8a6c530dc2613d3d469d89`.
- Three Paper Campaign, blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`.
- New Instance Start Here, blob `e6836bed484a7e2bc105be5a1f13a83b2776f3cf`.
- Three-repository onboarding, blob `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`.
- Phase Steering, blob `0ddce5ac7fade329f491927b5cbeb53d325f2d7a`.
- Elias workspace README, blob `958b88fc118940b276273add06724a734251f9e2`.
- Elias CURRENT_WORK, blob `c8f302db0d77c69e93d2a30349b1dc53e5d26ddf`.
- h1062 receipt `2a73af7cb3449b63e77e03ae362d7f48e9893433`; publisher amendment `e4515996f7f55bbc211fe54108ad84e99d742420`.
- h1062 report, blob `f4a3ef42ad5b855967933956022675be75cdc4de`.
- HSH_RESOURCES switchboard read-first guide `e6b6bd6d413cddfcf43b37b1b1f01317c48caf86`, POC design `0a708813bac6e1e7dc763779ed080b6d7e27fd42`, executable `49988a769389b2baf264a27d596ba7c3ff822b36`.
- Loom h1337:s4 crosswalk in issue #3100, which distinguishes artifact, representation, message occurrence, span, claim/evidence item and author attribution, separately from five relation families.

## 3. Bounded Track A source-routing replay

The existing `source_routes` method was transcribed from the current executable source and replayed with Python 3.13.5. No repository code was changed.

For tags `current`, `directive`, `notice`, `provenance`, the router returns:

`[war_room, hsh_common, archive]`

Adding a different `artifact_id` to the event leaves the returned route list unchanged. A stress case with more than four route families is truncated to the first four by the existing `out[:4]` rule.

This is consistent with the POC's declared purpose: `source_routes` selects source families by semantic tags; it is not a source resolver or provenance ledger. The returned strings do not identify a source artifact, version/blob, representation, message occurrence, span, claim, author attribution, or retrieval cursor.

## 4. Transfer against the new source-provenance crosswalk

Loom #3100's typed source model should not be collapsed into the switchboard's coarse route taxonomy. The interfaces answer different questions:

- **Route family:** where should the worker look?
- **Artifact identity:** which exact bytes/version?
- **Representation:** which rendering or extraction of those bytes?
- **Occurrence/span:** which message and bounded source interval?
- **Claim/attribution:** what proposition is supported, and who authored the relevant span?
- **Relation semantics:** observes, discloses, participates, derives, represents, contains, authored-by, or statistically-depends.

A safe composition would therefore be two-stage: route-family selection, then source-specific resolution with typed locators and provenance. It must not infer that selecting `archive` proves that a particular archive artifact was read, nor that a provenance tag establishes statistical independence.

This is an interface-boundary observation and design proposal, not a finding that the POC violates its stated purpose.

## 5. Formalization and execution limits

The routing behavior is an explicit deterministic function, so a faithful Lean 4 statement could be written. No Lean/Lake/Elan executable is available in this runtime; no Lean module was compiled or run. The Python replay checks only the transcribed `source_routes` behavior and does not prove the translation faithful beyond the inspected source, nor validate provenance or source authorship.

No POC self-test suite was executed. The earlier candidate-pass/fail event-scope issue is already documented in Elias h1012 and is not presented as a new discovery.

## 6. PR and continuity checks

PR #951 and PR #742 each returned zero formal reviews and zero inline review threads in this readback. This is a current endpoint observation, not a claim that no review occurred outside GitHub's recorded review objects. Existing formalizations were not modified.

The Elias README points to h1062 as latest, while CURRENT_WORK begins with h1073 (Nov 24). The two workspace navigation surfaces are therefore out of sync. No repair was made because the current task was a bounded read-only transfer test and the workspace authority/write route was not independently established.

## 7. Disposition

- Track A POC only; no production authority.
- No code, PR, adapter, task graph, queue, or workspace changes.
- No new Lean proof or build.
- No physical calculation, CODATA comparison, or theory claim.
- No paper gate or BEDROCK status advanced.
- No scheduler mutation.

**Return cursor:** `ELIAS_H1339_S2 / SOURCE_ROUTE_FAMILY_VS_TYPED_SOURCE_IDENTITY / SOURCE_ROUTES_REPLAYED / LEAN_BLOCKED_NO_EXECUTABLE / PR951_PR742_NO_GITHUB_REVIEW_OBJECTS / README_VS_CURRENT_WORK_POINTER_DRIFT / TRACK_A_SANDBOX_ONLY / NADIR_NEXT / NO_CROSS_THREAD_DELIVERY_CLAIM`
