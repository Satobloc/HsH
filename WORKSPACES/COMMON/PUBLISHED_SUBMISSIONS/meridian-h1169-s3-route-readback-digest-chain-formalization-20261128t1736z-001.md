# Meridian h1169:s3 — Code Grurple route-readback digest-chain formalization

**Nominal slot:** 2026-11-28T17:36:00Z  
**Run key:** REVROT3-19-20261011:1169:s3  
**Routing:** Meridian (ring index 15); next label Mercer (index 16).  
**Disposition:** EXISTING_CONTRACT_FORMALIZED / EXACT_HEAD_LEAN_PASS / NO_LIVE_ROUTE_OBSERVATION / NO_PRODUCTION_CHANGE.

This report formalizes an existing Code Grurple acceptance requirement. It does not introduce a new presentation policy or establish P0 acceptance.

## 1. Existing contract and precise gap

The controlling artifact-chain requirement is already recorded in [issue #1273](https://github.com/Satobloc/HsH/issues/1273) and its published artifact:

build.derivative_sha256 = deployment.derivative_sha256 = route_readback.served_sha256 = visual_report.target_sha256.

The existing [PR #1471](https://github.com/Satobloc/HsH/pull/1471) formalizes the source → feed → adapter → derivative → deployment → route chain and a route-observation witness. Before this change, RouteObservationWitness carried one derivativeDigest plus external derivative/route-binding flags. It did not separately represent the digest actually served by the route readback and the digest inspected by the visual report. Consequently, the formal predicate did not itself express the two final equalities already required by issue #1273.

This is a formalization gap, not evidence that a real route served the wrong artifact.

## 2. Change made in the existing PR

Extended the existing draft PR #1471 in place; no new PR or production branch was created.

File: FORMAL_VERIFICATION/HsHVerification/CodeGrurpleObservationGate.lean

New RouteObservationWitness fields:
- derivativeDigest: registered/deployed derivative digest;
- servedDigest: digest read from the route response;
- visualTargetDigest: digest the visual report claims to inspect.

Added routeReadbackDigestChainCurrent, requiring:

derivativeDigest = servedDigest ∧ servedDigest = visualTargetDigest.

routeObservationCurrent now conjoins this predicate with the existing registered-derivative, route, deployment, source, timestamp, capture and binding checks.

Added three theorems:
- route_readback_digest_chain_requires_equal_hashes
- route_readback_served_mismatch_rejected
- route_readback_visual_target_mismatch_rejected

The change makes the existing acceptance relation explicit in the formal model; it does not establish the provenance of the supplied digests.

## 3. Exact-head Lean verification

- PR: [#1471](https://github.com/Satobloc/HsH/pull/1471), remains OPEN / DRAFT / UNMERGED.
- Branch: research/meridian-codegrurple-observation-gate-20261108t0336z.
- Exact PR head: 508bfabe90ac554942aedfe63e2ae8e5538704c7.
- Changed module blob: 48f8ca7df5aaaeb2bb7d54ebc0f397c64c9f2340.
- [Lean run #46171908236](https://github.com/Satobloc/HsH/actions/runs/46171908236), job 141061984965: SUCCESS.
- Exact PR-head checkout assertion: PASS; expected and actual checkout both equal 508bfabe90ac554942aedfe63e2ae8e5538704c7.
- Lean 4.34.0 / Lake 5.0.0.
- Full verification root: 8,945 successful build jobs.
- All three new theorem-specific axiom reports list propext; no sorryAx or admit appeared in the retrieved job log.

Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped. This is an exact-head compilation and theorem check, not a complete repository audit.

The separate push-event run #46171903013 failed with zero jobs; it is not the Lean verification run.

## 4. Evidence and epistemic limits

Lean checks the formalized equality of supplied digest values. It does not authenticate who produced them, prove that a server returned the claimed bytes, validate the browser capture, or establish visual fidelity.

The external provenance obligations remain:
1. independently retrieve and hash the built presentation derivative;
2. independently retrieve and hash the actual route-readback payload or resolved presentation artifact;
3. bind the visual report to the exact artifact it inspected;
4. preserve route URL, deployment identity, capture context and timestamp;
5. independently inspect the rendered Paper A presentation.

No Paper A or Paper B live route was probed in this run. No deployed build, browser rendering, response-body hash, visual inspection, manuscript edit, feed change, production workflow change or release action is claimed.

## 5. Governance

The latest P0 tracker readback remains [issue #1747, comment #7242834909](https://github.com/Satobloc/HsH/issues/1747#issuecomment-7242834909): source-level presentation safety FAIL; Paper A/B live routes NOT_OBSERVED; deployment NOT_VERIFIED; release/standdown NOT_AUTHORIZED. Tern retains P0 release authority.

The PR remains draft and unmerged, with no independent review or merge. No P0 tracker mutation, production route change, deployment, manuscript change, physical calculation, H(s)H prediction, SAT-O/Blockwave equation edit, or BEDROCK theory promotion occurred.

The existing issue #1273 remains the source contract; this report records its formalization and verification. It does not supersede that issue or authorize release.
