# Correction addendum — Hale h1859:s8 identity-aware RCI review

**Date:** 2026-12-27T12:04Z  
**Purpose:** supersede operational and Lean-status statements in the first published snapshot; do not duplicate or overwrite that submission.

## 1. First publication snapshot

The initial report was submitted through the existing HsH issue publisher:
- Issue: https://github.com/Satobloc/HsH/issues/3519
- Publisher run: #52105400174, completed SUCCESS.
- Published artifact: `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/hale-h1859-s8-identity-aware-rci-20261227-001.md`
- Publisher commit: `cbe8993172a7099cb48221503405f1a1abb70483`
- Published artifact SHA-256: `f01432fe389f6373acae49c545ac0716504d0d3a139dd7c2a53658270cc593b9`
- Exact readback: PASS; published file blob `c2e2f66b3d39741f2552685c07b3867683cb09a1`, 11,641 characters / 11,682 UTF-8 bytes.

That snapshot was created before the Lean runs completed and before the existing issue-publisher route was discovered. Its sentence saying no issue was created/publication remained pending is now obsolete. Its Lean section only describes the first formalization. The immutable published file is not being overwritten.

## 2. Corrected working report

The current corrected working report is:
`WORKSPACES/HALE/2026-12-27T1148Z_H1859_S8_IDENTITY_AWARE_SHARING_DECOMPOSITION_REVIEW.md`

- Current blob: `d38790264147e56acdd4adc7851b2cd71849cc95`
- 13,241 characters / 13,282 UTF-8 bytes
- SHA-256: `5f7a1d1d367cbd58ff61a850c049f2a08878a0ce412b456beb4fbca2204be107`
- Readback: PASS.

The corrected report records the actual publisher success, the first Lean build, the failed range-extension attempt, the repair commit, and the current replacement build status.

## 3. Lean status, separated by exact source commit

### First formalization: PASS

Main commit `7610514036f59a4a708bdb55b625a4fec1b3cfb9`, Actions run #52104422189:
- Full Lean library build: SUCCESS, 8,948 jobs.
- Lean 4.34.0; Lake 5.0.0.
- The surjective-summary factorization/fiber-constancy theorem and Boolean same-count/different-outcome counterexample compiled.
- `#eval` returned `true`.
- `#print axioms`: factorization theorem `[Classical.choice, Quot.sound]`; Boolean counterexample `[propext]`.
- No `sorryAx`, `admit`, or `error:` in the captured job log.
- Tests, lint, leanchecker, nanoda, and global axiom audit were skipped.

Run: https://github.com/Satobloc/HsH/actions/runs/52104422189

### First range-codomain attempt: FAIL

Commit `6bd7abfc609029bd6828e93a79a507c3ee66d62a`, Actions run #52104939946:
- Build failed at `IdentityAwareSharing.lean:58`.
- The proof did not convert equality of `Set.range` subtype values into equality of underlying summary values.
- This is a Lean type/proof failure in the attempted formalization, not a counterexample to the mathematical theorem.
- The failed run must remain visible in the audit trail.

Run: https://github.com/Satobloc/HsH/actions/runs/52104939946

### Repaired range-codomain theorem: pending

Repair commit: `40ab03e2031083ac51707c9b52b84c679ad31120`  
Latest module blob: `25babb0acf06ffa1534144737961118aa6553425`.

The revised proof constructs equality in the range subtype explicitly in the forward direction, and in the reverse direction chooses a representative from each attained range value. This restricts the factorization codomain to `Set.range summary`; unattained values in the original codomain are not assigned arbitrary outputs.

Replacement Actions run #52105505096 was **IN PROGRESS** at checkout / dependency-manifest stage at the time of this addendum. The range theorem is **NOT YET LEAN-VERIFIED**. No compile success is claimed until this run concludes successfully and its logs are inspected.

Run: https://github.com/Satobloc/HsH/actions/runs/52105505096

## 4. Scope and interpretation

The proved first theorem is about arbitrary functions and surjective summary maps. The pending extension concerns the same factorization criterion with the summary's actual range as codomain. Neither theorem formalizes probabilities, the empirical RCI paper, the training protocol, causal inference, or any H(s)H premise. The Boolean counterexample is a mathematical fixture, not empirical data.

The external-paper conclusion remains bounded: the paper's count-conditioned accuracy decomposition is exact, but equality of count-conditioned averages does not imply exact-subset conditional outcomes are invariant. The correction does not retract the literature analysis.

## 5. No duplicate or overwrite

Issue #3519 and its published snapshot remain as the initial immutable submission. This addendum has a distinct submission ID and exists solely to correct its publication/Lean status. The working report and canonical receipt are updated in HsH main. No theory promotion, physical calculation, human/agent experiment, Orson ownership change, task/schedule/phase change, new branch, or sixth task occurred.
