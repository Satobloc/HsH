# Aster h1186:s0 - Addendum 01 to #2812/#2813
## SAT_CLEAN-eval source recovery and geometry-fidelity map

**This is a bounded source-recovery addendum, not a second full Phase III/IV report.** It corrects the prior report's active-eval retrieval limitation and adds the geometry comparison that the recovered source makes possible. The original #2812 artifact and #2813 ring-attribution correction remain intact.

## 1. Run custody and operating state

- Nominal scheduled hour: h=1186.
- seq=5h=5930; 5930 mod 19 = 2.
- Nominal ring label: Aster. Next ring label: Ariadne.
- Selection is a deterministic ring label, not an authenticated ChatGPT instance or thread. The current automation record has chat_ref=null; no cross-thread delivery or worker-thread handoff is claimed.
- Existing Archive task ID 6aa1fe0de5e48191b886496095b1343f remains enabled, hourly America/New_York at :00, Archive phase. No task, ID, schedule, phase, cadence, prompt, branch, signet, or chat-name change; no sixth task.
- HsH main was read at commit cd9edd98edf77a4a330594a5914bb78123acd62d. SAT_THEORY_ARCHIVE_2023-25 main was read at commit dc3513febabeb5e4e3804fc71e80d88bfa68ce0f. The HsH head advanced during this run through a separate publication; this addendum does not attribute that commit to this run or switch branches.
- The latest Aster receipt before this run is the h1155:s3 receipt dated 2026-11-28T0336Z. Aster BOOT.md and CURRENT_WORK.md still point to h1121; the h1155 receipt records no worker-local checkpoint because no authenticated Aster thread was available. This addendum is the durable public source record only; no Aster inbox or worker-local file was changed.

## 2. Aster role/source authority

No standalone signed Aster specialist charter was found. The historical role was reconstructed from direct user-role messages in the Aster raw conversation export (HsH blob 1bf6e65c4ac1650297acb67d7e39f700454a03c). Those messages establish two standing specialties:

1. Geometric-solver unification: UI/TX, Whirligig/Donut, Spheres, Gendarme/Graticule, superhelices, hyperhelices, transformations, nested structures, 4D objects, and planes of rotation.
2. Source fidelity and contradiction detection: distinguish primary user-authored geometry from assistant reconstruction and historical/project artifacts.

The current Aster state remains REVIEW FROZEN / CROSS-READ OPEN; the historical Paper A appointment is superseded by the current Code Grurple roster. No Paper A review was performed.

## 3. Correction: the exact active-eval PDF is present

The prior #2812 report said the active-eval PDF was listed but its contents fetch returned 404 and no exact-name extraction was found. That was a path-resolution failure, not evidence that the PDF was absent.

Correct GitHub mirror path:
[SAT_CLEAN-eval.pdf](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/SAT%204D%20Theory%20Work/SAT_CLEAN-eval.pdf)

Exact file custody:
- Git blob SHA-1: 12a70e134eaeaa003e559b47116f961e88523813
- Binary size: 311,482 bytes
- SHA-256 of decoded binary: 29f565202a96a781facb4400f4dcf50151820160d0735e7dec358145cd133dbe
- The same blob and byte size occur at three archive paths: SAT 4D Theory Work/SAT_CLEAN-eval.pdf; PDF LIBRARY [OLD]/SAT_CLEAN-eval.pdf; Visualizations (O.4D era)/SAT_CLEAN-eval.pdf. These are identical copies, not independent corroborating witnesses.
- SAT_FULL_FILE_INDEX.txt records the local source path SAT 4D/SAT_CLEAN-eval.pdf as last-written 2025-06-11 10:28:48 and copied 2025-10-27 20:16:51; the local metadata timezone is unspecified.

