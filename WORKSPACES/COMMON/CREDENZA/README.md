# Tock-Tick / Memory Credenza — v0.1 pilot

**Parent workstream:** Phase Steering S07, Compression + retrieval/addressing.  
**Status:** REVIEWABLE PILOT; not yet adopted into main.  
**Authority:** subordinate to live BEDROCK, Nathan Direct, Steering Charter, Three Paper Campaign, task/branch graph, specialist charters and access controls.

The Credenza is a small, persistent interface to a much larger repository. It keeps point-of-use context compact while preserving exact, versioned paths back to source material.

## Start here

1. Read **Overview** below for the larger project and its priority relationships.
2. Read **Active Work** for the one bounded task currently being pursued.
3. Read **Parking Lot** before resuming interrupted work.
4. Read `runner.json` for compact aliases and the live Unicode ticker strings.\n5. Use `FLOW_GLYPH_REGISTRY_v1.md` as the mandatory one-character-per-Tick codebook.
6. Resolve source anchors only when needed, using `pilot-manifest.json`. The capsule is `pilot-capsule.b64`.

## Overview

SAT/H(s)H is a distributed research, reconstruction, provenance, tooling, archive, benchmarking and sandbox-theory programme. Source fidelity, mathematical verification, empirical validation, independent review and publication acceptance remain distinct.

Repository roles:
- `Satobloc/SAT_THEORY_ARCHIVE_2023-25`: historical SAT sources, provenance and genealogy.
- `Satobloc/HsH`: current controls, Common coordination, formalization, tooling and sandbox work.
- `Satobloc/HSH_RESOURCES`: supporting literature, data and extraction; not theory authority.

Project-level priority pointers:
1. **P0 Code Grurple:** emergency reader/presentation interlock; Tern retains release authority.
2. **P1 cognition:** Orson-owned; frozen / not ready pending genuine documented research.
3. **P2 measured geometry:** HOLD until a real system, data, units, provenance and uncertainties are available.
4. **P3 full SAT/H(s)H reconstruction:** incomplete; separate source, review and reader gates.
5. **S07 compression/retrieval/addressing:** existing workstream. This pilot is a bounded implementation experiment, not a change to the project priority stack.

The September 12 Clinamen check-in is a recovered assistant-authored concept record; the original raw conversation identity remains unrecovered. Its core proposal is shared-corpus addressing plus an exact residual, multiple admissible charts, and adding address dimensions only until resolution is unique. The old record explicitly had no implementation or benchmark.

## Active Work

**ID:** `FLOW:S07:CREDENZA:PILOT:0001`  
**Status:** ACTIVE / PILOT / REVIEWABLE  
**Origin:** Nathan's direct December 9 instruction: use the Credenza as the working tasklist, put the Training School first, and execute SAT corrections from the 2023–25 archive.

Completed:
- Read S07, the Clinamen check-in, the survey addendum, the namespace architecture and archive-tool priority protocol.
- Checked all four Mersearch request lanes; all were occupied, so none was overwritten or retriggered. No generic GitHub search is represented as Mersearch.
- Implemented a reversible template/residual capsule codec.
- Added six codec tests and five navigation/cold-start structural tests; all 11 pass.
- Pinned eight actual HsH source anchors to one immutable commit; GitHub fetches at that ref returned all eight expected blob SHAs.

Compression model:
1. Store shared repository and immutable commit/ref once.
2. Address each source by repository-relative path and Git blob SHA.
3. Store repeated field definitions in a versioned template.
4. Store only each record's residual fields.
5. Encode the compact canonical JSON with zlib and a checksum-protected envelope.
6. Decode to the exact original structured manifest. Resolve original bytes only after Git blob verification.

Measured on this small four-record / eight-anchor navigation manifest:
- Expanded JSON: 7,589 bytes.
- Factored JSON: 6,323 bytes.
- Compressed binary envelope: 3,044 bytes.
- Base64 capsule: 4,060 bytes.

The base64 capsule is 46.5% smaller than this expanded manifest representation. **This is a state-capsule measurement, not archive-document compression.** It does not establish improvement over MDL, dictionary coding, RAG, vector search, graph indexing or Mersearch.

Still outstanding:
- Run the resolver against a local full HsH checkout at the pinned source ref. The GitHub connector verified all eight remote blob identities; the local checkout resolver has not yet been run on those real files.
- Obtain an independent second-worker cold-start test.
- Recover the original Clinamen raw thread and complete the prior-art comparison.
- Do not add UI/Whirligig geometric addressing until its source-defined charts and composition costs are specified.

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

Resume only after the first Credenza acceptance test or explicit user instruction. Re-fetch the live PR, head, Actions, Orson ownership and P1 status before continuing.

### PARKED-002 — Clinamen raw-source recovery

Original September 12 conversation UUID/export not recovered. Resume through a free Mersearch lane or approved local pinned checkout. All four lanes were occupied during this pilot.

### PARKED-003 — UI / Whirligig chart adapter

Proposal only. The existing UI and Whirligig systems have separate definitions and audits. No Credenza adapter or physical equivalence is claimed.

### PARKED-004 — P0 Code Grurple

P0 remains an active project-level interlock, not solved by this Credenza. Tern retains release authority; Meridian implementation and Mercer independent QA remain distinct.

## Runner bar

`runner.json` is the compact navigation index. Aliases point to canonical IDs; they do not create tasks, worker identities or authority. v0.1 uses readable IDs only—no PUA glyph allocation.

## Tock-Tick heartbeat

- **Tick:** perform one bounded action on Active Work.
- **Tock:** append what changed, what was verified, what remains open, and the next exact cursor.
- A checkpoint is not a transcript.
- Before a diversion, preserve its return point in Parking.
- Never overwrite a worker-owned checkpoint or promote a parked item to an assignment silently.

## Losslessness and failure behavior

The capsule's structured state round-trips exactly. Source bytes are returned only if the local source is present and its Git blob SHA matches. Missing, changed or path-traversing anchors fail closed. Source documents themselves are not embedded in the capsule.

The pilot does not modify archive source storage, scheduler tasks, task IDs or cadence. Current project controls remain authoritative.
