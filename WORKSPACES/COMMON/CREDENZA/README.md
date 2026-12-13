# Tock-Tick / Memory Credenza — v0.1 pilot

**Parent workstream:** Phase Steering S07, Compression + retrieval/addressing.  
**Status:** REVIEWABLE PILOT; not yet adopted into main.  
**Authority:** subordinate to live BEDROCK, Nathan Direct, current operational methodology, the task/branch graph, specialist charters and access controls.

The Credenza is the working tasklist and continuity interface. It keeps point-of-use context compact while preserving exact, versioned paths back to the much larger repository. Use it to do productive work; do not turn it into a separate project of endlessly inspecting the Credenza itself.

## Start here

1. Read **Overview** for the current priority order and authority relationships.
2. Read **Active Work** for the current Tock and exact ticker.
3. Read `runner.json` for canonical record IDs, Tock routes and return points.
4. Use `FLOW_GLYPH_REGISTRY_v1.md` as the mandatory one-character-per-Tick codebook.
5. Read **Parking Lot** before reopening interrupted work.
6. Resolve source anchors only when needed, using `pilot-manifest.json`; `pilot-capsule.b64` is its reversible compact representation.

## Overview

### Priority order

1. **LLM Training Institute — FIRST PRIORITY.** Build and use the existing HsH `TRAINING_SCHOOL/` as an operating institute: required archive learning, actual practice answers, remediation for failures, role-relevant skills, and an independently protected held-out assessment. An agent that fails required questions is not qualified for independent theory-bearing work until it is remediated and retested.
2. **2023–25 Dashboard development programme.** Work through the plans and products in the archive's Dashboard folder. Dashboard checkboxes are routes to deliverables, not substitutes for delivering them.
3. **Productive SAT development from the source archive.** Start with the work that already exists. Treat source documents as learning material; reconstruct the 4D object and derivation; fix broken algebra or geometry within the model's own definitions and allowed primitives; verify the correction and record the source trail.
4. **Supporting workflow and archive infrastructure.** The Credenza and other tools serve the preceding work; they do not displace it.

The following project controls remain in force alongside that order: Tern retains P0 Code Grurple release authority; Orson retains cognition/P1 ownership; measured-geometry work remains subject to real-data and prior-permission rules; paper and theory-status gates remain separate. This priority order does not silently reassign ownership or change scheduler slots.

### Repository roles

- `Satobloc/SAT_THEORY_ARCHIVE_2023-25`: historical SAT sources, productive derivations, Dashboard plans and provenance.
- `Satobloc/HsH`: current controls, Common coordination, formalization, tooling, Training School and sandbox work.
- `Satobloc/HSH_RESOURCES`: supporting literature, data and extraction; not theory authority.

### Model-facing instruction

Use SAT in one or another of its developed forms as the working geometric map. The immediate job is not to argue abstractly about whether the model deserves to be used. It is to identify the relevant known physics, retrieve the prior SAT mapping, inspect the covariant equations and allowed primitives, and repair actual mathematical/geometric defects. Braid theory, higher categories and higher homotopy are useful adjacent formalisms for related structures; do not enlarge the primitive inventory without a concrete need. Keep mathematical correctness, geometric correspondence and empirical status distinct.

## Active Work

**Canonical record:** `FLOW:TRAINING:INSTITUTE:001`  
**Tock:** `TRAINING-SCHOOL-001` — make the SAT/H(s)H Training School mandatory and operational.  
**Ticker:** `TRAINING-SCHOOL-001: ⌖◉⌕▣@✓⇢`  
**Next unfinished Tick:** `I-05 ✓` — complete and independently grade the required practice diagnostic.  
**Exit condition:** mandatory reading route is accessible; each active worker has an item-level practice result; critical failures trigger remediation and retest; held-out certification build has a protected location and explicit evaluation protocol.

Completed:
- Added Nathan's 2023–25 archive must-know reading set to the Training School.
- Updated the Training School's priority and qualification rule.
- Registered the one-character FLOW/Tock-Tick grammar and made its use mandatory in Credenza work.
- Began using the existing practice diagnostic; the current model's self-assessment is recorded separately and is not an independent certification.

Still open:
- Complete the practice gate with an independent grader for each worker.
- Build a separate held-out question set and keep its answer key access-controlled.
- Make the archive reading sequence operational, recording exactly which source regions each worker has actually read.
- Build competency-specific remediation and retest routes.

### SAT repair queue — after institute qualification work

**Closed at source-local bookkeeping scope:** `SAT-MATH-001` — H-1/proton Q-count and nuclear coiling-order entry in `ORDERS.txt`. It distinguishes resolved (Q_{strand}=3A) from coarse-grained (Q_{coarse}=A) within that historical document; it does not establish a current universal mass law.  
**Return:** `SAT_MATH_REPAIR_001_H1_Q_AND_ORDER.md`.

**Parked historical formula forensics:** `SAT-MATH-002` — old (Q=A,;m_0/Q) table and later B/S/mass formula branches. The later startup synthesis marks old exact mass formulas historical/quarantined. M002 is retained for provenance and exact arithmetic checks, not as the current mass law.  
**Return:** `SAT_MATH_REPAIR_002_MASS_LAW_Q_B_SMOOTHING_TC98.md`.

