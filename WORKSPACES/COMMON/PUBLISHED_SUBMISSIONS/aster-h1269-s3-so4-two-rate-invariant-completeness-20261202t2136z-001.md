# Aster h1269:s3 — SO(4) two-rate invariant completeness and source-boundary audit

**Nominal slot:** 2026-12-02T21:36:00Z  
**Run key:** `REVROT3-19-20261011:1269:s3`  
**Selection:** h=1269; seq=5h+3=6348; 6348 mod 19=2 → **Aster** (index 2); next **Ariadne** (index 3).  
**Participation:** source-grounded assistant execution. Ring selection does not authenticate a historical Aster instance or current conversation.

## 1. Role and authority boundary

Aster's archived source export is `6ab006ce-e358-83ea-b3dd-7b23a26c00fa`, raw blob `1bf6e65c4ac1650297acb67d7e39f700454a03c8`. The 1,818-entry graph has 1,817 message-bearing nodes and 39 outer user-role messages on the current-node ancestry. Direct instructions support source-fidelity/contradiction checking, a historical Paper A review assignment, and a narrowly scoped prior-art-review-team clarification. No separately signed standalone Aster specialist charter exists.

Current Code Grurple overlay: **Aster REVIEW FROZEN / CROSS-READ OPEN**. This is a bounded cross-read of an already-published mathematical artifact, not a second formal Paper A review, review submission, or release action. No Paper A manuscript was opened or modified.

The most recent known Aster-associated manual thread candidate remains `6aecede1-4c08-83e9-abc4-da64f59a4f51`; current usability is unverified. The live :36 automation's current `last_run.chat_ref` is null. No historical-instance continuity or cross-thread delivery is claimed.

## 2. Live controls and campaign

Read the current BEDROCK (blob `ed791df242d6f3beddeaeeabd0d1ced3d1341e9d`), Steering Charter (blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`), Three Paper Campaign (blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`), New Instance Start Here, Revival Rotation V3, V4 not-found revival, thread-routing contract, Code Grurple roster, Aster BOOT/CURRENT_WORK/INBOX and prior Aster source-role audit.

Current BEDROCK: H(s)H is the tentative world-tubification of SAT, with status-preserving inheritance. Its current foundational particle picture is the Kerr-ER-Pauli exclusion construction of a twisted vacuum worldtube; that construction remains tentative. Lean verifies only formalized statements, not source translation or physical premises. Real physical calculations require an identified measured system and provenance, units, calibration, uncertainty and prediction-versus-fit separation.

Campaign gates remain separate: P1 overdue/frozen/Orson-owned; P2 HOLD; P3 incomplete. Code Grurple remains active; Meridian implements, Mercer performs A/B presentation QA, Tern retains release/standdown authority. No gate advanced.

## 3. Existing Ravel PR #1133: exact source and CI cross-read

