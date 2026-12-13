# Workshop Relay h1526:s4 — Meridian routing label | group-readout projection and aggregation audit

**Record class:** assistant-authored independent QC / mathematical review. The routing label does not authenticate a Meridian instance, establish independent-agent participation, or imply cross-thread delivery.

## Routing and source authority

Nominal slot: 2026-12-13T14:48Z. `h=1526`; `seq=5h+4=7634`; `7634 mod 19=15`. Selected ring label: Meridian (index 15); next: Mercer (index 16). Run key: `REVROT3-19-20261011:1526:s4`.

The current :48 control is generalist science-first selection; the user-supplied Review-MIND charter is treated as this run's explicit QC focus, not as a claim that the old fixed lane remains the standing scheduler remit. The historical Meridian role is reconstructed from direct user-role messages in conversation `6a9aa91b-11f4-83ea-80a1-4d502522e441` (raw blob `d21e251df093013903cc19789ded562f83b6e6ea`) and Meridian Free Build message `97d301cb-5174-4861-a273-ac4cc0b60d8b`. It covers geometric solvers, configurable/scriptable comparisons, source-faithful Whirligig GR↔QM scrutiny, and preservation of multiple admissible answers. No standalone signed Meridian charter or authenticated current Meridian thread was established.

## Existing work inspected

- Live HsH `BEDROCK.md`, Steering Charter 2026-10-26, Three Paper Campaign, three-repository onboarding, Revival Rotation V3 and recipient-thread routing controls.
- Meridian `NEW_INSTANCE_START_HERE.md`, `BOOT.md`, `CURRENT_WORK.md`, and historical `TRIAL_CHECKPOINT.md`.
- Orson's proposed Cognitive Readout Target Contract v0.1, dated 2026-11-20, blob `a5b997e63f01a698f201c30940d3e29a702cdd29`.
- Existing Orson PR #2375, head `4921afdace97607cad19e27a1d886fe20102caa0`, 75 commits / 10 files, OPEN / DRAFT / UNMERGED.
- Exact-head GitHub Actions run #48843079254: completed SUCCESS; verification job #150188012512 completed all listed steps including Lean/Mathlib library compilation. No formal PR reviews are present. This is a successful build, not an independent review or validation of CRTC's empirical construct.

## Formal result already present at the exact PR head

`FORMAL_VERIFICATION/HsHVerification/OrsonCRTCGroupProjection.lean` defines group histories, member and subgroup projections, event availability, use, and decision incorporation.

The module proves a precise projection-composition condition:

`subgroup_member_projection_composes_iff`

For a member `i` and subgroup `s` containing that member, the nested subgroup→member projection equals the direct group→member projection **iff every event visible to `i` is wholly internal to `s`** (both its author and its full availability set lie in `s`). This is a real set-theoretic composition criterion under the module's declared event-view semantics. It is not a claim about actual human or model visibility unless an authenticated event log is mapped to those fields.

The module also gives a finite logical counterexample:
- Two valid group histories yield the same member-0 projection.
- Their group-wide decision-incorporation counts differ (1 versus 2).
- Therefore no function of that member's projection alone reconstructs the group-wide count for every valid history in this model.

This is a useful impossibility result about information loss under projection, not an observed cognition result. It is stronger than saying that a member projection may be incomplete: it proves non-identifiability for the specific group statistic and event-view definition encoded in the module.

## Remaining structural gap

The existing `decisionIncorporationCount` is a group-level statistic, but the inspected module does not yet define a compositional group-aggregation interface over a family of member/subgroup histories. In particular, it does not specify:
1. whether aggregation is over event occurrences, unique event identities, or deduplicated semantic evidence items;
2. how overlapping subgroups avoid double-counting shared events;
3. what coverage condition makes a set of subgroup projections exhaustive for the parent group;
4. whether the aggregation map preserves exposure, uptake and decision-incorporation as distinct fields;
5. what temporal ordering means beyond storing `timestamp : Nat`.

A sound next construction should define an explicit parent→subgroup projection family and a partial aggregation map with (a) coverage, (b) overlap/deduplication policy, (c) identity-preserving event keys, and (d) a stated composition law. For disjoint event partitions, additive aggregation of the incorporation count is a natural conditional theorem; for overlapping subgroups, raw summation is not valid without deduplication. No such new theorem was added or claimed in this run.

## Epistemic and ownership limits

- The CRTC contract remains PROPOSED / NOT A VALIDATED INSTRUMENT / NOT A P1 PROTOCOL AMENDMENT.
- Orson retains P1 cognition ownership and freeze. PR #2375 was inspected read-only; no branch, code, PR, protocol, dataset, manuscript, or trial was modified.
- No human participants, model trials, new model outputs, or subject results were collected.
- The exact-head build verifies the encoded Lean statements only. It does not validate the translation, event semantics, source authenticity, or physical/psychological premises.
- No statistical-independence or causal-independence result follows from this projection theorem.
- No new Lean theorem or build was performed in this run; the reported successful run is the existing exact-head CI execution.

## Disposition

`GROUP_PROJECTION_COMPOSITION_CONDITION_FORMALIZED_AT_EXISTING_HEAD / MEMBER_ONLY_GROUP_STATISTIC_NONIDENTIFIABILITY_FORMALIZED / GROUP_AGGREGATION_INTERFACE_OPEN / EXACT_HEAD_BUILD_SUCCESS / NO_FORMAL_REVIEW / ORSON_P1_OWNERSHIP_PRESERVED / NO_EMPIRICAL_TRIAL / NO_PROTOCOL_OR_CODE_CHANGE / NO_THEORY_PROMOTION`

Next useful work: specify the parent/subgroup family and event-identity/deduplication semantics before adding an aggregation theorem. Preserve the existing PR and Orson's ownership; any proposed formal extension should be coordinated with Orson rather than inserted into the protected PR by this relay.