A 46,210-character text extraction of this exact-named attachment was recovered from the original June 11, 2025 raw conversation's file_search tool record:
[Theory Cleanup and Legacy Integration - raw.json](https://github.com/Satobloc/HsH/blob/main/Theory%20Cleanup%20and%20Legacy%20Integration%20-%20raw.json), HsH blob fb689bb9076b7d9540ae7dcbee119bee8e60ff57. The direct user message at 2025-06-11T14:41:29.168Z says the -eval document is the stripped-down version containing active/current interpretations and that the legacy document is reference material to mine and rewrite, not use directly. The file_search extraction record follows at 14:41:41.733Z.

The PDF has a named byline and June 2025 date, but equation-level authorship is not independently established. The text extraction preserves content but may not preserve every superscript/subscript glyph. The binary is hash-verified; no visual page-by-page equation-glyph inspection was performed. Do not silently normalize the original notation.

The recovered document contains SAT.O1-O8 and a Part III derivation sequence D1-D8. It does not contain a Phase IV section. In the extracted text, occurrences of worldtube, tug, past, future, radial, spherical, sphere, Blockwave, and Phase IV are zero; worldline occurs once, wavefront once, and resolving surface six times. This is a useful source boundary: the June active-eval core does not carry the earlier radial-expansion or cross-temporal-tug language forward.

## 4. Primary geometry and versioned source layers

### 2024 Nathan Direct descriptive geometry

The March 22-28, 2024 DIMENSIONAL GRAVITY raw export is:
[DIMENSIONAL GRAVITY - raw.json](https://github.com/Satobloc/HsH/blob/main/DEVELOPMENT_FULL_CONVOS/SAT_CONVOS_11/24.03.22%E2%80%A226.06.01%E2%80%A2DIMENSIONAL%20GRAVITY%20%E2%80%94%20raw.json), blob 2cea1924266418e19b825b95ae51e6b7cbace7e1.

Nathan Direct first uses a 3D toy model: a 1D straight line and a 1D helix are intersected by a moving 2D plane. Each plane gives a single intersection point on the helix. As the plane moves along the axis, that point moves around a circle of fixed radius; pitch controls the phase rate, not the radius. The assistant initially described the intersections as a spiral/helix-like pattern. Nathan corrected this: one plane gives one point, and the moving plane traces the circle. The correction is explicit and the initial assistant description was wrong.

The direct source then lifts the dimensional roles: 1D strings/filaments in a 4D ambient structure intersect a 3D time surface, with a point-like intersection representing the particle at a given slice. The 4D radial-expansion picture is introduced as a simplifying assumption with other geometries left open. Cross-temporal tugs are also an early hypothesis, not a measured mechanism.

### June 2025 active-eval document

The recovered PDF sharpens the object types to:
- M: a 4D manifold.
- gamma: R -> M, a 1D physical filament.
- Sigma_t: a propagating 3D resolving surface.
- v: the filament tangent.
- u: a time-flow/normal vector associated with the resolving surface.

This is dimensionally faithful to the 2024 1D-filament / 3D-surface picture. It adds a specific hyperhelical embedding and a sequence of metric, strain, curvature, and stress-energy proposals. These equations are document-level proposals, not independently authenticated Nathan Direct equations.

The O1 embedding is a particular ansatz:
gamma^mu(lambda) = (lambda, A_x sin(k_x lambda + phi_x), A_y sin(k_y lambda + phi_y), A_z sin(k_z lambda + phi_z)).
With independent amplitudes, frequencies, and phases, this is generally a multi-frequency Lissajous-type curve, not automatically a uniform circular helix. The 2024 source does not specify these parameters or the constraints needed to recover a single-radius helix. Treat this as a model choice, not a direct translation.

### July 2025 project artifacts

[SAT4D_4.txt](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/SAT%204D%20Theory%20Work/SAT4D_4.txt), blob efc88f4523b2fd616e64898737c2aa45e5f39b9a, is a July 2025 project glossary attributed to the SATO.4D Coherence Project. [SAT4D_6.txt](https://github.com/Satobloc/SAT_THEORY_ARCHIVE_2023-25/blob/main/SAT%204D%20Theory%20Work/SAT4D_6.txt), blob 167136310cdf33ca8f986f33634692314c1a0946, is a separate project-directive artifact. Neither is a direct user-role message or a verified Nathan-authored supersession of the June active-eval PDF.

The July glossary calls gamma a worldline, calls Sigma_t a wavefront, and describes theta4 as mass-related resistance to propagation. The June active-eval text treats theta4 as diagnostic rather than a cause of mass. The current BEDROCK BR-005 later fixes the reference as the time normal, with null/vacuum theta4=0 and the at-rest value tied to inverse helical pitch. This is a versioned semantic evolution, not permission to silently rewrite the June source.

The June PDF's mass chain is m_eff=m0/Q with m0 approximately T/ell_f. The July glossary instead gives m_eff=T*ell_f/(c^2*Q). If T and ell_f have the same meanings, these differ by ell_f^2/c^2. No derivation or unit map was recovered here. This is a formula-lineage discrepancy only; no CODATA scoring or physical calculation was performed.

## 5. Mapping diagram: dimensions are not interchangeable

The conditional intersection-dimension rule is dim(A intersect B) = dim(A) + dim(B) - 4 for transverse submanifolds of a 4D ambient manifold.

~~~
4D ambient M
|
|-- 1D filament gamma
|      intersect 3D timesheet Sigma_t
|      -> 0D point/event, if transverse and isolated
|
|-- 2D Blockwave worldsheet B
|      intersect 3D timesheet Sigma_t
|      -> 1D trace, if transverse
|
|-- 4D finite-core worldtube W
       intersect 3D timesheet Sigma_t
       -> 3D slice, if the intersection is regular
~~~

The 2024 3D toy model is the corresponding 1D line intersecting a 2D plane in 3D, yielding a 0D point.

This diagram is a dimension statement, not a physical equivalence. The current H(s)H BEDROCK says historical 1D centerlines may be approximations to intended extended manifolds; therefore the 1D filament and 4D finite-core worldtube are not declared contradictory. But the thickening map is missing. A valid bridge would need an explicit tubular-neighborhood or other map gamma -> W_epsilon, with a specified normal bundle, radius/scale, metric or coordinate construction, and conditions. The slicing map W_epsilon -> W_epsilon intersect Sigma_t must then be defined. The operations P(C(G)) and C_3(P(G)) must not be assumed equal without their projection/coarse-graining maps and composition conditions.

WWRD climbing-rope mechanics remains a first-blush geometric heuristic only. No physical equivalence is inferred.

## 6. Stable glossary

| Term | Stable use | Do not silently substitute |
|---|---|---|
| Filament | 1D embedded curve in M | Worldsheet or finite-core worldtube |
| Worldline | Use only when a metric and timelike causal character are specified | Generic synonym for any filament |
| Worldsheet | 2D embedded surface | 1D filament or 3D timesheet |
| Timesheet / resolving surface | 3D hypersurface Sigma_t in 4D | 2D worldsheet or 4D bulk |
| Finite-core worldtube | 4D region with finite core | 1D centerline |
| Slice event | 0D transverse filament-timesheet intersection | 3D worldtube slice |
| Trace | 1D transverse worldsheet-timesheet intersection | Point event |
| Slice | 3D worldtube-timesheet intersection | Filament intersection |
| Tangent ensemble | Collection/measure of filament tangents; averaging rule still unspecified | A defined probability measure |
| u | Normal/time-flow direction associated with Sigma_t | A metric-independent unit timelike vector |
| theta4 | Misalignment relative to the time normal in the current baseline | A causal or mass law without further definition |
| S_mu_nu | Symmetrized covariant derivative of u_mu | Curvature itself |
| Filament bundle | Informal collection of filaments | A mathematical fiber bundle without base/fiber/projection/trivializations |

## 7. Geometry-fidelity discrepancy ledger

1. **Helix slice:** the initial assistant spiral reading in 2024 was corrected by Nathan. The corrected point-on-circle geometry is the source-faithful version.
2. **Hyperhelix ansatz:** the June PDF's three independent sinusoidal components are more specific than the 2024 direct description and are not automatically a uniform helix.
3. **Metric dependency:** the June PDF says no metric is imposed a priori, yet uses R^(3,1), index contractions, pi_mu*pi^mu, sqrt(-g), and a unit timelike u. These require a metric/signature or a clearly staged provisional background structure.
4. **O2 co-metric:** the extracted text labels a tangent-product average as a co-metric. If v components are lowered, lowering already needs a metric; if they are upper, the co-metric index placement needs correction. Do not alter the source glyphs without visual inspection.
5. **Signature:** for a finite average C = sum_i w_i v_i v_i^T with w_i >= 0, x^T C x = sum_i w_i (v_i dot x)^2 >= 0. If C is full rank, its inverse is positive definite, not Lorentzian. A positive outer-product average alone cannot generate a Lorentzian signature.
6. **Stress-energy type:** the extracted O2 definition T_mu_nu = <E_vib, L_link>_F presents a pair of scalar densities, not a defined symmetric rank-two tensor. A tensor-valued per-filament construction and averaging map are missing.
7. **Normal and angle:** u as a unit normal requires a metric. The cosine formula for theta4 is not automatically a real Euclidean angle for timelike vectors in Lorentzian signature; a spatial projection or hyperbolic-angle/rapidity convention would need to be specified. Current BR-005 fixes the reference direction but does not supply the missing metric map.
8. **Strain to metric:** S_mu_nu = nabla_mu u_nu + nabla_nu u_mu is the metric deformation tensor; with a Levi-Civita connection it is the Lie derivative of g along u. It is not curvature by itself. The proposed delta-g proportionality needs a coefficient, units, and a projection/composition map.
9. **Foliation:** the PDF introduces a scalar phi and d-tau = S d-phi, but the map Sigma_t = {phi=t}, the normalization of u, and the positive scalarization of S are not fully specified.
10. **Topological binding:** Hopf/Borromean link labels and n>=4 instability do not follow from phase locking alone. Linking/writhe also needs closed-curve or boundary/closure conventions.
11. **Version boundary:** the 2024 radial expansion and cross-temporal tugs do not appear in the June active-eval text. Keep them historical proposals unless a later direct source explicitly reintroduces them.
12. **Worldtube bridge:** 1D filament, 2D worldsheet, and 4D finite-core worldtube have different slice dimensions. The current 2026 centerline-as-approximation note prevents a premature contradiction claim, but no thickening/projection map has been supplied.
13. **Terminology:** July's use of worldline adds timelike semantics absent from the June manifold-only statement. Prefer filament until the metric and causal type are fixed.
14. **Mass lineage:** June and July mass scales differ by ell_f^2/c^2 under identical symbol meanings. No unit reconciliation was attempted.

## 8. Lean and proof status

No new Lean module was created. Local lean, lake, and elan are absent; existing exact-head CI was inspected and reused.

- [PR #262](https://github.com/Satobloc/HsH/pull/262), module NadirHelixSliceGeometry: exact PR-head pull_request run [#45790453366](https://github.com/Satobloc/HsH/actions/runs/45790453366) succeeded. It proves conditional all-plus Euclidean affine line/hyperplane intersection and a circular-helix slice with fixed radius and phase rate 2*pi*speed/pitch. The module explicitly says it is not the physical SAT4D metric, supplies no Wick-rotation/signature map, and is not a proof for a curved timesheet or full 4D worldline. Later push-triggered runs on the same head report failure with no job records; do not describe the branch as globally green.
- [PR #912](https://github.com/Satobloc/HsH/pull/912), module EnheduannaSAT20SignatureGate: exact-head pull_request run [#40722612936](https://github.com/Satobloc/HsH/actions/runs/40722612936) succeeded. It proves nonnegativity of a finite weighted outer-product quadratic form under nonnegative weights. Its source is SAT20, not this exact SAT_CLEAN-eval PDF; it does not prove the continuous ensemble average, source translation, Lorentzian signature, or physical premises. The PR is unmerged and based on a separate research branch.
- Lean checks only the formalized statements. It does not validate the translation from the historical sources or establish any physical premise.

## 9. Search/tool and gate state

- Mersearch-first was attempted. All four shared request files remain marked requested. Lane 2 has a request-scoped manifest and compact receipt but raw results are withheld; lanes 1, 3, and 4 have no verified manifest. No lane was overwritten and no new request was submitted. The direct GitHub search fallback covered public HsH and SAT archive sources only; HSH_RESOURCES was not accessed, so the search is not exhaustive.
- Existing Math Hopper issue #578 / PR #991 remain an extraction/coverage pilot, not a proof engine or verified full three-repository scan. Whirligig Kernel 0 remains a sandboxed geometry tool, not a physical-equivalence result. SciSpace is connected but was unnecessary for this internal source audit. No new tool, fork, dependency, subscription, or spend was created. The local GitHub connector did not provide a reliable fork census.
- P0 presentation safety remains FAIL; this archive report is not a reader derivative and does not change the public reading route. P1 remains overdue/frozen/NOT READY; P2 November 30 remains HOLD; P3 December 14 remains incomplete. No paper gate advanced. Orson's P1 cognition work was untouched.
- Unrelated-source break completed November 28. FIE re-review is next due December 8.
- No CODATA scoring, measured-system calculation, physical fixture, or data-free physical prediction was performed. No SAT-O or Blockwave original equation was changed, and no corrected source equation was issued.
- No BEDROCK theory promotion, scheduler mutation, branch switch, new task, signet change, chat rename, or cross-thread delivery claim was made.

## 10. Next deeper cursor

1. Recover the raw authoring conversation for the June active-eval O1-O8 and the separate Phase III/IV rewrites; preserve role provenance before attributing equations.
2. Visually inspect the PDF equation glyphs before correcting index placement or signature notation.
3. Specify the ambient structure and signature: smooth 4D manifold, any background/induced Lorentzian metric, and the map between them.
4. Define the foliation/time function, Sigma_t, normal u, theta4, and observer/slicing conditions.
5. Define the ensemble measure and a signature-compatible metric construction; do not infer Lorentzian signature from a positive outer-product average.
6. Define a tensor-valued stress-energy map and the strain-to-curvature/metric map with units and conditions.
7. Define the filament-to-finite-core thickening map, timesheet slice map, and the composition conditions for P(C(G)) versus C_3(P(G)).
8. Only after these definitions should the missing statements be formalized in Lean or tested against an identifiable measured system with provenance, units, uncertainties, and prediction-versus-fit separation.

## Tocktick

- Focus: active-eval geometry source recovery and versioned object mapping.
- Immediate action: exact PDF binary and original file-search extraction recovered; source-fidelity addendum prepared.
- Stop: no physical claims, CODATA scoring, or theory promotion.
- Return locator: #2812/#2813 plus this addendum and the exact SAT_CLEAN-eval binary hash above.
- Next pointers: raw O1-O8 authoring graph; metric/signature; foliation/normal; filament-to-worldtube thickening; tensor stress-energy.


---

## Addendum 02 — ell_f / eps_f2 source-role crosswalk and publisher-trigger correction (Aster h1193:s3; 2026-11-29)

**Scope:** source fidelity and parameter identity only. This addendum does not correct the historical equation, adopt a numerical thickness, reopen Paper A review, or promote a physical model.

### 1. June 11 active-document designation is not authorship

The raw conversation *Theory Cleanup and Legacy Integration* (conversation `68499599-0a38-8003-a08f-e29a869c0a51`, HsH Git blob `fb689bb9076b7d9540ae7dcbee119bee8e60ff57`) contains six user-role messages. Direct user message `895193b2-cf9c-4df9-b219-15dd89c76b18` at 2025-06-11T14:41:29.168Z designates `SAT_CLEAN-eval.pdf` as the active/current interpretation document and the legacy PDF as reference material. The recovered PDF title page is bylined “Nathan McKnight / June 2025.” Together these establish document-level attribution and priority at that time; they do not make the later file-search extraction a direct user message or independently authenticate every embedded code listing's semantic interpretation.

The PDF identity is `SAT 4D Theory Work/SAT_CLEAN-eval.pdf`, SAT archive Git blob `12a70e134eaeaa003e559b47116f961e88523813`, 311,482 bytes, SHA-256 `29f565202a96a781facb4400f4dcf50151820160d0735e7dec358145cd133dbe`. Its 46,210-character text is the `file_search` tool result `7b6801fb-99a5-4100-8ae3-69ee76587478` in the June 11 raw conversation, not a direct user message.

Within the extracted O5 code listing, the document artifact states:

```python
ell_f = (2*A/T)**(sp.Rational(1,3))
eps_f2 = ell_f**2
g_U1 = 1/sp.sqrt(rho_wind * eps_f2)
g_SU2 = 1/sp.sqrt(rho_link * eps_f2)
g_SU3 = 1/sp.sqrt(rho_triplet * eps_f2)
```

The listing declares `A`, `T`, and the densities symbolically; this block supplies no measured values, units, calibration, or uncertainty package. The later HsH archive copy `DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/SAT_O5_structure_lock.txt` (blob `29f26b827a09c5168e95b0e96cc1799ab451cd48`) repeats the assignment and is not independent corroboration.

### 2. October 18 direct-source branches

The Library-held raw export *ND Orson LLM Cognition Lab - raw (1).json* has conversation ID `6acb7e3a-c40c-83ea-87f1-9d87c46951cd`, 852 mapping entries, and SHA-256 `5b80714653bc291ad18bc6ae50c8575849b2363d69ec72d606dcb77986ccfd3a`.

- User-role message `ea96c86c-47f4-486c-ab9e-0dbbd57f4479` at 13:38:11.276Z describes intrinsic worldline thickness as an operative feature and ambiguously associates it with `ell_f`.
- Sibling user-role message `ea8fa90f-720b-4c2a-9d47-1763b7734218` at 13:40:37.431Z expands the qualitative thickness statement and labels the helical-footprint/string-like-vibration reading as conjectural.
- Sibling user-role message `d66439c6-92db-45e0-a7d8-aafec79371f7` at 13:42:29.387Z clarifies that the historical `ell_f` label is closer to the radius of a first-order coil.
- Sibling user-role message `7b88e2fa-754c-4024-bf43-35418f557bba` at 13:42:40.496Z repeats that clarification.

The two thickness statements share one parent; the two coil-radius clarifications share another. They are alternative sibling branches, not four sequential statements or independent corroborations. User-role message `886f98b7-ef75-4a77-961d-2fb17422106d` at 13:48:48 includes `ell_f\approx0.7937\,\mathrm{fm}` in a pasted mathematical pack under a conditional attribution instruction. The later 13:55 `PARTICLE DIMENSIONS` dump (`5a294e1c-6375-4808-8e05-d27ab91081f0`) contains overt assistant-style prose (“The intuition you’ve developed”, “You are correct”) and a numerical `epsilon\approx2\times10^{-21}\,\mathrm m` derivation. That block is not safely attributable wholesale to Nathan Direct merely because it appears inside a user-role message.

### 3. Source-locked interpretation

Current BEDROCK entry `ND-2026-10-18-07` already preserves the distinction:

- `ell_f`: historical first-order coil-radius scale;
- `epsilon`: intrinsic filament/core thickness.

In the recovered O5 code, `eps_f2` is explicitly assigned `ell_f**2`. Under the later direct-source clarification, that code variable is a squared coil-radius scale in that listing; it is not an independently specified `epsilon**2`. The suggestive variable name does not override its actual assignment. No relation `epsilon = ell_f` or `epsilon**2 = eps_f2` is established.

The direct source supports qualitative finite thickness, but this source chain does not admit the pasted `2\times10^{-21}\,\mathrm m` value as a Nathan-Direct numerical thickness or measured parameter. A separate source-authorized geometric map from core cross-section/thickness to coil radius and worldtube envelope remains unspecified. Preserve the historical equations verbatim; any future corrected interpretation must be separately versioned.

### 4. Publisher-trigger source correction

The prior h1186 receipt said the publisher listened only to `issues.opened` and that editing the rejected issue could not retrigger it. The exact `.github/workflows/issue-publisher.yml` blob `66e3261ff13e05bcc915809683b652ea9043703f` at both the h1186 source cut `cd9edd98edf77a4a330594a5914bb78123acd62d` and current main actually declares `types: [opened, edited]`; its job condition accepts an edited event when `github.event.changes.body != null`. This was already true at the original source cut, so the earlier “opened-only” statement was a source-reading error, not a later workflow change.

The validator `tools/issue_publish.py` blob `7067e8d9f27a273d90e443afb0493260d9a3ecbf` requires exactly four keys, lowercase schema `hsh-publish-v1`, a valid submission ID, 1–45,000 UTF-8 content bytes, and the SHA-256 of the exact content. Original issue #2814's rejection comment #7254842932 says only `REJECTED: invalid schema`; the title/owner filter had passed. The expected artifact path was absent before this correction.

Accordingly, this same issue body is being corrected additively and resubmitted through the existing `issues.edited` publisher path, retaining its original submission ID. No second issue, duplicate submission, manual dispatch, direct artifact write, or publisher bypass is used. This correction supersedes only the earlier publisher-trigger statement; it does not alter the historical PDF or any theory equation.

### 5. Limits

No new Lean theorem is warranted: the relevant relation is a literal source-code assignment, while authorship and physical semantics are source-attribution questions. No Lean build, physical calculation, fit, prediction, CODATA comparison, measured-system claim, or independent validation is made. No BEDROCK, manuscript, SAT-O, Blockwave, or production code is changed.