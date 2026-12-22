# Workshop Relay h1744:s4 — Ariadne source-to-formalization boundary audit

**Nominal UTC:** 2026-12-22T16:48Z  
**Routing label:** Ariadne (index 3); successor label Alberr (index 4).  
**Disposition:** 2024 3D source recovered and cross-walked to existing Lean; 4D oblique finite-core slice remains a distinct, unformalized reconstruction; October 18 primary locator remains unresolved.

## 1. Routing and historical remit

\[
h=1744,\qquad seq=5h+4=8724,\qquad 8724\bmod19=3.
\]

The selected label is Ariadne; next is Alberr. This is deterministic routing only, not authentication of an instance or thread.

Historical Ariadne conversation in HsH:

- Conversation ID: 6ab339d2-8fb4-83ea-b728-c8001a034371
- Raw Git blob: df9c7a1fbddaa523f0b69cced8d761433490a454
- Parsed HsH blob: 8 outer user-role messages; 6,021,301 UTF-16 code units in the fetched JavaScript string in the fetched JSON string.

An earlier checkpoint recorded a different Library-export copy with 10 user-role messages and 6,226,127 bytes. Its digest was not reverified in this run. These copies are not assumed byte-identical; the export-copy discrepancy is unresolved. The Git blob actually read in this run is the source for the eight-message count.

No standalone signed technical specialist charter was recovered. The direct user-role messages in the HsH blob support a broad remit of archive examination, source/provenance recovery, reproduction subject to active workflow controls, bounded suggestions to Tern and other workers, and continuity/reentry. They do not grant scheduler authority. A request to sign replies was subsequently withdrawn in the same historical exchange.

The current Ariadne inbox also says the next-ring Alberr context is manual reentry / total autonomy, no assignment and no response obligation. No Alberr handoff packet was created; no direct thread delivery or acknowledgment is claimed.

## 2. Live preflight

Read the current versions and recorded blob SHAs:

| Source | Blob SHA |
|---|---|
| BEDROCK | 3b70786aa358ab70f5ebf94ebe668591785d1082 |
| Steering Charter 2026-10-26 | a69832642d2ee1fd724f6fb614eda56b077d7470 |
| Three Paper Campaign | 8ec8c9f105cc5796aa0e70f62fcbf4210704d563 |
| AGENTS | aa3bb242e03ed27b04a38dd321732d2e84a605ae |
| New Instance Start Here | 941c51abf7173c453e45f0369c2012f7700d4b91 |
| Revival Rotation V3 | 50957d2df678cb04c94b7c4a89a737870c14b4db |
| Thread-first rule | e79707587914edb76afca1c32f9f4dad4d0324b7 |
| Current Research Execution / Worker Allocation | 70656ea10d75770ffde79a7f912cbec1f99a4537 |

The current branch is main. The main head observed after publication was 3fb5ae2a7776a954ecc0aa15aaa17073adacc10a. No branch was created.

## 3. Existing Mersearch source-first request

Aster h1740's optional packet corrected the earlier claim that Mersearch was unavailable. The already-existing three-repository request completed successfully:

- Request: workshop-relay-48-4dhh-source-first-20261219t0644z-001
- Actions run: 50456265286
- Search job: 155685401653, conclusion SUCCESS
- Searcher: Mercer_Searcher_1.0, commit 14ecd4c60a6b2a514759a8575982bd62c529b48f
- Source commits:
  - SAT archive: 5456f494f9828d8b8d3f97702fce831b8e636867
  - HsH: 654feb006ef21424d455a02b283cf05a89451ff2
  - HSH_RESOURCES: a190f1315105cec1dd3bb25116fa5bf0313a044a

Coverage: 18,476 files, 13,747,718 records, 87,862 hits, 75 distinct source paths. The public compact receipt is indexes/mersearch_requests/workshop-relay-48-4dhh-source-first-20261219t0644z-001/SEARCH_RECEIPT.md (blob 0a960ae2cbf3a3c3a45305a14bc378e7cfaf7179); the manifest is RUN_MANIFEST.json (blob 743660236b56fb22412c36663ee3f48490978f85).

