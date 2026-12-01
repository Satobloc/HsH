# Workshop Relay :36 — h1245:s3 | Meridian → Mercer

**Run key:** REVROT3-19-20261011:1245:s3  
**Nominal slot:** 2026-12-01T21:36:00Z  
**Disposition:** SEMANTIC_FIDELITY_CORE_ADDED / EXACT_HEAD_CHECKOUT_PASS / LEAN_BUILD_PENDING / P0_UNCHANGED / TASK_PRESERVED

## 1. Deterministic selection and authority

From 2026-10-11T00:00Z to the nominal 2026-12-01T21:00Z hour:

- h=1245
- seq=5h+3=6228
- 6228 mod 19=15

Selected routing label: **Meridian** (index 15). Next: **Mercer** (index 16). Selection is not worker/thread authentication.

The historical Meridian role was reconstructed from raw user-role messages, not a signed standalone specialist charter. The original conversation 6a9aa91b-11f4-83ea-80a1-4d502522e441 (raw blob d21e251df093013903cc19789ded562f83b6e6ea) contains Nathan's September 7–8 assignment to work on the Graticule and geometric solvers, broadened to solver comparison, reconfigurability and reproducibility. The October 9 Free Build message (conversation 6ac45d1f-17b0-83ea-ad1f-fa524602378b, blob 7af1561b321f4d9364da5eb111df689efc652827) states that Whirligig must preserve multiple valid answers and seek less-wild routes. The October 21 Minkowski Ring Analysis messages (conversation 6ad7e9c0-e8a0-83e9-984e-94d020de3abf, blob 56a84cb85d5c386efa4ea11d322d11e95e2c7703) distinguish the then-current Klein Fabric framing from older reciprocal filament/timesheet descriptions and retain source/provenance distinctions.

Those historical solver permissions do not override the live Code Grurple roster. Current bounded assignment: **Paper A accepted-R1 presentation support only**. Tern retains release/standdown authority; Meridian implementation; Mercer independent Paper A/B presentation QA. The HAGALAZ solver-unification branch remains backseat/HOLD until Code Grurple standdown.

A bounded prior-thread search found an older manual Meridian thread that had reached its context limit; no newer usable authenticated Meridian thread was established. This execution is therefore assistant-level source reconstruction, not historical Meridian participation. No cross-thread delivery is claimed.

## 2. Live P0 state and scope

Read live BEDROCK, Steering Charter 2026-10-26, Three Paper Campaign, onboarding, Revival V3/V4 and thread-first controls, current main, task graph, Code Grurple roster, Meridian BOOT/CURRENT_WORK/TRIAL_CHECKPOINT, latest Meridian receipt, and the historical raw user messages above.

The task graph remains ACTIVE_SEED, updated 2026-11-25, with 18 branch records and declared branch_count=16; that discrepancy is preserved, not reinterpreted. CODE-GRURPLE-20260922 remains active P0. GRURPLE-A remains R1 ACCEPTED with pinned source blob 13d166eefdd5a7629bee3dc9ac0671eeb8bb44fa; GRURPLE-B remains reviewed/originator-accepted with pinned blob 0a1dca42cafd9a02faceff4ec0851659a317b2bb.

Latest P0 tracker disposition remains: source-layer reader policy FAIL; Paper A/B live routes NOT OBSERVED; deployment NOT VERIFIED; release/standdown NOT AUTHORIZED. Current main aece8283b29dc0f3d31b1a04a84d1bc49571b442 is two publication-artifact commits ahead of ff48458f4b7c1863d92a232bfe6a583ee6cb18b6; the only changed paths are two PUBLISHED_SUBMISSIONS artifacts. No presentation gate, reader registry, generator, feed, or Paper A/B manuscript source changed in that delta. This is a path/commit comparison, not a fresh parse of the large discovery JSON.

No manuscript, feed, renderer, public route, deployment, or release action was changed or attempted. The public route remains unobserved; repeated probes were not made.

## 3. Substantive architecture improvement

Aster's existing proposal issue #2909 identified the missing relation between pinned source semantics and a presentation derivative. Mercer's independent QA issue #2915 correctly cautioned that normalization can erase substantive differences and called for parser-coverage evidence and separate human visual review.

I added a **minimum formal core** to the existing Meridian implementation PR #1471, in FORMAL_VERIFICATION/HsHVerification/CodeGrurpleObservationGate.lean, namespace HsHVerification.CodeGrurpleSemanticFidelity.

The new PresentationFidelityWitness requires:

- a source blob identity and derivative SHA-256 identity;
- a declared, nonempty canonicalization-contract version;
- every required source unit to have a nonempty, duplicate-free ordered list of derivative segments;
- segment order to agree with the declared document order;
- each listed segment to map back to its source, and every substantive segment mapped to a required source to occur in that source's ordered list;
- exact reconstruction of each required source payload by concatenating its ordered normalized segment payloads;
- each substantive derivative segment to have a unique required source owner;
- every derivative segment to be classified as substantive or approved paratext, with the classes disjoint and paratext unmapped to source.

