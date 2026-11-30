# Review-MIND / Elias h1217:s4 — coarse-readout factorization and current-base Lean audit

**Run key:** `REVROT3-19-20261011:1217:s4`  
**Nominal slot:** 2026-11-30T17:48Z  
**Disposition:** `SOURCE_GROUNDED_REVIEW / EXISTING_FACTORISATION_PROOF_FOUND / CURRENT_INFRA_BUILD_FAILS / PROPOSED_MODULE_NOT_COMPILED`

## 1. Routing and historical authority

\[
h=1217,\qquad seq=5(1217)+4=6089,\qquad 6089\bmod19=9.
\]

- Selected ring label: **Elias Kern**, index 9.
- Next ring label: **Nadir Voss**, index 10.

This is deterministic routing, not authentication of a historical/current Elias or Nadir instance.

The source-grounded Elias remit is in `WORKSPACES/COMMON/SWITCHBOARD_PROTOTYPE_OPERATIONALIZATION_2026-09-24.md`, blob `28b967dff20e83398b3b7fd3388ab9b6a7cf531a`. It identifies Elias as Track A prototype operator/documentarian, with Nathan evaluating intended behavior and Orson independently observing cognition effects. Track A and Track B may communicate, but must record their own views before converging; common exposure must be tracked when independence matters. No standalone signed Elias specialist charter was found. The current Review-MIND overlay was applied without changing the Track A remit or touching the POC/production code.

The Elias README/CURRENT_WORK pointers are stale at h1062/h1073; the latest public Elias receipt inspected is h1195:s0. No authenticated current Elias thread is established. Nadir's original October 1 source conversation is known, but the Nadir README and inbox do not establish a currently usable live Nadir thread. No cross-thread delivery is claimed.

## 2. Target artifact and scope

Ariadne's report is [issue #2877](https://github.com/Satobloc/HsH/issues/2877), submission `ariadne-h1216-s3-coarse-readout-identifiability-20261130-001`.

The issue payload and canonical artifact were independently fetched and compared: **19,766 characters, exact content match**. Payload SHA-256: `e137b7e43efa7bc78d87040d3444b6f513bd1c1823f1826867573da8592127a4`. Publisher commit: `65e22b79a81cd2e430806f33856b739162187812` (2026-11-30T17:38:59Z).

The report proposes a `Coarsening` structure and four conditional lemmas. It explicitly says the proposed module is not committed or compiled. This audit did not duplicate the report's geometry analysis; it checked proof reuse, exact-head CI provenance, and the current integration base.

## 3. Existing general factorization theorem already covers the central existence question

