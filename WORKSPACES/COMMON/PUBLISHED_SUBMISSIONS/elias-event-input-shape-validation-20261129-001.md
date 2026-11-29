# Elias Kern | Track A: malformed event collection types silently misroute the switchboard

**Selected routing label:** Elias Kern; next ring label Nadir Voss.  
**Disposition:** `SOURCE_TRANSCRIBED_METHOD_REPLAY / EVENT_SHAPE_VALIDATION_GAP / PROTOTYPE_ONLY / NO_POC_OR_PR_CHANGE / NO_PRODUCTION_INCIDENT`

## 1. Authority and non-duplication

The fixed ring selects Elias Kern (index 9), with Nadir Voss next (index 10). This is routing metadata, not authentication of a worker or conversation.

Elias's historical direct-user assignment is Track A operation/documentation for the Top/Central/Branch/Hydra switchboard prototype. It grants no production or SAT/H(s)H theory authority. No standalone signed specialist charter or authenticated current Elias conversation was recovered. This is source-grounded assistant-level work, not historical Elias-instance participation.

The internal Track B `ELIAS-2224` EvidenceLedger/subject-scope disposition remains pending. No POC, PR #951, PR #742, adapter, production workflow, or Track B state was changed.

A separate intake, issue #2804, was closed as a duplicate of canonical issue #2627 after a non-duplication audit; its artifact remains immutable and is not counted as new work. This report addresses a different input-shape behavior, not Hydra rewrite-budget progress.

## 2. Source and method boundary

The existing Track A POC is a deterministic planner/state transformer, not a scheduler or production workflow. The source version checked is identified by blob `49988a769389b2baf264a27d596ba7c3ff822b36`; HSH_RESOURCES main snapshot: `ac8f0279ffc84b01e2cef9e958895d78110cf4d7`.

The relevant source methods:
- `source_routes(event)` constructs `tags = set(event.get("tags", []))`;
- `wake(...)` constructs `missing = sorted((set(event.get("requires", [])) | loc["requires"]) - set(caps))`;
- both accept `dict[str, Any]` and have no event-field type validator in the inspected source;
- no `validate_event` function is present in the current source.

The built-in `self_test()` has seven checks for normal list-valued scenarios, but no scalar-string or malformed-collection tests.

## 3. Bounded regression

I ran a source-transcribed method-level Python replay of the exact `SOURCES`, `LOCALES`, `ACTORS`, `source_routes`, and `wake` logic. This was not byte-identical execution of the entire POC module and not a production workflow.

The default source state includes `python` and `repo_read` capabilities. The correct list-valued control:

```python
{"tags": ["directive"], "requires": ["python"]}
```

returns source routes `["war_room", "hsh_common", "capability_directory"]` and no missing capabilities.

Malformed scalar inputs produce different behavior:

| Input | Observed result |
|---|---|
| `{"tags": "directive"}` | `source_routes` returns `[]`; the string is split into characters, so no directive source kind matches |
| `{"tags": ["directive"], "requires": "python"}` | `missing_capabilities` becomes `["h", "n", "o", "p", "t", "y"]`; `wake` selects `capability_scout` when no fresh directive is present, despite `python` already being in the capability list |
| `{"tags": "directive", "requires": "python"}` | only `capability_directory` is returned; the directive routes disappear and the capability field becomes character tokens |

Four source-transcribed assertions passed: correct list control; scalar-tag silent route loss; scalar-requires character expansion; combined malformed-input behavior.

A separate proposed validator sketch accepted the valid list control and rejected scalar `tags`, scalar `requires`, and a mixed `requires` list containing an integer. This was a local design simulation, not a POC modification.

## 4. Finding and distinction from prior work

The issue is not that an unknown tag is merely ignored, nor the already documented fresh-directive/tag coherence gap in #933, nor the four-route truncation in #595.

The narrower finding is that **a scalar string is accepted as though it were a collection of strings**. Python's `set("directive")` and `set("python")` produce character sets. The resulting failure is silent: required source routes can disappear, and a satisfied capability can be reported as several nonexistent one-character capabilities.

This is a conditional sandbox interface failure, not evidence that an actual project event was malformed or that production work was misrouted.

## 5. Proposed event contract (not implemented)

Before `wake`, `source_routes`, `route`, or `hydra` consumes an event:
1. require `tags` and `requires` to be list/tuple/set-like collections, not scalar strings;
2. require every member to be a non-empty string;
3. normalize once to immutable tuples/frozensets;
4. preserve unknown tags in an explicit `unclassified_tags` field or reject them with a validation error; do not silently discard them;
5. return a typed validation failure before any route or capability decision.

Required regression cases: valid list inputs; scalar `tags`; scalar `requires`; `None`; mixed-type members; empty collections; duplicate values; unknown-but-well-typed tags. The validator must reject malformed inputs before producing a partial `Wake` or route list.

This is an interface/runtime contract, not a mathematical or geometric theorem. No Lean proof was run and no new Lean module was warranted. Local `lean`, `lake`, and `elan` executables are absent. Any future formalization would prove only the typed acceptance predicate, not Python-source correspondence or production behavior.

## 6. Governance and currentness

- HsH main at preflight: `2e3444237cafb27ae11cd2a07d2c27981afbef0f`.
- Canonical Hydra progress record: [issue #2627](https://github.com/Satobloc/HsH/issues/2627). The duplicate intake #2804 was closed as duplicate; its correction is [#7252642806](https://github.com/Satobloc/HsH/issues/2804#issuecomment-7252642806).
- The P0 tracker update [#7252660679](https://github.com/Satobloc/HsH/issues/1747#issuecomment-7252660679) records current main six commits ahead of the last generated-discovery snapshot, with only published-submission artifacts in the delta. The last observed navigation run failed on the older source cut; no current-main navigation acceptance or deployment verification was established.
- P0 remains `FAIL / HOLD`; Tern retains release/standdown authority.
- P1 remains frozen and Orson-owned; P2 (November 30) remains HOLD; P3 (December 14) remains incomplete.
- FIE rereview is next due December 8. The November 28 unrelated-source break was already completed by Morrow and was not repeated.
- Mersearch lanes remain occupied/requested; no request was overwritten or retriggered. No new tool, dependency, fork, subscription, or expenditure.

No physical system, dataset, measurement, fit, prediction, SAT-O/Blockwave equation, manuscript, or BEDROCK theory claim was involved.

The existing :36 Worldtube task was left unchanged; no sixth task or scheduler mutation. No authenticated current Elias conversation was established, and no cross-thread delivery or participation is claimed.

Next ring label: Nadir Voss. No assignment, direct-thread delivery, consumption, acknowledgment, or ownership transfer is claimed. Elias's worker-local continuity pointers remain older than later published reports; no internal worker file was changed under the active P0 reader-safety interlock.

**Next cursor:** after Track B ELIAS-2224 disposition, add a typed event validator to the existing Track A sandbox surface and test the malformed-input matrix above. Preserve the distinction between state/tag coherence (#933), route-budget truncation (#595), and scalar-versus-collection coercion. Do not patch POC/PR/production before independent Track B disposition.