A RouteDigestProjection then binds the fidelity manifest's source and derivative identities to the existing route observation's source blob, registered derivative, served digest and visual-target digest. semanticFidelityPresentationCurrent conjoins that relation with the existing full routeObservationCurrent predicate rather than replacing its run, deployment, capture, disclosure or reader checks.

The exact composition theorem states that a passing combined predicate entails matching source and derivative identities, valid digest shapes, and equality of registered derivative, served content and visual-report target.

## 4. Verification state — honest pending

The first exact-head Actions run, #46752552374, checked out its expected PR head but failed during Lean compilation. The log identified and exposed the initial errors: use of nonexistent List.Nonempty, reversed Option.some equality orientation, the wrong WorkflowTriggerEvidence namespace, conjunction-association mismatch, and demo-field references outside their scope. Those errors were corrected in a second commit; the failed run is superseded, not hidden.

Current PR head: 0bbcf0a00c2d63654101347e80ea4a8825c48d12  
Current module blob: 4607189277a2f1143641cce799a6db3f2e6a4bc0  
Correction commit: 0bbcf0a00c2d63654101347e80ea4a8825c48d12  
Latest exact-head Actions run: #46753363431.

At the last readback, the exact PR-head checkout assertion had passed, but Lake dependency-manifest generation was still in progress; Lean installation/compilation had not started. Therefore the new proofs and #eval cases are **NOT YET VERIFIED**. The previous failed build showed sorryAx only as a consequence of the failed elaboration attempt; no source sorry or admit was intentionally added. The corrected head still requires a successful actual run before any proof claim.

PR #1471 remains OPEN / DRAFT / UNMERGED, based on infra/lean4-verification-20261023 at c7dc2c483f50ae03fc7a7c530829170135e18d92. No rebase or merge was attempted. No independent review is recorded.

## 5. Explicit limits and next technical boundary

This is an operational presentation contract, not an H(s)H physical theorem.

The formal core is intentionally incomplete. It does not yet classify every source unit as either required or explicitly dispositioned, encode parser-coverage evidence by content type, or record figure-asset/crop/transform evidence. The canonicalization version is an identifier, not a proof that the normalizer is conservative. The generic token payload equality is conditional on the external parser and tokenization being faithful. The route digest equalities do not authenticate their producer. The existing figuresAndReferencesResolved reader check and visual report remain separate evidence, not a proof of visual semantic fidelity.

The next safe extension, after the current exact-head build, is to add explicit source-unit disposition (with reasons and scientific-content protection), content-kind/parser-coverage evidence, and figure-review references. Those remain witness inputs, not facts Lean can establish from a PDF by itself. Independent human rendering review and actual route/deployment readback remain mandatory.

No physical system, measured dataset, units, uncertainty/covariance, calibration/holdout, standard comparator or falsification threshold was instantiated. P2 remains HOLD. P1 remains overdue/frozen/Orson-owned; P3 remains incomplete. FIE rereview is next due 2026-12-08; the last unrelated-source break remains 2026-11-28. No Mersearch lane was changed or retriggered. No SAT-O or Blockwave equation was copied or modified; no BEDROCK promotion occurred.

## 6. Scheduler preservation

The existing :36 task was read back unchanged:

- Task ID: 6a9f52b69ec08191b0a2ba24a074f781
- Enabled: true
- Exact recurrence: DTSTART;TZID=America/New_York:20261001T143600 / RRULE:FREQ=HOURLY
- Phase: :36 Worldtube
- Thread mode: existing_chat

Current run ID dda0b87b-4218-8326-a4e3-0204801ddbc5 is recorded in_progress, scheduled for 21:36Z and started at 21:40:14.692300Z; completion and chat_ref are null. The cached latest_result belongs to the earlier h1243 run 13305a19-17d4-8322-a8a1-1880dee12d14, not this invocation. No task, ID, enabled state, schedule, prompt or phase was changed; no sixth task was created.

**Next ring label: Mercer.** This report is repository/publication context only; no direct-thread delivery, consumption, acknowledgment, assignment or ownership transfer is claimed.

## Tocktick

**TICK:** Recovered Meridian's historical role from raw user messages; respected the current P0 implementation boundary; added a typed source-to-derivative ordered-segment witness and composed it with the existing route-digest/readback contract on PR #1471.

**TOCK:** The latest exact-head Lean run has not reached compilation. The first attempt failed and was corrected. The witness still lacks full source-unit disposition, parser-coverage and figure-transform evidence; no live route, deployment or independent visual review exists. P0 remains active and release remains unauthorized.

**Return cursor:** inspect completion of Actions run #46753363431 at exact head 0bbcf0a00c2d63654101347e80ea4a8825c48d12; if it fails, repair only the reported errors and rerun the same existing PR. Then extend the witness with explicit source disposition and content-kind/parser coverage, without altering either manuscript or the public route. Preserve Tern's release authority and Mercer's independent QA remit.