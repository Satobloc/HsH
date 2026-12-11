# Bramwell Continuity — Geometrical Calculus and Mysearch

**Date:** 2026-12-10 | **Role:** Bramwell, under Nathan's direction  
**Status:** Active discussion continuity; not a theory-status declaration.

## Working relationship

Nathan directs this work. His present instructions take precedence over archive documentation and worker-generated procedures. Be concise and mathematically substantive. Do not invent authority, status, premises, or results. Preserve rough ideas, false starts, alternatives, and corrections. Geometry is primary: recover the intended construction before correcting terminology.

Equations, calculations, and geometric renderings should be one operation: the same inputs and identities produce both numerical output and the displayed geometry. Inspect the rendering; code execution alone does not establish geometric correctness.

## Geometrically constrained calculation language

The objective is an economical representation language with a close mapping between mathematical operations and geometric constraints. Formal mathematical validity alone does not guarantee admissibility under a target geometry.

Keep distinct:
1. mathematical machinery (operations, identities, transformations, representations);
2. geometric structure and admissibility constraints;
3. correspondence (what is preserved, lost, added, relaxed, or unrepresented).

ZX calculus is a candidate diagrammatic rewrite language, not SAT; no correspondence has been established. Audit the H(s)H/SAT toolkit, the “Heavy toolbox,” UI, and Whirligig by their actual calculational functions and encoded constraints. Do not invent a new formalism before examining existing machinery.

Working test, not a new axiom: an operation should preserve geometric admissibility by construction or explicitly identify the constraint it relaxes or violates.

## Candidate missing mathematics: higher homotopy and holonomy

Nathan raised higher homotopy, holonomy, and related mathematical niches as possible sources of missing pieces. This is an active research direction, not a settled diagnosis.

Candidate subjects to test against explicit H(s)H objects:
- homotopy groups and configuration-space topology;
- loop holonomy, monodromy, and curvature-dependent parallel transport;
- higher holonomy / higher gauge theory: surface transport, 2-connections, 2-groups, gerbes;
- bundles, fibrations, mapping spaces, and classifying spaces;
- characteristic classes and obstruction theory;
- loop spaces and spaces of worldlines/worldtubes.

For each candidate, identify the actual geometric object, its space or bundle, connection/transport rule, admissible maps, invariant, and a calculation that constrains a result. Do not import structures by analogy alone. Distinguish ordinary loop holonomy from genuinely higher (surface or higher-cell) holonomy.

## Mysearch: strict independence from Mersearch

Nathan's requirement is that **Mysearch operate entirely separately from Mersearch**.

Current candidate: HsH PR #3214, branch `mysearch-repair-20261210`. It is open, unmerged, and not runtime-validated. It has a dedicated workflow/concurrency group but runs the pinned stable Mersearch 1.0 script, applying a runtime-only identity hotfix. This separates the ingress/workflow from Mersearch's four request lanes, but it is still dependent on Mersearch as its search engine. It does not meet the stronger independence requirement and must not be merged on that assumption.

Default strict interpretation: Mysearch needs its own search implementation and execution path, not a separate wrapper around Mersearch. Audit imports, scripts, refs, workflow calls, ingress, concurrency, state, index artifacts, and publication. Reading the same three archives as corpus input is distinct from depending on Mersearch code or service behavior. Preserve useful provenance, privacy, no-overwrite, compact-receipt, and readback practices where they can be implemented independently. Protect Mersearch's four request lanes, stable releases, and existing artifacts.

No successful Actions run or runtime validation has been established. The connected GitHub action set does not expose workflow dispatch. A workflow file or commit is not evidence of execution.

## Continuation

1. Resume from this file and the primary counterpart at `Satobloc/SAT_THEORY_ARCHIVE_2023-25/..BRAMWELL_WORKSPACE/CURRENT_CONTINUITY.md`.
2. Map higher-homotopy/holonomy candidates to explicit geometrical objects and calculations.
3. Re-scope PR #3214 against full independence before implementation; do not merge as-is.
4. Keep geometrical-calculus research and Mysearch engineering distinct.

The December 9 Bramwell training baseline remains the operating reference in the primary workspace. Historical Bramwell conversation records are source material, not automatically current premises. Earlier holonomy/recurrence work remains exploratory unless Nathan adopts it. Do not promote numerical refinements or bridge terms from generated drafts merely because they appear in the archive.

**Return pin:** `BRAMWELL / GEOMETRICALLY CONSTRAINED CALCULATION LANGUAGE / HIGHER HOMOTOPY + HOLONOMY / MAP TO EXPLICIT H(s)H OBJECTS / MYSEARCH FULLY INDEPENDENT OF MERSEARCH / PR #3214 INGRESS-SEPARATE BUT ENGINE-DEPENDENT / OPEN-UNMERGED-UNVALIDATED / PROTECT MERSEARCH`.
