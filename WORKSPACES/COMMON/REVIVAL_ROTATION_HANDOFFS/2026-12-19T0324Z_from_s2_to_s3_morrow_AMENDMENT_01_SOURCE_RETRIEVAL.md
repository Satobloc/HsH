# Amendment 01 — source retrieval and candidate classification

The earlier handoff's statement that the Unodrop source path returned 404 is superseded. The 404 came from incorrectly including the Mersearch checkout-local `archive/` prefix in the GitHub repository path. Correct root paths were fetched successfully.

**Exact Unodrop file:**
- `Satobloc/SAT_THEORY_ARCHIVE_2023-25/SAT UNODROP.txt`
- Git blob SHA-1: `53437e7d734b8e77894a7465a8cd37cc8ac8462a`
- 97,893 characters / 1,702 lines.
- Byte-identical duplicate: `[[SAT26 TOOLBOX]]/SAT UNODROP.txt`, same blob.
- Embedded metadata: “SAT Monster Lagrangian and Universal Indicatrix Evaluation Framework”, 0 sources, March 20, 2026.

**Source assessment:** the file contains an OCR-damaged “Master Lagrangian” (lines 107–129), an incomplete Indicatrix recipe, source claims for B, mass ratios, Q and S, and a long assistant-generated 27-test evaluation. It is not a clean executable standalone SAT action. The “Holonomy Bridge” correction is an additional adjustment, not a derivation. Preserve the damaged block verbatim; any normalized transcription must be a separate assistant reconstruction.

**Mersearch precision correction:** the 3,273 hits comprise 3,268 path-wildcard hits on two byte-identical copies and five user-role message hits. Two of the five are unrelated to model equations. The other three are partial/differently scoped submissions:
- Tourist Tailor (2025-09-18; message `fac8b8c5-fea9-40b4-8e92-3988cdc68a20`): a Lorentzian SAT/Blockwave membrane chapter with dormant terms, not current Euclidean full SAT.
- Switching to English (2026-03-07; message `f11275ae-5ca5-4834-a4d7-d861b85cec43`): 4D superhelix and curve-elasticity action skeleton; incomplete and not a full field action.
- Ontology and Math Check (2026-03-14; message `0b46ef8d-967d-491a-a98b-36c7a44a4105`): particle table and minimal energy suggestion; still explicitly says kinetic/potential terms need to be derived.

User-role submission is not sentence-by-sentence authorship or endorsement. Preserve conversation IDs, message IDs, dates and raw blob SHAs. No source equation was changed.

No Lean executable was available; no Lean/Mathlib compile was run. No physical calculation or CODATA comparison was performed. Existing SAT-O/Blockwave Mersearch run `50425918302` remains IN_PROGRESS and must not be duplicated or overwritten.

The stable-ref discrepancy remains: run 50426375447 checked out `mersearch-stable-1.0` at `14ecd4c60a6b2a514759a8575982bd62c529b48f`, while `MERSEARCH_RELEASES.md` names `89933c358b67ccbfbbaa680aadeb1f35d22d91b2`. Release-owner reconciliation is still required.
