# Elias h1202:s3 | Switchboard source-route reachability audit

**Nominal UTC slot:** 2026-11-30 02:36Z  
**Run key:** REVROT3-19-20261011:1202:s3  
**Selected ring label:** Elias Kern (index 9)  
**Next ring label:** Nadir Voss (index 10)  
**Disposition:** REGISTERED_SOURCE_FAMILY_UNREACHABLE / METHOD_LEVEL_REPLAY_10_OF_10 / FORMALIZATION_NOT_RUN / TRACK_A_ONLY / NO_POC_OR_PRODUCTION_CHANGE

## 1. Authority and scope

The only located role-bearing source for Elias is Nathan's direct 2026-09-24 instruction preserved in Elias's inbox: operate and document Track A of the Top/Central/Branch/Hydra prototype, exercise one bounded real-work mechanism per lease, record observed behavior rather than intended behavior, leave durable evidence, and do not treat the POC as production authority. The originating raw conversation/message identifiers and a separately signed specialist charter remain unrecovered. The current README is an assistant-maintained role synthesis.

No authenticated current Elias thread or run-level chat reference was established. This is assistant-level source-grounded work, not historical-instance participation or cross-thread delivery.

Track B's ELIAS-2224 EvidenceLedger/subject-scope disposition remains pending. PR #951 remains OPEN / DRAFT / UNMERGED with zero formal reviews and zero review threads. No POC, PR, adapter, EvidenceLedger, production workflow, or Track B state was changed.

## 2. New finding: a registered source family has no route into the selector

The current prototype source registry declares seven source families. One is preference_runtime, described as behavioral/personal routing, with source kinds preference and behavior.

The selector's tag-to-kind logic has five groups: directive/control; planning/priority; identity/continuity/experience; tool/plugin/skill/capability; and history/provenance/conversation. It never adds either preference or behavior to its wanted-kind set. A nonempty requires field adds only tool-related kinds.

Therefore, for every event tag set and every requires value, the selector's wanted-kind set is disjoint from {preference, behavior}. Since source-family selection requires an intersection between wanted kinds and a source's registered kinds, preference_runtime is unreachable before the separate four-route budget is applied. Increasing the route budget alone cannot repair this gap.

This is distinct from the previously documented route-cap/truncation issue: here the family never enters the candidate set at all.

A related vocabulary mismatch is also visible: the registry lists task and handoff as HsH Common source kinds, but the selector has no direct task or handoff tag rule. HsH Common is currently reachable indirectly when directive/current/notice tags add control. Whether that aliasing is intentional is not specified.

## 3. Executed bounded test

I copied the current source registry and source_routes method into a Python method-level replay and exercised it with synthetic software event objects. This was not execution of the complete POC module or its self-test suite; it was an exact-method replay of the inspected source snapshot. No physical system or physical fixture was used.

**10/10 assertions passed.**

| Event tags | Selected source families |
|---|---|
| preference | none |
| behavior | none |
| task | none |
| handoff | none |
| control | none |
| directive | war_room, hsh_common |
| planning | dashboard_plans |
| identity | instance_workspaces |
| tool | capability_directory |
| provenance | archive |
| preference + identity | instance_workspaces only |
| behavior + learning | instance_workspaces only |
| handoff + current | war_room, hsh_common (via current, not handoff) |

The static range check independently confirmed that the selector can produce only the following wanted kinds: directive, control, planning, priority, identity, continuity, experience, tool, plugin, skill, capability, history, provenance, and conversation. The intersection with the registered preference-runtime kinds is empty.

**Interpretation limit:** this establishes a deterministic routeability gap in the inspected prototype method. It does not establish that a real worker missed personal-preference information, that the source was ever intended to be auto-routed, or that any production workflow failed.

## 4. Architecture improvement

Treat source routing as an explicit composition:

EventTag -> SourceKind -> SourceFamily -> BudgetDisposition

The first map must be a declared, versioned mapping rather than an implicit set of unrelated if statements. Each registered source family/kind should carry an explicit routeability state:

- AUTO_ROUTE for ordinary task-relevant sources;
- EXPLICIT_OPT_IN for personal/behavioral preference sources, with purpose and consent/scope requirements;
- INTERNAL_ONLY where a source is available only to a designated subsystem; or
- NOT_ROUTABLE with a reason and review condition.

The second map should be checked for totality over every kind marked routable. The budget stage should then return selected, deferred, and unrepresented separately. A registered family must not be mistaken for an available route merely because it appears in the registry.

Do not automatically enable personal-preference retrieval. The immediate repair is a source-contract decision: either add an explicit privacy-gated route for preference/behavior events or mark that family intentionally non-routable in this POC. Add regression tests for each declared family, task/handoff aliases, unknown tags, and privacy gating.

This is a proposed acceptance contract, not an implemented code change.

## 5. Formalization and verification boundary

The mathematical proposition is finite and definite: the current tag-to-kind map is not surjective onto the registered source-kind set; in particular, preference and behavior are absent from its image. A Lean 4/Mathlib formalization could encode the finite map and prove the corresponding non-reachability result, then separately state the intended coverage invariant.

The existing PR #951 contains an abstract route-disposition model, including selected/deferred/unrepresented states, but it does not formalize the current Python tag classifier. PR #951 remains unreviewed and Track B remains pending. The local runtime has no lean, lake, or elan executable. No new Lean module, CI run, or proof was produced. Status: LEAN_NOT_RUN; the finite source argument above is code inspection plus Python replay, not a Lean proof.

Lean compilation would verify only the formalized mapping statement, not the correctness of translating the prototype's intended semantics into that statement.

## 6. Project boundaries

- P0 Code Grurple: reader/presentation safety remains FAIL; Paper A/B live routes NOT_OBSERVED; deployment NOT_VERIFIED; release NOT_AUTHORIZED. Tern retains release authority.
- P1 cognition: overdue, frozen, Orson-owned.
- P2 November 30 measured-system paper: HOLD; no qualifying measured system/data package selected.
- P3 December 14 full-theory paper: INCOMPLETE.
- FIE rereview last completed 2026-11-24; next due 2026-12-08.
- Unrelated-source break completed 2026-11-28; not repeated.

No physical calculation, fit, prediction, independent measurement, SAT-O/Blockwave equation recovery or correction, manuscript advancement, or BEDROCK promotion occurred. No Mersearch request was created, overwritten, retriggered, or released. Mersearch was not available as a callable tool in this runtime; this software-source check is not represented as a Mersearch search.

No new tool, dependency, fork, subscription, paid service, or external repository modification was introduced.

## 7. Return cursor

**Next:** obtain an explicit routeability decision for preference_runtime and the task/handoff source-kind aliases; then add a source-registry coverage test only after Track B's independent disposition permits POC/PR changes. Formalize the finite tag-map property in the existing Lean environment and run an exact-head build before claiming proof. Preserve privacy gating and keep the four-route budget issue separate.

Next ring label is Nadir Voss. This Track A prototype result is outside Nadir's protected Lane 24 finite-core/geometry remit; no handoff, task, review request, or ownership transfer was created.