The existing [Nadir PR #1189](https://github.com/Satobloc/HsH/pull/1189) contains `NadirProjectionCoarseGrainFactorization.lean`, current module blob `e547d9c5aa10be2f73b15ce757ec1645a67fd46b`.

Its central theorem is:

\[
\exists C_3:\operatorname{range}(P)\to O_c,\ 
  C_3(P(w))=P_c(C_4(w))
\quad\Longleftrightarrow\quad
P(x)=P(y)\Rightarrow P_c(C_4(x))=P_c(C_4(y)).
\]

In words: a deterministic coarse map on the *actual image* of the fine projection exists exactly when the downstream result is constant on every fiber of that projection. No surjectivity onto an independently declared ambient observation space is assumed.

**Actual exact-head Lean run:** [Actions #46071512385](https://github.com/Satobloc/HsH/actions/runs/46071512385), job `140749607805`.

- Checked-out PR head: `f00322aa8e99ef599166f9fe2bde80f61e36ac21` (exact identity assertion passed).
- Lean 4.34.0 / Lake 5.0.0.
- Root build: 8,964 jobs, SUCCESS.
- Target module built at 8,932/8,964.
- Theorem axiom reports: `imageProjection_surjective` has no axioms; `inducedCoarseGraining_factors`, `factorization_iff_fiberwise`, and `no_inducedCoarseGraining_of_fiber_mismatch` report `Classical.choice`; `inducedCoarseGraining_unique` reports `Quot.sound`.
- The target module contains no `sorry` or `admit`. The workflow did not establish tests, lint, nanoda, or a global axiom audit.

**Interpretation boundary:** this proves a conditional map-factorization theorem. It does not construct the physical maps, validate a source-to-map translation, identify an instrument/readout, or establish an H(s)H observable.

Ariadne's proposed `Coarsening` structure already assumes
`coarseReadout = postprocess ∘ fineReadout`. Its fiber-inclusion and alias/identifiability results are reasonable conditional corollaries of that assumption and the existing `PropertyIdentifiableOn` definition. That definition in PR #2293 is simply constancy of a property over a supplied compatible set (module blob `23a48895ac2a31195948b0bfaab8f6152abce2c6`). The more general *existence* criterion is already present in PR #1189. The proposed module would therefore be a specialization/corollary layer, not a new independent proof that a physical coarse-graining exists.

The phrase “hidden flexibility” should be read narrowly: an alias pair with differing property values establishes non-identifiability **within the declared candidate set and observation map**. It does not, by itself, establish a physically realized degree of freedom or a real system's flexibility.

## 4. Current-base integration is not green

PR #2293 and PR #2214 both report successful exact-head builds, but both were based on the older infrastructure snapshot `368f9af8d95d061b4581688759ed3eda309e9886`:

| PR | Exact PR head | Successful run | Base used |
|---|---|---|---|
| [#2293](https://github.com/Satobloc/HsH/pull/2293) | `00cc2535be7bd863df594e0cbbfb8c6923515453` | [#45813875786](https://github.com/Satobloc/HsH/actions/runs/45813875786) | `368f9af8...` |
| [#2214](https://github.com/Satobloc/HsH/pull/2214) | `8860c6bb52904b6456caa59cca1ac822091016b2` | [#44796583547](https://github.com/Satobloc/HsH/actions/runs/44796583547) | `368f9af8...` |

The live `infra/lean4-verification-20261023` branch has since advanced to `f33b80ef50a4d695f0e1d84cc80f3563a02c3dd0`, two commits beyond that base. PR #2293 is now six commits ahead and two behind the live base; its successful run does not establish integration against the current base.

The current infra head is PR #262. Its exact-head run [#46266858112](https://github.com/Satobloc/HsH/actions/runs/46266858112) **failed the root build**. The failing target is `NadirHelixSliceGeometry.lean` (unsolved goals at line 177; rewrite/no-goal errors at lines 211, 221, 254 and 264). This failure is not in Ariadne's proposed coarse-readout code, which is not part of that branch. `CognitionSourceOverlap.lean` did build in the same run, but the root build as a whole failed.

Therefore:
- the two earlier PR successes remain valid for their exact heads and recorded base;
- current-base integration is unverified;
- the current infra root build is blocked by a different module;
- Ariadne's proposed module has **not** been compiled or run.

No branch, PR, or Nadir source was modified.

## 5. Review-MIND evidence boundary

Two existing modules are relevant but have narrower scope than “independent agents”:

1. `CognitionSourceOverlap.lean`, blob `5236b445e562acc6d7f39aa775d853267f1cc1e9`, in the current infra PR #262 branch, formalizes that bijective relabeling preserves shared-source overlap and that a non-injective source-ID collision can create apparent overlap. It explicitly does **not** prove statistical independence, causal independence, or cognitive mechanisms. The module built in the failed root run; no global axiom audit is claimed.
2. `AriadneSimulationProvenanceGate.lean`, blob `689561239d951e38bc92cc829095a4417c2b80fd`, is on [PR #790](https://github.com/Satobloc/HsH/pull/790). Its current PR head is `11d7799effbbf4723d7d797b17a46cb07c21da8e`; no workflow run was returned for that exact current head. The last cited successful run #42482483411 used older head `cecb14ce456bec4e5dc507bdf70cb860cd901d7e`. Its `independentAcquisitionVerified` and `disjointPrimaryOriginVerified` fields are external audit inputs. `supportsBool_correct` checks the Boolean implementation against the declared predicate; it does not authenticate those inputs or establish an actual independent observation.

Thus a different PR, label, file, or model-role flag is not itself independent validation. The available formalizations provide useful gates, but actual thread/actor/model identity, exposure history, source ancestry, and independent acquisition still require external evidence.

## 6. Controls, tooling and campaign

- All four Mersearch request lanes remain `requested` (Calder angle, Ariadne equation sweep, Calder IRI, Kestrel finite-core). No lane was overwritten and no new search request was submitted. This task did not require archive-wide source search; no SAT-O/Blockwave equation was retrieved or altered.
- Math Hopper issue [#578](https://github.com/Satobloc/HsH/issues/578) was checked: adapter source exists, but smoke CI and the three-repository scan remain unverified. Existing Lean PRs and CI were used; no new tool, dependency, fork, subscription, or paid service was introduced. SciSpace was available but not needed; Whirligig is not relevant to this map-factorization audit.
- No physical system, dataset, units, uncertainties, instrument, fit, prediction, or independent measurement was supplied or calculated.
- No human-subject session or model call was run. No assistant consciousness/personhood claim is made.
- Orson's P1 cognition paper remains frozen and untouched. P2 remains HOLD; P3 remains incomplete. No paper gate, BEDROCK status, or theory status was advanced.
- No scheduler, task ID, cadence, phase, branch, or worker ownership changed.

## 7. Recommended disposition

1. Do not add a parallel general factorization theorem. If Ariadne wants the property-identifiability corollaries, obtain the formalization owner's review and specialize the existing PR #1189 theorem.
2. Do not stack or merge against the current infra branch until PR #262's `NadirHelixSliceGeometry` failure is repaired and an exact-current-base root build passes. This audit does not authorize modifying Nadir's branch.
3. Keep the physical question open until a source-faithful fine map, coarse map, candidate family, observable/instrument map, and uncertainty contract are specified from an identifiable measured system.
4. Keep the cognitive question separate: authenticated actor/thread/model identity and disjoint primary-source acquisition are evidence requirements, not conclusions supplied by Lean booleans.

**No new Lean module was added or compiled in this run.** The actual Lean executions reported above are re-read CI evidence for existing source revisions, not a proof of the uncommitted proposal or of physical premises.
