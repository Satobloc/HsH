# Repository Architecture

Status: active scaffold. This document governs archive organization, not theory content.

**Theory-control routing:** `BEDROCK.md` is the central living theory-premise/reference control surface. The Fundamental Intuitions — Extended is the foundational conceptual/doctrinal source, with ancestry **FIE → SAT → H(s)H**. This architecture file does not promote theory. `synthesis/CURRENT_SYNTHESIS.md` is presently non-controlling/quarantined unless newer Nathan Direct changes that status.

## Layers

| Layer | Intended role | Authority |
|---|---|---|
| `DEVELOPMENT_FULL_CONVOS/` | Immutable or minimally altered conversation/source record | Primary developmental evidence; not automatically current |
| `synthesis/` | Historical/assembled synthesis material | **Non-controlling at present; `synthesis/CURRENT_SYNTHESIS.md` remains quarantined/non-controlling unless newer Nathan Direct changes that status. Theory authority routes through `BEDROCK.md`.** |
| `ledgers/` | Equation, dependency, terminology, chronology, and claim-status records | Derived catalog layer |
| `audits/` | Dimensional, algebraic, numerical, source, and benchmark checks | Evaluation layer |
| `formalization/` | Curated machine-readable equations, assumptions, units, dependencies, and Lean obligations | Formalization input; never raw-source authority |
| `generated/equations/` | Deterministic check logs and reports | Generated evaluation output |
| `generated/lean/` | Lean theorem modules emitted from curated records | Formal obligations; accepted only after an actual Lean run |
| `indexes/` | Generated structural inventories and scan state | Navigation only |
| `tools/` | Reproducible archive and validation utilities | Archive machinery |
| `WORKSPACES/` | Agent/user working rooms and cross-agent coordination | Working layer; never theory authority by itself |
| `staging/` | Incomplete or fragile assembled work | Noncanonical working area |

External evidence and supporting literature live in the public `Satobloc/HSH_RESOURCES` repository.
Raw papers and datasets remain distinct from conversation sources and from HsH
theory-control surfaces. Any imported result must identify the exact resource record
and original external source, and keep standard-source support distinct from H(s)H interpretation.

## Public cross-link boundary

There are three public repositories with distinct roles; public visibility does not make their contents interchangeable or grant theory authority.

- `Satobloc/HsH` and `Satobloc/SAT_THEORY_ARCHIVE_2023-25` **should cross-link bidirectionally** when a current construction, historical source, conversation, derivation, timeline entry, or provenance record has a useful counterpart in the other public repository.
- `Satobloc/HSH_RESOURCES` is a **public reference library**. HsH/archive documents may link directly to relevant resource indexes, source records, papers, datasets, and tools when this improves navigation or reproducibility. Do not duplicate large source collections merely to create a second copy.
- When material from HSH_RESOURCES supports a scientific statement, cite the **original external source** as the primary bibliographic reference and optionally link the exact HSH_RESOURCES copy/path/hash as the archived artifact inspected. Add page, section, figure, version, and date anchors as appropriate.
- Public visibility does not establish scientific validity, source endorsement, or permission to redistribute/reuse. Respect the original source's license, consent, privacy, and publication restrictions. Keep theory status and source support explicit.

In short: **cross-link all three repositories by role; cite original external sources and use HSH_RESOURCES links as reproducible archive locators.**

Only directories that are needed should be created. Empty architecture should
not be manufactured merely to resemble a finished project.

## Workspaces and coordination

`WORKSPACES/` is the working layer for focused agents, experiments, reconstruction passes, and temporary research programs. It exists so substantial work can develop without prematurely becoming synthesis or polluting source directories.

- Each sustained workspace should state its scope, current state, source inputs, and handoff destination.
- Workspaces may disagree, branch, or contain unfinished reasoning. Their contents do not acquire theory authority merely by being in the repository.
- Cross-agent information sharing belongs in `WORKSPACES/COMMON/`. Use it for short handoffs, active coordination, blockers, shared questions, and pointers to work in progress.
- Durable results must be promoted out of the common area to the proper destination: source/provenance records, ledgers, audits, formalization, indexes, timeline documents, or the explicit BEDROCK status process for theory-bearing results. Do not treat synthesis as an automatic promotion destination while its current control surface is quarantined/non-controlling.
- Do not duplicate large source material into workspaces. Link to public project sources; for HSH_RESOURCES material, link to the public source record when useful and retain the original bibliographic citation, exact path, and content hash where reproducibility requires them.
- The historical archive's `.[⚙️_AI_FILES]/SHARED_RESOURCES/` remains the archive-side shared-resource area; `HsH/WORKSPACES/COMMON/` is the current-build coordination area.

See `WORKSPACES/README.md` and `WORKSPACES/COMMON/README.md` for the lightweight operating convention.

## Theory-object hierarchy

The current reconstruction keeps these levels distinct:

1. empirical Minkowski elements;
2. modeled higher-dimensional history;
3. finite-core filament/worldtube as the modeled geometric object;
4. H(s)H as a parametrization or representation of that history;
5. a resolving/readout map;
6. locally observed structures;
7. analytical and solver tools such as the Universal Indicatrix, Donut,
   Whirligig, Scrollsaw, plots, and simulations.

This hierarchy is architectural/reconstructive guidance, not an independent theory-authority surface; where it conflicts with `BEDROCK.md` or newer Nathan Direct, those control.

## Status vocabulary

Historical synthesis material may record provenance and maturity separately using the vocabulary below, but those labels do not substitute for BEDROCK's current theory-status strata (`ND`, `FB`, `WB`, `TF`, `OC`, `SS`).

- Provenance: `OBS`, `STD`, `SAT`, `SRC`, `GEN`.
- Maturity: `FROZEN`, `DERIVED`, `ACTIVE`, `CANDIDATE`, `HISTORICAL`,
  `QUARANTINED`, `REJECTED`, `OPEN`.

Polished prose, filename labels, repetition, and numerical resemblance do not
raise an item's status.

## Source handling

- Preserve the original conversational record.
- Prefer additive catalogs and explicit status-corrected records over destructive source edits.
- Record full, partial, sampled, index-only, and inaccessible coverage explicitly.
- Preserve contradictions and superseded forms with chronology.
- Do not silently merge distinct meanings of symbols such as archive `theta4` or `Q`.
- Treat generated indexes as maps, never as evidence for a theory claim.
- Keep equation provenance/maturity separate from Python and Lean check status.
- Never infer Lean acceptance from file existence, successful generation, or a
  content hash; record `PASS`, `FAIL`, or `NOT_RUN` from the executable itself.

## Repository evolution

Architecture changes should be incremental and documented. Prefer stable paths,
small commits, deterministic tools, dry runs for consequential operations, and
machine-readable state. Broad moves, source deletion, and history rewriting require
an explicit decision from Nathan.

The structural indexer excludes its own generated outputs from the indexed tree,
preventing a refresh from presenting itself as a new source tranche.
