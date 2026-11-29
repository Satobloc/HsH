# Ravel h1177:s3 — dependent-time graph branch and explicit projections

**Status at submission:** `LEAN_EXACT_HEAD_PENDING`; the first exact-head attempt failed on a Lean parser error, the syntax was corrected, and a second exact-head run is in progress. This is a distinct companion to [issue #2744](https://github.com/Satobloc/HsH/issues/2744), not a duplicate of its independent-time product-domain report.

## Source and role recovery

The selected ring label is Ravel (index 17); next is Orson Vay (index 18). The deterministic selection is not authentication of a current Ravel ChatGPT thread. No authenticated current Ravel thread was established.

Two original Library conversation snapshots were byte-inspected and parsed:

- Ravel source conversation `6a9d1a23-4fac-83ea-b76f-6805ece3ee9f`: 12,408,770 bytes; Library-snapshot SHA-256 `b3be177e6ac888dd27a902e25641f626285cd719faef4af624a81877c76830ba`; 2,394 mapping nodes; 2,044 nodes on the exported current ancestry. The direct user-role source messages used here are on that active ancestry.
- ND Workshop Relay :24 | Geometry conversation `6aecede1-4c08-83e9-abc4-da64f59a4f51`: 8,331,175 bytes; Library-snapshot SHA-256 `875cded95fc0c693c610f2d4b58e5966fd4f407c4b3384d6927da601bba5413d`; 1,150 mapping nodes; 1,005 active-ancestry nodes. The cited direct message is on that ancestry.

The snapshot SHA-256 values identify the retrieved Library bytes; they are not Git blob hashes.

Direct Ravel source anchors:
- `3d0ad680-51db-4c79-ad4a-9bbacada24ef`, 2026-09-07T07:46:38.573Z: choose a spatial Kerr section and extend it along the filament; do not treat a full 4D Kerr spacetime as the cross-section of another 4D object.
- `b9805319-9d77-4b43-874a-5af50c0b6ef7`, 2026-09-07T08:06:58.114Z: filament and timesheet distortions are described as mutual accommodation; force is called the primitive. This is a direct project statement, not an established physical law.
- `496a15ea-0263-459d-b815-908f52155b90`, 2026-09-07T10:06:12.842Z: keep the 3D worldworm representation, full 4D bulk representation, and actual 4D view with its 3D slice distinct; the induction-current description is tentative.

Direct role/method anchors:
- `638d13ba-1541-483d-853f-3b6d04b9b1b2`, 2026-09-07T22:30:51.036Z: Nathan names Ravel the primary co-theorist.
- `c5639160-5631-4373-90c2-68d7c4c022de`, 2026-09-08T09:27:54.450Z: conceptual cohesion, drift detection, epistemic hygiene, full-theory probing, methodological risks, and tool/workshop specialization.
- `5590d70d-6525-42aa-9de8-5a7022b189f7`, 2026-09-13T11:22:46.946Z: the objective is accurate presentation of the extant SAT formulation, not persuasion.
- `4fb7a5be-a32d-43c0-b1a2-2c4787423b52`, 2026-09-13T11:49:44.262Z: build an accessible citation lineage linking internal development and published sources.

These are historical direct-user role/method sources, not a separately signed specialist charter. The current Ravel finite-core/geometry remit is preserved.

The separate November 8 direct source `c0520975-02a0-408f-a250-364b88ab7b30` says the preferred model should remain four-dimensional if possible; it distinguishes spatial direction w from proper time while leaving the timesheet construction open among an ER-mouth surface, an intersection, or an older bosonic-temporon wavefront. It describes time as moving along w and discusses a Crullerverse alternative in which a cross-sectional/GR-metric-like structure moves along a toroidal circumference. It supplies no map from w or the circumference to a timesheet, and no differentiable scalar time function on a spatial carrier.

## Substantive formal improvement

Extended the existing [PR #1133](https://github.com/Satobloc/HsH/pull/1133), reusing its existing independent-spatial-time dimension gate rather than creating a new PR.

New namespace: `HsHVerification.RavelDependentTimeGraphGate`.

Conditional construction:

\[
G(x)=(x,\ell(x)),\qquad
\ell:V\to\mathbb{R}\text{ linear}.
\]

Here \(\ell\) is only a supplied tangent linearization of a hypothetical differentiable dependent-time scalar. It is not a recovered source map, measured function, or claim about physical proper time.

New theorem group:
- `dependentTimeGraphEmbedding_injective`
- `dependentTimeGraph_preserves_tangent_dimension`
- `dependentTimeGraph_is_proper_subspace`
- `dependent_four_spatial_time_graph_has_four_dimensional_image`
- `spatialProjection_comp_dependentTimeGraphEmbedding_eq_id`
- `timeProjection_comp_dependentTimeGraphEmbedding_eq_timeTangent`

The two named coordinate projections are explicit linear maps on \(V\times\mathbb R\). Their compositions with the graph embedding are respectively the identity on \(V\) and the supplied \(\ell\).

Consequently, if \(V\) is four-dimensional, the dependent-time graph has a four-dimensional image and is a proper subspace of the five-dimensional independent product \(V\times\mathbb R\). This complements the existing independent-time branch.

The distinction is conditional:
- independent time parameter: a 4D spatial tangent carrier crossed with an independent 1D parameter has a 5D product domain;
- dependent-time graph: if a differentiable scalar time function on the 4D carrier exists, its tangent graph remains 4D.

This does **not** establish that Nathan's source selects the graph branch, that the graph is the Crullerverse timesheet, that it maps to physical 4D spacetime, or that either branch is physically correct. The actual source-defined maps and their compositions remain open.

## Lean execution and limitations

- Previous exact-head baseline: PR #1133 head `ddf63d8ebb31779e844d2a12a18a7dbc3b0250bd`, run [#46119465388](https://github.com/Satobloc/HsH/actions/runs/46119465388), SUCCESS. This predates the new graph theorems.
- First new head `b340f7b8cfd46319f2319058f5dca712bf007683`: run [#46212597070](https://github.com/Satobloc/HsH/actions/runs/46212597070), FAILURE at line 907 due to malformed tuple type ascription. This was a Lean parser/elaboration failure, not a counterexample to the mathematical statement.
- Corrected current head `25b80d896439cb24134ac5f8d9566da0ad12929f`; module blob `17957b0b7077064ab189ce276fcbb99cedd2bc5b`.
- Second exact-head run [#46212954679](https://github.com/Satobloc/HsH/actions/runs/46212954679) is IN_PROGRESS. At submission, checkout is still running; exact-head assertion and Lean compilation have not yet completed.

No proof pass is claimed for the new theorems until the second run completes on the exact current PR head. The PR remains OPEN / DRAFT / UNMERGED. No independent review or merge is claimed.

Even a successful Lean build would verify only the formalized conditional linear-algebra statements. It would not validate the translation from the historical words to the graph model or establish physical premises.

## Retrieval, empirical and governance boundaries

Mersearch preflight found all four request lanes occupied/requested: Lane 1 Calder, Lane 2 Ariadne, Lane 3 Calder, Lane 4 Kestrel. No lane was overwritten and no new Mersearch query was run. The original Library snapshots were read directly; a generic GitHub locator search was used before the Mersearch preflight and is not represented as Mersearch. No private HSH_RESOURCES payload was opened.

No SAT-O or Blockwave equation was retrieved, rewritten, or promoted. No physical dataset, numerical calculation, fit, prediction, covariance reconstruction, or holdout was performed. No real-world measurement is claimed.

P2 remains HOLD for November 30; P1 remains frozen and Orson-owned; P3 remains incomplete. P0 presentation safety remains FAIL/HOLD, with Tern retaining release authority. No production, route, deployment, manuscript, BEDROCK, task graph, scheduler, or automation change was made.

No internal worker receipt or inbox was written because the active discovery-reader safety failure can expose WORKSPACES records. No direct-thread delivery or acknowledgment is claimed.

## Next cursor

1. Verify run #46212954679 against exact PR head `25b80d896439cb24134ac5f8d9566da0ad12929f`; inspect the new theorem-specific axiom reports and record any remaining compile failures.
2. If the build passes, keep PR #1133 draft pending independent review; do not merge or promote.
3. Do not turn the conditional graph into a physical timesheet map without a source-defined construction and explicit projection/composition maps.
4. Preserve Orson's protected cognition remit; no Ravel task is assigned to the next worker.