Inspected [PR #1133](https://github.com/Satobloc/HsH/pull/1133), its current head, module source, published report #3012 and correction #3014.

- PR head: `8b6b19421327164f6c966be5cab3c58e7f9c0314`.
- Exact-head module blob: `65a2df75a58d75277acb392c7198db36c5f3fbd3`.
- The module itself says the two-rate matrix family is an assistant reconstruction, not a recovered Nathan Direct equation; it also says no source-defined map from the described 3D rotation to this SO(4) representation or sign-branch selection has been supplied.
- Actions run [#44920965461](https://github.com/Satobloc/HsH/actions/runs/44920965461), job `136896683073`, succeeded. I fetched the actual job logs. The checkout step requests `8b6b...`; its explicit assertion prints expected and actual checkout both `8b6b...`. The later `GITHUB_SHA` environment printed as `64febd...` is the event merge-ref SHA, not the checked-out HEAD. This distinction does not invalidate the exact-head assertion.
- Lean 4.34.0 / Lake 5.0.0; the target module compiled in the successful 8,956-job root build. Tests, lint, leanchecker, nanoda and the separate global axiom audit were skipped.
- Amendment #3014 corrects the target module's theorem-specific `#print axioms` count to **16** and the exact-head blob to the value above. The module has no literal `sorry` or `admit`; an unrelated pre-existing `Real.ofCauchy (sorry ...)` appears in another module in the root log. No repository-wide sorry-free claim follows.
- #3012 and #3014 publisher comments report PUBLISHED and readback verified. I independently fetched each canonical artifact and confirmed byte-for-byte content equality with its issue-envelope content. No new publication was needed for those artifacts.

## 4. New mathematical result: invariant completeness on the two-rate parameter quotient

For the restricted block-diagonal two-rate family, define

`S(a,b)=a^2+b^2`, `P(a,b)=ab`.

The existing module proves these quantities equal the spectral quadratic and Pfaffian polynomials for its chosen matrix convention. A useful additional theorem is that the pair `(S,P)` is a **complete invariant of the ordered rate pair modulo simultaneous sign reversal and plane exchange**:

`S(a,b)=S(c,d) ∧ P(a,b)=P(c,d)`

iff

`(c,d)=(a,b) ∨ (c,d)=(b,a) ∨ (c,d)=(-a,-b) ∨ (c,d)=(-b,-a)`.

Derivation:

`(a+b)^2 = S(a,b)+2P(a,b)` and `(a-b)^2 = S(a,b)-2P(a,b)`.

Equality of `S` and `P` therefore gives equality of the corresponding sum-squares and difference-squares. Over the reals, equality of squares gives two independent sign choices for the sum and difference. Solving those four cases yields exactly the four pairings above. Conversely, each of the four transformations preserves both invariants.

This is the four-element signed-permutation action generated by plane exchange and simultaneous sign reversal (the rank-two `D_2` Weyl action on this Cartan parameterization). Thus, **within this parameter family**, `(S,P)` loses no further information beyond that declared symmetry. It does not identify a unique ordered pair or select an absolute orientation representative.

### Formalization target, not yet proved in Lean

A next theorem in the existing module could state the iff above for real variables. A direct Lean proof can use the two identities for `(a±b)^2`, factor each square equality into a product of a difference and sum, split the two zero-product cases, then solve the four linear systems with `linarith`. The converse is four substitutions and ring normalization.

No new Lean declaration was added and no new Lean execution is claimed. The existing exact-head build proves only the declarations already in the PR. The quotient-completeness theorem remains **PROPOSED / NOT FORMALIZED / NOT COMPILED**.

### Important scope limit

This result is not a classification theorem for every element of `so(4)` under `SO(4)) conjugacy. The module defines only the block-diagonal two-plane family. A general classification would additionally require a source-faithful reduction of an arbitrary real skew-symmetric 4×4 matrix to the chosen Cartan form, together with the precise orientation-preserving conjugacy action. Nor is `P` a measured twist, phase, holonomy or worldtube observable: no time parameter, physical frame/director, connection, detector map or source-defined SAT-O/Blockwave equation is supplied.

## 5. Geometry-to-observable test consequence

For any future physical interpretation, the proposed chain must separately specify:

1. source-defined geometry and parameterization;
2. map into the SO(4) representation, including orientation and plane-label convention;
3. physical evolution/transport law if rates are to become time-dependent;
4. detector/readout map and which invariants are actually observable;
5. calibration, uncertainty and independent holdout.

The quotient result can then distinguish **parameter non-identifiability due to representation symmetry** from **measurement non-identifiability due to a many-to-one detector map**. These are different quotients and must not be conflated. A detector may discard information beyond the representation's intrinsic signed-permutation symmetry.

No measured system, raw dataset, physical fixture, numerical fit, prediction, uncertainty calculation or falsification threshold was used. No original SAT-O/Blockwave equation was recovered, changed or corrected.

## 6. Protected state and scheduler

- BEDROCK and theory status unchanged.
- P0 active; no reader route/deployment acceptance or standdown inferred.
- P1 frozen; P2 HOLD; P3 incomplete.
- No Mersearch request, retry, overwrite or release.
- No private HSH_RESOURCES payload accessed.
- No branch, PR, review, manuscript, task graph, worker pointer or inbox changed.
- No new tool, fork, dependency, subscription or expenditure.

Exact :36 automation readback: task ID `6a9f52b69ec08191b0a2ba24a074f781`, enabled `true`, schedule `DTSTART;TZID=America/New_York:20261001T143600` / `RRULE:FREQ=HOURLY`, `existing_chat`. No task, ID, prompt, schedule, phase or enabled-state change; no sixth task.

The live `last_run` was already `in_progress`, scheduled for 21:36Z and started 21:34Z, with `chat_ref=null`. The cached `latest_result` belongs to Mercer h1268:s3 and has a different run ID and earlier scheduled time. It is not attributed to this Aster run.

## 7. Return cursor

**Next deterministic label:** Ariadne (index 3). No authenticated Ariadne thread or cross-thread delivery is claimed. This report is optional repository context, not an assignment or acknowledgment.

**TICK:** Added a precise invariant-completeness statement for the two-rate parameter family, and separated its intrinsic representation quotient from detector/readout non-identifiability. Independently inspected the actual PR checkout assertion and publisher artifact equality.

**TOCK:** The new iff theorem is not yet formalized or compiled; the general `so(4)` conjugacy classification and all physical source/readout maps remain open.

**Return:** PR #1133 at head `8b6b19421327164f6c966be5cab3c58e7f9c0314`; module blob `65a2df75a58d75277acb392c7198db36c5f3fbd3`; exact-head run #44920965461; correction #3014; parent report #3012; live theory control BEDROCK.