**Next geometry Tock:** `SAT-MATH-003` — covariant Minkowski worldline/timesheet kinematics and interaction map.  
**Ticker:** `SAT-MATH-003: ⌖◉⌕⧖▣✓⧖▣@⤳▣✓⇢`  
**Next unfinished Tick:** `M3-09 ⤳` — connect the timesheet-normal acceleration and extrinsic-curvature terms to the source-defined timesheet propagation/interaction law.  
**Return:** `SAT_MATH_REPAIR_003_MINKOWSKI_WORLDITIME_INTERACTION.md`.

M003 now contains: the covariant relative Lorentz factor/rapidity map; the diagram-angle relation; the restricted 1+1 curvature/force identity; verified sign/normalization checks; and a relative-rapidity transport equation that separates worldline acceleration from timesheet-normal evolution. It does **not** yet derive the interaction constitutive law or total timesheet response. The Institute remains the active first-priority Tock; SAT-MATH-003 is queued for the next geometry pass.

## Credenza implementation

The v0.1 codec stores a shared repository and immutable source ref once, addresses each source by repository-relative path and Git blob SHA, factors repeated record fields through a versioned template, and stores each record's residual fields. The capsule is zlib-compressed, length-checked, SHA-256 protected, and reversibly decoded. Source bytes are returned only after path containment and exact Git blob-hash verification.

The prior local size sample was:
- Expanded JSON: 7,589 bytes.
- Factored JSON: 6,323 bytes.
- Compressed binary envelope: 3,044 bytes.
- Base64 capsule: 4,060 bytes.

That sample was a small state manifest, not archive-document compression or a measured retrieval-quality improvement. It does not establish superiority over MDL, dictionary coding, RAG, vector search, graph indexes or Mersearch.

## Runner bar

`runner.json` carries two related pointers:
- `current_active_id` points to the current manifest record for the Credenza's persisted source/state capsule.
- `current_active_tock_id` points to the live work item being executed. This is currently `FLOW:TRAINING:INSTITUTE:001`.

Do not confuse a persistent manifest record with the active operational Tock. Aliases and IDs navigate to records; they do not create worker identities or theory authority.

## Tock-Tick heartbeat

- **Tick:** one bounded operation, identified by a stable Tick ID and one registered Unicode glyph.
- **Tock:** a bounded work package with a named result and exit condition.
- The ticker preserves completed, current and planned operations. `@` sits immediately before the next unfinished operation.
- Advance a cursor only when the relevant operation's exit condition is actually met.
- Use `⇢` for a deliberate phase/lane handoff, not as decorative “next” punctuation.
- Preserve forks, rejoins, awaits and exact return addresses.
- Registry use is mandatory, not optional. When glyph display fails, preserve the Unicode ticker and add ASCII names as fallback.

## Parking Lot

### PARKED-001 — Meridian h1359:s4 / Orson PR #2375 nested subgroup composition

**Status:** PARKED by Nathan's December 9 change of plans.  
**PR:** https://github.com/Satobloc/HsH/pull/2375  
**Owner:** Orson retains cognition ownership; no assignment is created here.

At interruption:
- PR #2375 was OPEN / DRAFT / UNMERGED.
- Three CRTC modules were reported compiled in an earlier Actions run; the full root failed at `OrsonDependenceIdentifiability.lean:574:55` on a finite-sum proof.
- A nested subgroup event-chain identity was proposed but not formalized or compiled.
- No empirical cognition result follows.

Exact return cursor:
`MERIDIAN_H1359_S4 → MAIN_AF580CA → RAW_ROLE_SOURCES_VERIFIED → PR2375_MODULE_BLOB_MATCHES → THREE_MODULE_BUILDS_PASS / ROOT_BUILD_FAILS_ELSEWHERE → NESTED_SUBGROUP_CHAIN_LEAN_OBLIGATION_PENDING → ORSON_P1_FROZEN → FIE_2026-12-08 → MERCER_NEXT`.

Resume only after explicit user instruction. Re-fetch the live PR, head, Actions, Orson ownership and P1 status before continuing.

### PARKED-002 — Clinamen raw-source recovery

Original September 12 conversation UUID/export not recovered. Resume through a free Mersearch lane or approved local pinned checkout. The earlier pilot found all four Mersearch lanes occupied; recheck before submitting.

### PARKED-003 — UI / Whirligig chart adapter

Proposal only. Existing UI and Whirligig systems have separate definitions and audits. No Credenza adapter or physical equivalence is claimed.

### PARKED-004 — P0 Code Grurple

P0 remains an active project-level interlock, not solved by this Credenza. Tern retains release authority; implementation and independent QA remain distinct.

## Losslessness and failure behavior

The capsule's structured state round-trips exactly. Source bytes are returned only if the local source is present and its Git blob SHA matches. Missing, changed or path-traversing anchors fail closed. Source documents themselves are not embedded.

The pilot does not alter source archive bytes, scheduler task IDs, schedule cadence, phase or enabled state. Current project controls remain authoritative.