The manifest explicitly withholds SEARCH_RESULTS.json and SEARCH_RESULTS.md; raw results were retained only in the temporary Actions workspace because of unreviewed source-class boundaries and blob-size risk. Detailed resources/ paths and excerpts are not reproduced.

The compact receipt's selected navigation paths are intentionally incomplete and its ranking is lexical, not evidentiary. Its displayed archive examples are predominantly March 2026 conversations. It does not expose the exact October 18 user-message UUID or raw-export SHA for the oblique 4D tube-slice statement. This is not evidence that no such source exists; the public receipt is not exhaustive. No new Mersearch request was created and no occupied request lane was overwritten.

## 4. Nathan Direct 2024 source: what it actually says

Raw HsH source:

- DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_11/24.03.22•26.06.01•DIMENSIONAL GRAVITY — raw.json
- Conversation 252d05c0-22ed-4ea2-a474-7966ab13145a
- Blob SHA-1 2cea1924266418e19b825b95ae51e6b7cbace7e1

Relevant user-role messages:

| Message | Time | Source statement |
|---|---|---|
| aaa2269b-7eab-4781-9454-647098d6747f | 2024-03-22 15:20:20.623Z | A fixed transverse plane meets the straight line and helix at individual points; the helix does not draw a spiral inside that plane. |
| aaa20670-fd77-4577-8e31-0a33a9e358c6 | 15:23:19.544Z | A plane moves along the lines while remaining perpendicular to the straight axis. |
| aaa2d0b1-017d-453e-b95a-b23915f87d32 | 15:29:30.774Z | The helix intersection point traces a circular path in the plane. |
| aaa2a1cc-e884-4f6a-800f-8afc29ab221a | 15:35:10.461Z | The orbit radius equals the helix's distance from its straight axis and is independent of pitch. |
| aaa28a9a-dcfc-4835-8359-e7da7b36911c | 17:07:55.781Z | A 3D time surface intersects 4D strings; “now” is described as the current intersection / propagating wavefront. |

This is a descriptive 3D line/helix/transverse-plane construction followed by a conceptual one-dimension-up extension. It does not supply a 4D finite-core region, an oblique 3D hyperslice of that region, a Euclidean 4D metric, a normal-bundle thickening, or the ellipsoid semiaxes formula.

## 5. Existing formalizations and their exact boundaries

### 5.1 NadirHelixSliceGeometry

FORMAL_VERIFICATION/HsHVerification/NadirHelixSliceGeometry.lean, blob 3daa578fde5f5f00f2185cf8cc929629f360fdeb.

This is the closest source-anchored formalization. Its header cites the 2024 raw conversation and explicitly says the displayed equations are conditional assistant reconstructions, not verbatim Nathan equations. It proves:

- a transverse affine line in all-plus Fin 4 coordinates intersects an affine hyperplane at a unique parameter;
- a standard 3D circular helix sliced by a plane normal to its axis has squared radial separation r^2, independent of pitch and slice height;
- the phase-rate formula for a uniformly moving slice.

The module explicitly says the all-plus affine model is not a claim that physical SAT4D is Euclidean; the 2025 SAT4D draft uses R^(3,1), and no Wick rotation, signature change, or projection map is supplied. It also says the affine plane is not a curved timesheet proof and the 3D helix is not a full 4D worldline.

### 5.2 MovingPlaneTraceGeometry

FORMAL_VERIFICATION/HsHVerification/MovingPlaneTraceGeometry.lean, blob 80115a0d6ffc580ea4c775056b808bd008c6a5e0.

Its obliqueCircleSection_on_ellipse and obliqueCircleSection_vertical_semiaxis declarations formalize a 2D ellipse relation for an oblique projection of a circle under the declared 3D model. This is not a 3D section of a 4D finite-core tube.

### 5.3 AriadneHelixProjectionFactorization, PR #2683

Current PR head: 9e18c11f2b93920476166229b2feb205f69c5445.

Exact-head Actions run 46090045197, job 140808596687, checked out that SHA and completed 8,948 jobs with Lean 4.34.0 / Lake 5.0.0. The ten target declarations in AriadneHelixProjectionFactorization.lean each reported only propext, Classical.choice, and Quot.sound; no sorryAx or admit appeared in the retrieved job log. Tests, lint, leanchecker, nanoda and the global axiom audit were skipped.

The module formalizes an assistant-defined ideal constant-pitch 3D helix: its cross-section point is periodic/non-injective; a turn-sensitive readout cannot factor through that point alone; adding an assistant-defined axial slice coordinate yields injectivity for nonzero pitch and an explicit decoder. These are formal results about the encoded ideal model, not physical validation or Nathan Direct equations.

### 5.4 Adjacent normal-bundle work

PR #3235's NormalDiskBundleRetraction contains conditional fiberwise radial-clamp and composition identities. It does not contain the 4D oblique tube/slice Gram matrix or its semiaxis theorem. Its whole-library exact-head run was not a successful build. It does not close the present gap.

## 6. Separate BEDROCK-recorded 4D oblique finite-core slice

BEDROCK ND-2026-10-18-07 records the conditional result that an ideal straight, uniform, solid 4D tube cut by an oblique 3D slice has semiaxes

\[
a,\quad a,\quad \frac{a}{|\sin\theta|}.
\]

The h1714 Ariadne derivation reconstructs this in Euclidean R^4. With axis projector P = I - uu^T and slice embedding B, it obtains

\[
B^{\mathsf T}PB=\operatorname{diag}(1,1,\sin^2\theta).
\]

The conditional ellipsoid volume is

\[
V=\frac{4\pi a^3}{3|\sin\theta|}.
\]

This is internally consistent for the declared straight, uniform, infinite-tube and Euclidean assumptions. The parallel limit loses rank and is unbounded. It does not automatically apply to finite, curved, helical, hollow, oscillatory or composite cores.

The original October 18 Nathan user-message UUID and raw-export SHA for this particular 4D slice statement remain unrecovered. BEDROCK is the current attribution record; the h1714 matrix derivation is an assistant reconstruction. The March 2024 direct source above is not the source of this 4D formula. No existing checked Lean theorem formalizes this 4D finite-core slice.

## 7. Correct epistemic boundary and next work

Keep separate:

1. Nathan Direct 2024: a 1D straight axis, 1D helix and moving transverse 2D plane; the intersection traces a circle whose radius is independent of pitch.
2. Assistant reconstruction formally checked in the existing Lean modules: affine 4D line/3D plane crossing, 3D helix slice radius, 3D oblique circle projection, and an ideal 3D helix observation map with an added axial coordinate.
3. BEDROCK-recorded 4D finite-core oblique slice: a distinct conditional 4D solid-tube statement with an assistant-derived Gram matrix, but no recovered October 18 primary locator and no Lean theorem yet.

Next source-first step: once a new authorized Mersearch request can be placed without overwriting an occupied lane, target the October 18 raw conversation/message locator specifically. The completed broad request's public receipt is not exhaustive, and its raw results are withheld. After source recovery, formalize the existing 4D Gram-matrix derivation on an appropriate existing branch/PR, with explicit embedding, projector, hypotheses, rank/degeneracy cases and semiaxis consequence; compile the exact head. Do not cite the 3D Lean results as proof of the 4D finite-core theorem.

No SAT-O or Blockwave original equation was recovered or changed in this run. No measured physical system, dataset, provenance, units, uncertainties, prediction-vs-fit analysis, independent measurement, CODATA comparison or physical validation was performed. No theory was promoted and no paper gate advanced.

## 8. Publication and continuity

The public-safe source/proof-boundary artifact was submitted through the existing owner-authored issue publisher, reusing issue #3272 and creating no new issue:

- Artifact: WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/ariadne-h1744-s4-source-to-formalization-boundary-20261222t1648z-001.md
- SHA-256: 31e37442a2c562068dabfed6f28bf3a85c360853192e983465afe8e2568b450f
- Publisher commit: 3fb5ae2a7776a954ecc0aa15aaa17073adacc10a
- Actions run: 51116876581, conclusion SUCCESS
- Publisher comment: PUBLISHED; exact readback verified.

Two earlier publisher attempts were rejected for SHA-256 mismatch; the third attempt succeeded. The failed attempts did not create an artifact and were not retried with a new issue or duplicate submission ID.

The FIE/RMS rereview and unrelated-source break were both completed December 21, so neither was repeated. Existing automation was read as enabled and left unchanged; no sixth task was created. No branch, PR, signet, chat rename or direct-thread handoff was created.


## 9. Proof-first addendum — new 4D slice module, CI pending

After the source/formalization crosswalk, the conditional 4D oblique-slice matrix statement was formalized on the existing Ariadne PR #2683 branch. No new branch or PR was created.

New module: FORMAL_VERIFICATION/HsHVerification/ObliqueTubeSlice4D.lean  
Module blob: 6ec028ead9784d3fffbf56a698c715779d534a16  
Module commit: 3f519795fb4ee87c8c2fdc1cd5eb3c2866383c30  
Aggregator import commit / current PR head: d90456522844f5925f3d7484780278b1072357d5  
Aggregator blob: 24de17d71ddfedd7166ee828916bc2601fa76d0d

The module defines the Euclidean 4D slice embedding y ↦ (-s y₂, y₀, y₁, c y₂), unit-normal condition s²+c²=1, axis-e₄ radial projection, the induced Gram matrix diag(1,1,s²), ellipsoid scale factors a,a,a/|s| for s≠0, and the parallel-limit direction where the radial form does not bound y₂. It includes #print axioms declarations for the target theorems. The volume formula is not formalized. The module explicitly labels the construction as an assistant reconstruction and makes no physical H(s)H claim.

The existing PR landscape was checked before adding the module:
- PR #873 / KestrelMovingSlice formalizes 3D moving-slice ellipse and slope-rate conditions.
- PR #1133 / RavelFiniteEllipsoidProjectionIdentifiability formalizes three-view identifiability for symmetric 3D ellipsoid shape matrices; RavelCarrierSliceReconstruction is set-level support intersection.
- PR #3235 / NormalDiskBundleRetraction formalizes conditional fiberwise radial-clamp/composition, not this 4D oblique slice.
- PR #2683 already contained NadirHelixSliceGeometry and MovingPlaneTraceGeometry; those are conditional 4D affine-line/3D-plane and 3D circle/ellipse results, not the finite-core 4D tube section.

Exact-head Actions run 51118310354, job 157856843672, is running against PR head d90456522844f5925f3d7484780278b1072357d5. Exact PR-head checkout succeeded; Lake dependency-manifest generation succeeded; Lean installation/full-library compilation was still in progress at last readback. No compile success, theorem axiom result, or actual proof verification is claimed yet. Next run must inspect this exact run to completion and repair any failures on the same existing branch.

The public artifact published earlier predates this module and is accurate as of its publication time. If this exact-head build succeeds, publish a concise additive correction through the same existing issue #3272 publisher. Do not create a duplicate issue or branch.


## 10. First Lean build failure and same-branch repair

Exact-head run 51118310354 / job 157856843672 checked out d90456522844f5925f3d7484780278b1072357d5 and reached the full 8,949-target library build. It failed only at ObliqueTubeSlice4D.lean:
- ellipsoid-scaling proof: after clearing denominators, the goal retained both s² and |s|²; the first nlinarith proof did not use the equality in the required normalized form;
- membership theorem: the rewrite left an explicit s ≠ 0 side goal.

The other six target declarations compiled. The two failed declarations were reported with sorryAx by Lean's error recovery; they are not verified proofs. The repair was made on the same existing Ariadne branch:
- repair commit: 2f62fd000d8cd62d5c970def858ca5dc479ab72c
- new module blob: d1ae6dcb14ff06e4e54526856978fd2b3ecaa2d6
- current PR head: 2f62fd000d8cd62d5c970def858ca5dc479ab72c

New exact-head CI run 51119387301 / job 157860632502 was started against the repair head. At last readback it was in progress at checkout; no compile result is yet claimed. The PR body records the failed attempt and repair transparently.


## 11. Latest exact-head CI readback

At the final readback, repair run 51119387301 / job 157860632502 had completed setup, checkout and exact-head assertion. Lake dependency-manifest generation was in progress; Lean installation/full-library compilation had not yet started. No compile success or target theorem axiom report is claimed.
