# SAT formalism migration — source-led reconstruction, first pass

**Date:** 2026-12-11  
**Branch:** `sat-formalism-refresh-2026-12-11`  
**Status:** WORKING MIGRATION NOTE / NOT CANONICAL / SOURCE EQUATIONS PRESERVED  
**Scope:** Replace SAT-O's status as the current formalism with a reconstruction that can incorporate 4DHH, Blockwave, the early/mid-2026 unit-cell work, and later H(s)H geometry. This note records source findings and exact mathematical gates; it does not claim a completed unified action.

## 1. Decision

SAT-O is retained as historical backbone and equation quarry, not as the current complete formalism.

The migration target is layered rather than a one-step substitution:

1. **Primitive history geometry:** four-dimensional filament/worldline histories and the resolving three-dimensional time surface.
2. **4DHH kinematics:** explicit curve and frame evolution in four-dimensional geometry.
3. **Finite-core/worldtube completion:** carrier position, transported frame, and transverse support are distinct variables.
4. **Resolving-surface/readout interaction:** define the intersection/readout map and its reciprocal response.
5. **Interaction sectors:** Electrogravity and Interbraid Force must acquire distinct, typed geometric functionals.
6. **Effective spacetime/field representation:** introduce a Lorentzian metric or bulk-field action only after the map from the primitive geometry has been specified.

The layers may admit equivalent representations, but equivalence requires explicit maps and conditions. The line action, discrete unit-cell action, worldtube action, and four-dimensional bulk action are not interchangeable measures.

## 1A. Nathan's primary-source hierarchy — controlling

The source-priority instruction for this migration is explicit:

1. **2023–25 archive root:** documents located directly in the root directory of `Satobloc/SAT_THEORY_ARCHIVE_2023-25`.
2. **Bramwell workspaces in both archives:** the complete `..BRAMWELL_WORKSPACE` in the 2023–25 archive and the complete `..BRAMWELL_WORKPLACE` in `Satobloc/HsH`, including source conversations and nested materials.
3. **2023–25 archive H(s)H folders:** all documents under the H(s)H-named folders and subfolders (including `H(s)H Dev +`, `HsH-SAT Roundup 2`, `PRE_HSH_ROUNDUP`, and `[[SAT26 TOOLBOX]]`).

This hierarchy controls over derivative surveys, synthesized status documents, migration drafts, and polished composite actions. The `PRIMARY_SOURCE_MATERIALS.txt` file in the HsH Bramwell workplace is a useful, explicitly non-exhaustive pointer list, not a replacement for the requested root/Bramwell/H(s)H corpus. The archive survey `!_ANNOTATED_ARCHIVE_SURVEY.md` is marked quarantined and must not govern conclusions.

**First-pass source findings requiring preservation:**

- `FOUNDATIONAL.txt` is first-person user-authored framing. It states the productive SAT starting assumptions in terms of empirical Minkowski/worldline representations, hadron and meson braid representations, time-integrated worldline angle relative to the timesheet, the relation of that angle to forces, and reciprocal force exchange between worldline tangent and timesheet. Its claims about what follows—including GR-like metric correspondence—are the user's argued postulates/expectations, not proofs supplied by that document.
- `H(s)H NOTATION.txt` records more than one cosmological manifold proposal, including an expanding Euclidean/toroidal cyclical 4-space and a double-expansion-shell cobordism 6-space. Preserve these as distinct historical model branches; do not collapse them into one geometry or silently promote either as the current H(s)H construction.
- `H(s)H TOOLKIT.txt` is a proposed mathematical-tool inventory (SO(4), S3, Frenet–Serret, symplectic/BV/AKSZ, graph curvature, etc.), not evidence that those structures have already been defined or used in a closed action.
- The Dec. 9 direct Bramwell input proposes a scale-aware action, `$B_{stable}# SAT formalism migration — source-led reconstruction, first pass

**Date:** 2026-12-11  
**Branch:** `sat-formalism-refresh-2026-12-11`  
**Status:** WORKING MIGRATION NOTE / NOT CANONICAL / SOURCE EQUATIONS PRESERVED  
**Scope:** Replace SAT-O's status as the current formalism with a reconstruction that can incorporate 4DHH, Blockwave, the early/mid-2026 unit-cell work, and later H(s)H geometry. This note records source findings and exact mathematical gates; it does not claim a completed unified action.

## 1. Decision

SAT-O is retained as historical backbone and equation quarry, not as the current complete formalism.

The migration target is layered rather than a one-step substitution:

1. **Primitive history geometry:** four-dimensional filament/worldline histories and the resolving three-dimensional time surface.
2. **4DHH kinematics:** explicit curve and frame evolution in four-dimensional geometry.
3. **Finite-core/worldtube completion:** carrier position, transported frame, and transverse support are distinct variables.
4. **Resolving-surface/readout interaction:** define the intersection/readout map and its reciprocal response.
5. **Interaction sectors:** Electrogravity and Interbraid Force must acquire distinct, typed geometric functionals.
6. **Effective spacetime/field representation:** introduce a Lorentzian metric or bulk-field action only after the map from the primitive geometry has been specified.

The layers may admit equivalent representations, but equivalence requires explicit maps and conditions. The line action, discrete unit-cell action, worldtube action, and four-dimensional bulk action are not interchangeable measures.

## 1A. Nathan's primary-source hierarchy — controlling

The source-priority instruction for this migration is explicit:

1. **2023–25 archive root:** documents located directly in the root directory of `Satobloc/SAT_THEORY_ARCHIVE_2023-25`.
2. **Bramwell workspaces in both archives:** the complete `..BRAMWELL_WORKSPACE` in the 2023–25 archive and the complete `..BRAMWELL_WORKPLACE` in `Satobloc/HsH`, including source conversations and nested materials.
3. **2023–25 archive H(s)H folders:** all documents under the H(s)H-named folders and subfolders (including `H(s)H Dev +`, `HsH-SAT Roundup 2`, `PRE_HSH_ROUNDUP`, and `[[SAT26 TOOLBOX]]`).

This hierarchy controls over derivative surveys, synthesized status documents, migration drafts, and polished composite actions. The `PRIMARY_SOURCE_MATERIALS.txt` file in the HsH Bramwell workplace is a useful, explicitly non-exhaustive pointer list, not a replacement for the requested root/Bramwell/H(s)H corpus. The archive survey `!_ANNOTATED_ARCHIVE_SURVEY.md` is marked quarantined and must not govern conclusions.

**First-pass source findings requiring preservation:**

- `FOUNDATIONAL.txt` is first-person user-authored framing. It states the productive SAT starting assumptions in terms of empirical Minkowski/worldline representations, hadron and meson braid representations, time-integrated worldline angle relative to the timesheet, the relation of that angle to forces, and reciprocal force exchange between worldline tangent and timesheet. Its claims about what follows—including GR-like metric correspondence—are the user's argued postulates/expectations, not proofs supplied by that document.
- `H(s)H NOTATION.txt` records more than one cosmological manifold proposal, including an expanding Euclidean/toroidal cyclical 4-space and a double-expansion-shell cobordism 6-space. Preserve these as distinct historical model branches; do not collapse them into one geometry or silently promote either as the current H(s)H construction.
- `H(s)H TOOLKIT.txt` is a proposed mathematical-tool inventory (SO(4), S3, Frenet–Serret, symplectic/BV/AKSZ, graph curvature, etc.), not evidence that those structures have already been defined or used in a closed action.
- The Dec. 9 direct Bramwell input , a Holonomy Bridge, and an `α`-dependent correction. The same Bramwell workspace's Dec. 9 training baseline explicitly says not to presume B is universal or adjustable and not to add a lattice, Z3 gate, holonomy bridge, or other mechanism merely to repair a number. Reconcile these as a conjecture to derive, not as an already accepted correction: recover the original B geometry, test the comma through actual covariant/worldtube geometry, and compare independent systems.
- The Dec. 9 training baseline identifies the torus-winding construction as a specific exploratory steel-helix/finite-thickness winding problem, not a general SAT identity. It records the user's correction that the wire itself is helical, then that helix winds around a torus; rung spacing was specified as twice the wire diameter. Retain the actual construction and its dimensions as the source problem. Do not replace it with an arbitrary SO(4) angle-matching exercise.
- The later Bramwell continuity record says geometry should be recovered before terminology is corrected; equations, numerical calculations, and geometric renderings should share the same inputs; and the result should be inspected geometrically rather than inferred from code execution alone. It identifies higher homotopy and holonomy as candidate mathematics only where each can be tied to an explicit object, transport rule, invariant, and calculation.

- \`H(s)H Dev +/HsH ARCHITECT.txt\` is direct Nathan brainstorming and contains several controlling corrections: the Z3 fusion gate is retired unless it emerges naturally and inescapably; no lattice or Z3 gate is to be included unless geometry forces it; the braid-degree hierarchy must be kept distinct from the superhelical-order hierarchy; and speculative Kerr/ER-bridge identifications are explicitly not settled. Nathan also says the 0.5 value, \(270^\circ\) Dirac CP phase, and \(0^\circ/90^\circ\) endpoint values for \(\theta_4\) are conventions/placeholders (minimum/maximum), not already-derived constants.
- The same direct source says all rotating structures, at any scale, have helical worldtubes and should stir the medium into Kelvin vortices; the theory must explain scale differences through actual proportions (helix radius/pitch, tube thickness/diameter, bending resistance, dissipation, and nested internal/external structure), not by arbitrarily assigning the mechanism only to fundamental filaments. This supplies a cross-scale test for the reciprocal filament–timesheet interaction.
- Nathan's direct superhelical hierarchy proposal distinguishes braid degree from superhelical order. It suggests that helical planes may flip orientation between adjacent orders, approximately toward orthogonality, while large macroscopic ensembles need not preserve neat order-to-order alignment. This is a source conjecture to formalize geometrically, not an established theorem.
- The same source explicitly quarantines proposed correction mechanisms—including braid smoothing, collective attenuation, elastic modulus, and Holonomy Bridge—as possible properties but not permitted numerical repairs. Each must be sequestered until its derivation is forced by the best-supported core geometry, its dimensions and domain of applicability are specified, and it independently works across multiple problems and held-out systems. The source rejects catchphrase-based claims of success and asks for standard scientific terminology and step-by-step calculations rather than SAT relabeling of standard physics.

The migration must therefore keep source genre and speaker explicit: Nathan's direct statements and sketches; assistant-generated derivations; later worker summaries; and mathematical checks are different evidence classes. A later, cleaner formulation does not outrank an earlier direct construction merely by being more formal.

## 1B. Ground-up dimensionless rebuild and methodology consolidation

The parallel ground-up rebuild is now recorded in [SAT_DIMENSIONLESS_REBUILD_2026-12-11.md](SAT_DIMENSIONLESS_REBUILD_2026-12-11.md). It consolidates the Looping Protocol, Back Halls, Star-Shaped Derivation Map, Constant Torquing, and Unodrop/One Drop/Standalone procedures into one constraint-propagation and fault-injection method. It recovers the Fractalscope as the cross-scale coarse-graining/resolution map, begins dimensionlessly, uses \(R_\infty\) as a first candidate dimensional anchor, and keeps the two reciprocal action channels explicit.

The inverse-refractive-index source changes the treatment of \(B\): preserve \(B_0=3/(4\pi)\), bundle-dependent \(B_{\rm resp}(Q,\mathcal T,\rho)\), braid-history \(B(t)\), and the assistant-generated angular reading as distinct objects. The proton/electron mass inversion is a conditional calibration target, not a universal correction. The One Drop NotebookLM export also supplies a cautionary validator failure: autogenerated messages are mislabeled as user role, and a 25%-coverage validator reported PASS. These findings are incorporated as provenance and fail-rigid requirements, not as accepted physical laws.

## 2. Source register and custody

All original source files remain unchanged. The following are the first source set for migration.

| Source | Date / source status | Exact locator |
|---|---|---|
| SAT-O1 4D line action | Historical SAT-O form; archive candidate | `SATOBLOC/SAT O1 4D.txt`, archive blob `6ef1e5e9b7c1a9840e8b451ebc3cc7b17c125f4f` |
| Blockwave full action | 2025-10-19 assistant-generated action; not Nathan-authored master action | HsH conversation export `DEVELOPMENT_FULL_CONVOS/CONVO_HAUL_2NOV2026/Blockwave Lagrangian formula - assistant.md`, blob `82ff09f14367ffb872d22b7c3cc108e2473a92d0`; underlying raw conversation blob `7e5dc51d2ec7f93e2277a37b491707b7acb3df83` |
| Blockwave participant/type audit | 2026-11-11 additive source-fidelity finding | `WORKSPACES/COMMON/2026-11-11T1300Z_LANE00_BLOCKWAVE_THETA_PARTICIPANT_PAIR_AND_MODE_FIDELITY.md`, blob `70765d1f6febd1edb1ed714196374d04d307cad9` |
| 4DHH Lagrangian (nolat) | 2026-04-13 assistant-generated stabilization transcript; 21-page PDF extraction | Archive `_AUTO_EXTRACTED_TEXT/4DHH LAGRANGIAN (nolat).txt`, blob `24d202bdbc79f3c0d83cfd8a9db584479eed5444`; PDF SHA-256 `8443a85e8a4117422565745b848bd32764f0059e8fbedb9b73107b34e02a3923` |
| SAT.4DHH.UC | Mixed-origin compilation; opening contains an explicit LLM-drop marker | Archive `_AUTO_EXTRACTED_TEXT/SAT.4DHH.UC.txt`, blob `c3c63e983663a1648aa78ce9f591c28e7997f055`; PDF SHA-256 `9b28c5776516af59dd661485ac519983c9b77b56c435a4ec15436d24f8bf028f` |
| SAT_4DHH_UC | Four-page synthesized derivation outline, not a derivation | Archive `_AUTO_EXTRACTED_TEXT/SAT_4DHH_UC.txt`, blob `b989abdb1f278db771704e5609a3b64ed7360149`; PDF SHA-256 `b805d3f94b2d573a7bc7e52c0f0f7264aa88919b4522e4c1d3b92708e3e4be58` |
| Early-2026 unit-cell Lagrangians | 2026-02-28; explicitly tentative and records 4DHH as then-official while flagging a particles-only alternative | Archive `EARLY 2026/SAT EARLY 2026 — UNIT CELL LAGRANGIANS.txt`, blob `8adfdc9e5fcd8474c69f1dded679eda5d4434608` |
| Early-2026 BYO Lagrangian | UI generator with measure/action intentionally left to the modeler | Archive `EARLY 2026/SAT EARLY 2026 — BYO LAGRANGIAN.txt`, blob `47ee684888525d9d71a6dd701041685681f3dc49` |
| Direct H(s)H architecture brainstorming | Mixed conjecture/correction record; explicitly retires Z3 unless geometry forces it, separates braid degree from superhelical order, defines scale-general helical worldtube/Kelvin-vortex expectations, and quarantines numerical correction mechanisms | Archive `H(s)H Dev +/HsH ARCHITECT.txt`, root H(s)H folder |
| May-2026 refinement formalization | 6,301-line mixed dialogue/derivation transcript; contains direct force-taxonomy and scale-indexed TX instructions, plus a Cycle-10 audit rejecting an unsupported Z3 fusion-gate derivation | Archive `2026/SAT MAY 2026 REFINEMENT FORMALIZATION.txt`, blob `1daae93d15995c1b957e7c9abfb0558f0197ffeb` |
| SAT UNODROP | 2026-03-20 test-prompt plus mixed assistant evaluation; contains the historical SAT Monster Lagrangian and UI summary, not a clean source-authoritative derivation | Archive `SAT UNODROP.txt`, blob `53437e7d734b8e77894a7465a8cd37cc8ac8462a` |
| ONE FILE SAT 2 | 19-page PDF extraction; repeats SAT Monster Lagrangian/UI and later mixed explanatory content | Archive `_AUTO_EXTRACTED_TEXT/ONE FILE SAT 2.txt`, blob `a8767b229d757473e5cb3f8501d88742b14bfdad` |
| SAT 2026 Math Backbone | Composite backbone document with 24-cell primacy, recursive superhelix, UI, and SAT action sections; must be decomposed by source/version before promotion | Archive `2026/SAT MATH — BACKBONE.txt`, blob `1854995be3311f565739f2be64269cbb0385a82f` |
| Pythagorean comma / SO(4) closure gate | Meridian sandbox, exact arithmetic and conditional opposite-isoclinic phase doubling; explicitly not a derivation of B or physical holonomy | `WORKSPACES/MERIDIAN/SANDBOX_2026-10-21_PYTHAGOREAN_COMMA_SO4_CLOSURE_GATE.md`, blob `29f0eb30f484cb084228b86480d3a243faf22868` |
| 4D geometric comma / holonomy audit | Exact normal-bundle holonomy on a selected S3 curve; negative selection control and explicit distinction from the musical comma | `WORKSPACES/MERIDIAN/SANDBOX_2026-10-21_4D_GEOMETRIC_COMMA_ARCHIVE_READ_AND_HOLONOMY.md`, blob `6b274db2302252ece3ad68f44a69d2f31e8100bd` |
| Hagalaz metric-winding and return gate | Torus-geodesic unequal phase distribution, gauge-invariant winding rate, and distinct extrinsic normal-frame return | `WORKSPACES/MERIDIAN/SANDBOX/2026-10-22_HAGALAZ_QUARTERTURN_METRIC_RETURN_GATE.md`, blob `9a90a8c86818d621ea4cf0ab1478bf7da5b657a8` |
| December 9 direct correction / scaling instructions | User-provided proposed B-stabilization, Holonomy Bridge, alpha-asymptotic coupling, non-linear local/global scaling and CODATA mapping; proposals to audit, not verified equations | `..BRAMWELL_WORKPLACE/SOURCE_CONVERSATIONS/REBOOT_CONVO_9DEC26_FOCUSED.txt`, blob `82bc3157872d4d6a65eb4bb3239cd32abd293c6c` |
| Comma/closure continuity | User's zero-adjustable-constants constraint and required tests for deriving 3:2, 2:1, 12 and 7 from native geometry | `WORKSPACES/MERIDIAN/CONTINUITY_2026-10-21_COMMA_AND_CHAT_BOUNDARY.md`, blob `a443472538b25a3398e84965873c247adb71378f` |
| Later H(s)H mathematical kernel | 2026-10-01 sandbox kernel; not theory authority | `WORKSPACES/COMMON/SOL_PLAYGROUND/CURRENT_MATHEMATICAL_KERNEL_2026-10-01.md`, blob `f1e09f60f5b0b7689c9be66443cd6fecbc128659` |
| Finite-core trial action | 2026-10-01 sandbox derivation | `WORKSPACES/COMMON/SOL_PLAYGROUND/EXP002_TRIAL_HSH_ACTION.md`, blob `6737732c34c1b18f5c0a475e489e3d77e72bdca3` |
| Refined frame kernel | 2026-10-01 sandbox synthesis | `WORKSPACES/COMMON/SOL_PLAYGROUND/EXP003_KERNEL_DELTA_AND_NEXT_TESTS.md`, blob `81405f33a6be327a829716fa05cb316070acfa5e` |

The source survey describes the 4DHH (nolat) transcript as naming six sectors without supplying explicit hyperhelical kinematics, nested-helix dynamics, curvature/torsion density, or Euler–Lagrange equations. It also records unresolved and quarantined claims in the larger 4DHH/UC compilation. Those claims are not imported merely because they occur in a unified-action document.

## 3. What each formalism contributes

### 3.1 SAT-O: retain the backbone, replace the status

The historical line-action form is

\[
S[\gamma]=\int d\lambda\,L(\gamma^\mu,v^\mu),\qquad
L=\frac12 m v^\mu v_\mu-V_{\rm tension}(\gamma).
\]

It retains the important carrier-history structure. It does not by itself specify a finite core, a resolving-surface action, reciprocal interaction, or a complete sector decomposition.

### 3.2 4DHH: explicit 4D curve and frame kinematics

The early-2026 UI generator is

\[
X(\lambda)=r(\lambda)R(\lambda)n_0,\qquad
R(\lambda)\in SO(4),\quad |n_0|=1.
\]

With \(n=Rn_0\) and \(\Omega=R'R^{-1}\in\mathfrak{so}(4)\),

\[
X'=r'n+r\Omega n,
\qquad
\boxed{|X'|^2=(r')^2+r^2|\Omega n|^2}.
\]

The two terms are orthogonal because \(\Omega\) is skew-symmetric. This is a genuine kinematic identity. It is more precise than replacing the angular contribution by the full Frobenius norm \(\Omega:\Omega\), which counts frame rotations that may leave the selected vector \(n\) unchanged.

The early-2026 BYO document is important because it explicitly treats UI as a trajectory generator and leaves the measure/action open. That is the correct separation: a kinematic generator does not uniquely determine its Lagrangian.

### 3.3 May-2026 core equation pack: the strongest direct migration input

The archive's `2026 MATH REVAMP TAKE 1.txt` contains a Nathan-labelled core equation pack. Its source message is more important for migration than the later assistant-generated “strict 4DHH Lagrangian” transcript. Preserve its expressions as a distinct source layer:

**Recursive filament generator**

\[
X(s)=\sum_{k=1}^{N}R_k\mathcal H_*(k,s),\qquad
\mathcal H_*(k,s)=
\begin{cases}
f_1^*(s),&k=1,\\
f_k^*(s)\displaystyle\prod_{j=1}^{k-1}\mathcal H_*(j,s),&k>1,
\end{cases}
\quad f_k^*\in\{\sin,\cos\}.
\]

**Particle assembly / shifted rotated copies**

\[
X_{particles}=\mathcal F[X_0,\mathcal R,\{\delta_i\}]
=\bigoplus_i\mathcal R_i(X_0(\lambda+\delta_i)).
\]

**UI frame and connection**

\[
y=rRx_0,\qquad
u=\dot r Rx_0+r\Omega Rx_0,\qquad
e=rR,\qquad
g=e^T\eta e,\qquad
D=\partial+\Omega.
\]

The same pack includes a spin-section notation \(\psi_{spin}=\operatorname{Sec}(S^3\to S^2)\) and phase winding \(\oint d\theta=2\pi n\).

**Candidate action/functionals**

\[
L_{UI}=\frac12(\partial_\lambda r)^2+
\frac12r^2\Omega_{\mu\nu}\Omega^{\mu\nu}=0.5,
\]

\[
L_{SAT}=\sum_{i,o}\left[
\frac12\mu_i\left|\frac{d\lambda}{dH}\right|^2
+\sum_j\kappa F_{braid}
+\alpha\left(\frac{d\lambda}{dH}\cdot T\right)^2
+V_{geom}(\lambda)
\right],
\]

\[
L_u=\int\left[\frac12(\partial u)^2+U(u)\right]d^4x.
\]

**Connection and curvature**

\[
\Omega^\mu{}_{\nu}
=(\partial_\lambda R^\mu{}_{\alpha})R^\alpha{}_{\nu},
\qquad
\Omega_\mu=A_\mu^aT^a+B_\mu^i\tau^i+C_\mu Y,
\]

\[
F_{\mu\nu}=\partial_\mu\Omega_\nu-
\partial_\nu\Omega_\mu+[\Omega_\mu,\Omega_\nu],
\qquad
J_\mu=*J_{\mu\nu\rho}.
\]

This is a heterogeneous core pack, not yet one dimensionally closed action. The migration work must preserve the distinct roles:

- The recursive \(\mathcal H_*\) is a filament-trajectory generator; it is not automatically a Lagrangian.
- \(\mathcal F\) is an assembly/readout operation over shifted, rotated copies; the direct-sum symbol and its codomain need an explicit definition.
- \(L_{UI}\) is currently a positive geometric cost candidate. Its measure, variational variables, and whether it is an energy, action density, or normalized diagnostic must be specified before calling it the physical action.
- \(L_{SAT}\) is the strongest direct action candidate in this pack, but \(d\lambda/dH\), the indices \((i,o,j)\), \(F_{braid}\), \(T\), and \(V_{geom}\) still need typed definitions, units, and a declared integration measure.
- \(L_u\) has a sign/convention and field-domain gate. The notation currently calls an integral a Lagrangian; distinguish \(S_u\) from \(\mathcal L_u\).
- The non-Abelian \(F_{\mu\nu}\) is the curvature of the matrix/gauge connection \(\Omega_\mu\). It is not Blockwave's \(F=d(\alpha_*d\theta)\); the two objects must never be conflated.

The May-2026 UI kinematics also gives a direct test of the proposed \(L_{UI}\). With \(n=Rx_0\), \(\Omega=R'R^{-1}\), and \(R\in SO(4)\),

\[
y=rn,\qquad y'=r'n+r\Omega n,
\qquad |y'|^2=(r')^2+r^2|\Omega n|^2.
\]

Therefore \(\Omega_{\mu\nu}\Omega^{\mu\nu}\) is not automatically the angular contribution to the trajectory speed: it is the full frame-generator norm, whereas \(|\Omega n|^2\) is the motion of the selected direction. The full norm may still be appropriate as a frame-rotation cost, but it is a different functional and counts rotations that leave \(n\) fixed. The action must state which quantity it intends to measure.

The spin notation \(\operatorname{Sec}(S^3\to S^2)\) also needs a local/global qualification. The Hopf fibration \(S^1\to S^3\to S^2\) has no global continuous section; use local sections with transition functions, or formulate the spinor as a section of the associated bundle.
- \(J_\mu=*J_{\mu\nu\rho}\) is a one-form dual to a 3-form in four dimensions. It is not the Blockwave rank-2 worldsheet current \(J^{\mu\nu}\).
- \(g=e^T\eta e\) requires an explicit coframe and connection convention. If \(R\in SO(4)\) and \(\eta=I\), then \(g=r^2I\), so the rotation drops out of the metric. If \(\eta\) is Lorentzian, \(g=r^2R^T\eta R\) remains Lorentzian for \(r\ne0\) by Sylvester's law of inertia, but an arbitrary \(SO(4)\) rotation does not leave \(\eta\) invariant. The induced metric and the connection/metric-compatibility condition must therefore be stated; do not silently call the SO(4) generator a Lorentz spin connection.

The later assistant synthesis in the same archive file proposes a different, potentially useful ordering: empirical Minkowski element-set → radialized Minkowski/UI extension → filament material plus finite resolving sheet \(F+\Sigma_t^{(h)}\) → effective action if needed. Treat that as a candidate architecture, not as a direct Nathan equation or established canonical rewrite. Its useful warning is that the older 24-cell/UC root should not be assumed to be the primitive layer.

### 3.4 Unit-cell mechanics: discrete model, not yet a continuum field theory

The February 28, 2026 source proposes the schematic 4D unit-cell structure

\[
L_{UC}=T-V+R+\Omega,
\]

with center motion, overlap interactions, resistance, and relative rotation. Its expanded version proposes sums over 24 hyperspheres and pairwise overlap functions.

This is a useful discrete mechanical model candidate. Before it can be inserted into a continuum action, it needs:
- explicit configuration variables and constraints for the 24 objects;
- a defined overlap measure in four spatial dimensions;
- a conservative potential or a nonconservative/dissipative law for the term called resistance;
- a precise rotational configuration space and inertia operator;
- a continuum/coarse-graining map with its measure and limiting assumptions.

The sign of the resistance contribution is not fixed by the label “resistance”: if it is a conservative potential energy, it enters a conventional Lagrangian as minus that energy. If it is dissipative, it does not enter as an ordinary potential term.

### 3.4 Blockwave: useful field vocabulary, but repair required

The October 2025 assistant-generated action introduces

\[
(g_{\mu\nu},u^\mu,\theta,J^{\mu\nu}),
\qquad
u^\mu u_\mu=-1,
\qquad
P^\mu{}_\nu=\delta^\mu{}_\nu+u^\mu u_\nu,
\]

and an optional medium kernel \(\mathcal M^{\mu\nu}{}_{\rho\sigma}(\theta,u)\).

This vocabulary may be useful for an effective bulk representation, but it is not a direct restatement of the primitive SAT objects:
- \(\theta_4\) is an incidence diagnostic at a filament/timesheet intersection;
- Blockwave \(\theta\) is a compact phase field;
- the assistant's later \(\theta_{geo}\) is a normal/advance misalignment;
- \(J^{\mu\nu}\) is a rank-2 worldsheet current, not automatically a 1D filament or a 4D worldtube current.

The required maps between these objects have not been supplied. Keep the variables distinct until those maps are constructed.

### 3.5 May-2026 two-action clarification and the Z3 derivation stop

The May-2026 refinement transcript contains a direct user correction that should govern the force taxonomy:

- **Two elementary structures:** filament and time wave.
- **Two fundamental actions:** filament–time-wave energy transfer, and filament–filament mechanical interaction.
- **Electrogravity:** the vortex/medium-response manifestation of filament–time-wave coupling, combining the electromagnetic and gravitational regimes.
- **Interbraid:** direct filament–filament braiding, the strong-force analogue at any scale.
- **Intermeshing:** the “Velcro”/coil-intermeshing mechanism associated with the weak interaction; explicitly the most tentative mechanism identification, and not to be promoted as a third fundamental action without a derivation.

This suggests the more fundamental split

\[
S_{fund}=S_{F\leftrightarrow\Sigma}+S_{F\leftrightarrow F},
\]

with Electrogravity and Interbraid as the two primary force families, while weak/intermeshing behavior is a candidate structural effect within filament geometry. The split is not yet a closed action: both terms still need constitutive definitions, measures, and derived equations.

The same May-2026 transcript contains a useful hard stop. Its Cycle-10 audit accepts that

\[
V_{int}=kR^2\sum_{i<j}\left(1-\cos(\delta_i-\delta_j)\right)
\]

is invariant under permutations of three filament labels (an \(S_3\) symmetry containing \(Z_3\)), but explicitly rejects the inference that this symmetry enforces

\[
\sum_i\tau_i\equiv0\pmod3.
\]

The audit records that the \(\tau_i\) variables and torsion functional were not defined in the then-current formal system, the proposed quarter-turn holonomy path/manifold was unspecified, and the 120-degree configuration was a maximum of the displayed interaction potential rather than an established stable minimum. This is a source-local derivation stop, not a rejection of the whole SAT backbone. Any later derivation of a Z3 gate must define a configuration-space invariant and prove its invariance/restriction; group symmetry alone is insufficient.

For \(kR^2>0\), the potential can be rewritten for three phases as

\[
V_{int}=\frac{kR^2}{2}\left(9-
\left|e^{i\delta_1}+e^{i\delta_2}+e^{i\delta_3}\right|^2\right).
\]

Thus the equal-phase configuration has \(V_{int}=0\), while the 120-degree arrangement has the phasor sum zero and \(V_{int}=\frac92kR^2\). The latter is a maximum of this potential, not a minimum. A separate kinetic/constraint structure could alter dynamical stability, but it is not present in this potential-only argument.

### 3.6 TX as the scale-dependent action governor

The same May-2026 transcript contains a further direct user instruction: the Topological Indicatrix (TX) should govern the representation; it must include a timesheet function; the expandable/rotatable hypersphere scale should drive the Lagrangian scaling; and the filament–timesheet interaction must be reciprocal. The user specifically calls for balancing time pressure against \(\theta_4\)-dependent filament resistance, with both the filament and timesheet distorted by their mutual interaction. The filament–filament interaction must be modeled at the same level of completeness.

The direct source also distinguishes fundamental braids from planetary-scale worldtube braids. A planetary worldtube is a scale-dependent ensemble approximation, with effective diameter, spacing, tension, flexibility, and internal superhelical structure that need not equal the invariant properties of a fundamental filament. Future gravitational entanglement/forward pull is proposed as a possible macroscopic analogue of braid interaction, but its boundary condition and dynamics remain to be derived.

A type-safe action architecture matching those instructions is

\[
S_{TX}^{(\rho)}[\Gamma,\Sigma]
=
S_{F\Sigma}^{(\rho)}[\Gamma,\Sigma]
+
S_{FF}^{(\rho)}[\Gamma],
\]

where \(\rho\) is the TX-controlled scale parameter, \(\Gamma\) is the filament family, and \(\Sigma\) is the resolving timesheet. The reciprocal filament–timesheet term must produce nontrivial variations with respect to both arguments in interacting configurations:

\[
\delta_\Gamma S_{F\Sigma}^{(\rho)}\ne0,
\qquad
\delta_\Sigma S_{F\Sigma}^{(\rho)}\ne0.
\]

The two fundamental actions then map to the two primary force families:

\[
S_{F\Sigma}^{(\rho)}
\longrightarrow \text{projective resistance / Electrogravity},
\qquad
S_{FF}^{(\rho)}
\longrightarrow \text{Interbraid}.
\]

Weak/intermeshing behavior remains a tentative derived effect of coil geometry, not a third fundamental action. The Electrogravity vortex/medium response belongs on the filament–timesheet side; direct braid rigidity belongs on the filament–filament side.

Scale dependence should be represented as an explicit operator/map, not as an untracked change of constants:

\[
\mathscr S_\rho:
(\text{filament tension, stiffness, core size, spacing, winding, ensemble data})
\mapsto
(\text{effective worldtube tension, stiffness, diameter, spacing, winding, response}).
\]

The precise map \(\mathscr S_\rho\) is not yet specified. It must be derived from the TX geometry and ensemble/coarse-graining rules. It must not simply assign planetary effective properties by analogy. In particular, the forward-pull hypothesis must be distinguished from ordinary instantaneous interbraid contact and from Electrogravity's nonlocal medium response.

This is the current migration target: the scale-indexed reciprocal TX action, with separate \(F\!\leftrightarrow\!\Sigma\) and \(F\!\leftrightarrow\!F\) operators. It is a structural architecture derived from the user's direct instructions; the constitutive functionals are still open.

### 3.7 Fourth-order shape/transform action from the 2026 backbone composite

The 2026 backbone composite also carries an operationalized fourth-order shape functional:

\[
\mathcal L_{shape}
=\frac{\kappa}{2}|H''(\lambda)|^2
+\frac{\lambda_s}{2}\bigl(|H(\lambda)|^2-R(\lambda)^2\bigr)^2
+\frac{k}{2}|H(\lambda)-G(\lambda)|^2.
\]

Treat this as a **candidate transform/shape submodel**, not automatically the ontological master action. It is useful because it gives a concrete higher-order curve functional and a target-curve coupling.

Assume \(H,G:\mathbb R\to\mathbb R^4\), \(R(\lambda)\) prescribed, and constant coefficients. Direct higher-derivative Euler–Lagrange variation gives

\[
\boxed{
\kappa H^{(4)}
+2\lambda_s\bigl(|H|^2-R^2\bigr)H
+k(H-G)=0.
}
\]

This matches the composite's displayed equation only after identifying its \(X\) with \(H\) and its \(r^2\) with \(|H|^2\). Those identifications must be explicit; the source switches notation between the action and its equation.

The same composite states

\[
\omega^4=-\frac{2\lambda_s r_h^2}{\kappa}
\]

as a stability/oscillation condition. For \(\kappa>0\), \(\lambda_s>0\), and \(r_h\ne0\), the right side is negative, so there is no real \(\omega\) satisfying this as a real-frequency equation. The background about which the action is linearized, the sign conventions, and the intended meaning of \(\omega\) must be specified before this can be called a stability result. The fourth-order Euler–Lagrange equation is derivable; the quoted stability condition is not yet established.

### 3.8 Pythagorean comma, 4D return maps, B, and nonuniform scale closure

This section incorporates Nathan's October 21–22 comma/holonomy work and the December 9 direct correction. It is a required strand of the formalism migration, not an optional musical analogy.

**Nathan's actual geometric construction (October 22, 2026).** The source conversation \`..BRAMWELL_WORKSPACE/BRAM_CONVOS/FAILURE_RIGIDITY.txt\` contains the user's construction, which must be treated as the geometric target rather than replaced by a generic phase-matching analogy:

1. The circle of fifths is to be represented as a helix. Its pitch rises just enough that the projected/footprint positions of the notes align; viewed from the side, the residual displacement is vertical. Nathan identifies the comma with that rung separation.
2. The comma is then treated as a solid bar joining two offset points. Twisting the bar into the vertical aligns the two projected points while separating them vertically; Nathan specifies the vertical separation as half the bar's length.
3. The closed ring is not an ideal unstrained circle: it is a steel ring with overlapping ends joined by that bar. Rotating the bar is an operation that both separates the ends vertically and tensions the ring, slightly uncoiling it.
4. The next construction is explicitly one helical order higher: a **finite-thickness wire that is already a helix**, with that helix wrapped around a torus along a geodesic that wraps both torus circumferences at least once. The number of additional interscrewed coils depends on wire thickness, total wraps, and torus dimensions. Nathan corrected an earlier visualization because it showed only a wire wrapped around a torus, not a helix wrapped around a torus.
5. The specified initial control is wire thickness \(d\) and helix-rung spacing \(2d\). The user also distinguished a flavorless ring from a shelf-cocked/flavored configuration, asking whether the skew redistributes inner- and outer-rung lengths. The later clarification says the rungs need not themselves be pieces of matter.
6. Nathan's associated interpretation: the persistent coil and reactive-medium soliton are the two basic structures, each occurring at different sizes. The vacuum has pitch too, with pitch tied to spatial curvature; the proposed true-vacuum condition is worldtube = metric = vacuum. The local \(\theta_4\) interpretation in that conversation was \(0^\circ\) for vacuum, near-zero for vacuum energy, and approximately \(90^\circ\) for matter. These are the user's model conjectures and need an explicit variable map into the current H(s)H geometry.

The same source records the interpretive bridge: Nathan identified the relevant transport as **teleparallel transport** and suggested that apparent force may emerge without a force primitive, from determinism plus a slightly off angle; he used Spirograph curves as an analogy for related, quantized-looking trajectories whose relation is not recoverable from the finished curves alone. He described this as a pre-SAT/pre-Minkowski “scrollwork” intuition, with fractal structure and superdeterminism as related conjectures. Do not erase this conceptual layer when translating the geometry into a modern action; keep it explicitly tagged as conjecture/interpretation.

**Geometric reconstruction required before a physical comma claim.** The source construction calls for at least three nested levels: (i) the 12-fifths/7-octaves phase/footprint path; (ii) the bar-twist/ring-tension operation that converts closure mismatch into vertical separation; and (iii) the finite-core helix wound around a toroidal geodesic. A minimal torus surface model is

\[
X(u,v)=((R+r\cos v)\cos u,\;(R+r\cos v)\sin u,\;r\sin v),
\qquad
ds^2=(R+r\cos v)^2du^2+r^2dv^2.
\]

A geodesic is not generally a straight line in \((u,v)\). For unit-speed geodesic parameter \(s\), the conserved Clairaut quantity \(C=(R+r\cos v)^2\,du/ds\) gives

\[
\left(\frac{dv}{ds}\right)^2
=\frac{1}{r^2}\left(1-\frac{C^2}{(R+r\cos v)^2}\right).
\]

The longitudinal and meridional return increments must be integrated from this metric; closure requires their winding ratio to be rational. Only after this base geodesic is fixed should the finite-core secondary helix be constructed using a transported normal frame. Its local phase rate must be frame-covariant, and the core non-overlap condition must use the actual tube radius and curvature. The user's rung-spacing condition \(2d\) is a geometric constraint, not a freely adjustable fit parameter. The bar operation, frame transport, ring tension, and resulting vertical return defect must be computed from one shared embedding.

**Local helix kinematics and the vacuum/matter angle.** For a local circular-helix chart around a carrier direction,

\[
h(t)=(a\cos t,\;a\sin t,\;bt),\qquad P=2\pi b,
\]

where \(a\) is the helix radius and \(P\) is axial advance per turn. Its speed, curvature, torsion, and tangent angle \(\theta\) relative to the carrier axis are

\[
|h'(t)|=\sqrt{a^2+b^2},\qquad
\kappa_h=\frac{a}{a^2+b^2},\qquad
\tau_h=\frac{b}{a^2+b^2},\qquad
\tan\theta=\frac{a}{b}=\frac{2\pi a}{P}.
\]

This gives a precise candidate reading of Nathan's \(\theta_4\) interpretation: \(P/a\to\infty\) gives \(\theta\to0\) (straight/axis-aligned vacuum limit); \(P/a\to0\) gives \(\theta\to\pi/2\) (maximally transverse/coiled limit). This is only a local chart. The physical \(a,b\), the relevant axis, and the map from this \(\theta\) to the H(s)H incidence angle must come from the full worldtube/timesheet geometry. Do not equate wire radius, coil radius, worldtube core radius, and torus minor radius.

The ratio mismatch gives a dimensionless octave residual

\[
\epsilon_P=12\log_2(3/2)-7.
\]

If a helix's vertical coordinate is normalized in octaves, its return displacement is \(\Delta z=\epsilon_P\) octave units; in a physical embedding with octave height \(H\), it is \(\Delta Z=H\epsilon_P\). The angle convention \(\phi_P=2\pi\epsilon_P\) is the corresponding phase readout. A physical rung separation therefore requires a geometrically derived \(H\); the dimensionless comma alone does not supply a length. The user's stated \(2d\) rung spacing is a separate finite-core constraint and must be shown to coincide with \(H\epsilon_P\) (or with a derived operation on it), not simply declared equal.

**Factor-of-two issue in the steel-bar operation.** The source says both that twisting the bar separates the points vertically by “half its length” and that the ring ends are joined by the bar. The reconstruction must distinguish (a) each endpoint's displacement from the bar midpoint, \(L/2\), from (b) the pairwise vertical separation, which is \(L\) for a rigid bar aligned vertically. If the intended pairwise separation is instead \(L/2\), the bar's pivot/attachment geometry must be specified. Keep both readings until the drawing or original coordinate construction resolves them.

This torus model is a reconstruction of the user's stated geometry, not yet a claim that the physical universe is a standard embedded torus. The torus radii \(R,r\), the base geodesic's winding pair, the core diameter \(d\), and the transported-frame convention must be derived or fixed by source data before any numeric comma prediction can be claimed.

**Teleparallel transport: the user's explicit identification changes the primary geometric test.** In the October 22 source conversation, Nathan's direct correction was: “It's teleparallel transport.” The comma problem should therefore not be approached only as an \(SO(4)\) rotational-holonomy search. The steel-bar operation and vertical rung separation point at a possible **translational closure defect** carried by torsion.

In a teleparallel coframe description, let \(e^a=e^a{}_\mu dx^\mu\) and let \(\omega^a{}_b\) be a flat inertial spin connection. The torsion two-form is

\[
T^a=de^a+\omega^a{}_b\wedge e^b,
\qquad
R^a{}_b(\omega)=d\omega^a{}_b+\omega^a{}_c\wedge\omega^c{}_b=0.
\]

In the Weitzenböck gauge \(\omega^a{}_b=0\), a loop \(C=\partial S\) has the translational closure/Burgers vector

\[
b^a(C)=\oint_C e^a
=\int_S de^a
=\int_S T^a
=\frac12\int_S T^a{}_{\mu\nu}\,dS^{\mu\nu}.
\]

This is a candidate mathematical realization of the user's vertical rung separation: rotational curvature can vanish while torsion produces a nonzero translational closure defect. The relevant readout is the component \(b_\perp\) along the material vertical/rung direction. A comma correspondence would require deriving, not imposing,

\[
\frac{b_\perp}{H}=\epsilon_P
\quad\text{or the source-defined bar/rung operation that maps this defect to }2d,
\]

where \(H\) is a geometrically derived octave/return scale. This would make the comma a dimensionless normalized translational defect, not simply an \(SO(4)\) angle.

The distinction is essential:
- **Curvature holonomy:** rotational return of a frame, represented by a path-ordered \(SO(4)\) transport operator.
- **Teleparallel torsion defect:** translational failure of a developed loop to close, represented by \(b^a(C)\).
- **Musical comma:** multiplicative frequency mismatch, converted to an additive octave defect by \(\epsilon_P=\log_2 C_P\).

They may be related by a common worldtube/timesheet connection, but they are not interchangeable. Compute both the rotational return operator and the translational defect from the same coframe/connection; compare them rather than identifying them by numerical proximity. The user's nonuniform-discrepancy preference is naturally expressible as a nonuniform torsion-flux distribution over the path/surface whose total is fixed by closure, without assuming equal local shares.

**Exact arithmetic.** The musical Pythagorean comma is

\[
C_P=\frac{(3/2)^{12}}{2^7}
=\frac{3^{12}}{2^{19}}
=\frac{531441}{524288}
\approx1.0136432647705078.
\]

Its base-2 logarithmic defect and associated angular conventions are

\[
\epsilon_P=\log_2 C_P
=12\log_2(3/2)-7
\approx0.01955000865387418,
\]

\[
\phi_P=2\pi\epsilon_P\approx0.122836327129256\;\mathrm{rad},
\qquad
\Phi_P=2\phi_P=4\pi\epsilon_P
\approx0.245672654258512\;\mathrm{rad}.
\]

The full comma is approximately 23.4600104 cents. These are exact consequences of the imported musical generators 3:2 and 2:1 and the winding counts 12 and 7. They are not yet consequences of the SAT worldtube geometry. The factor-of-two angular result is also conditional: for opposite equal-magnitude isoclinic rotations
\[
R_-=\operatorname{diag}(R_2(\phi_P),R_2(-\phi_P)),
\]
the cross-plane bilinear \(Q=z_1\overline{z_2}\) transforms by \(Q\mapsto e^{2i\phi_P}Q\). In the same-sign/co-rotating case the relative phase is zero. The choice of physically meaningful planes and the reason they must counter-rotate equally are still to be derived.

**Recover B from its original geometric referent before using the volume shorthand.** The Dec. 9 Bramwell training baseline says to recover the original B calculation and identify its physical referent: Nathan expects a geometric relationship involving the per-dimension contribution of the angle between the tangent to a hypersphere at its tesseract-kissing point, together with related angles in the same approximate \(0.24\) range. That is the source-level geometry to reconstruct. The later shorthand that calls \(3/(4\pi)\) the ratio of the unit 3-ball volume to the \(S^2\) area is arithmetically incorrect as stated:

\[
\operatorname{Vol}(B^3_1)=\frac{4\pi}{3},\qquad
\operatorname{Area}(S^2_1)=4\pi,\qquad
\frac{\operatorname{Vol}(B^3_1)}{\operatorname{Area}(S^2_1)}=\frac13,
\qquad
\frac{1}{\operatorname{Vol}(B^3_1)}=\frac{3}{4\pi}.
\]

Thus \(3/(4\pi)\) is the reciprocal unit-ball volume, not that volume-to-area ratio. This does not disprove that the same number arises from the hypersphere/tesseract tangency geometry; it means that the claimed derivation must be recovered from the actual construction, with its dimensions and normalization, rather than relying on the incorrect ratio description.

**Do not collapse three quantities into one.** Keep separate:
- \(B_0=3/(4\pi)\approx0.238732414637843\), the geometric baseline;
- \(B_{stable}\) / other proposed stabilized values, which need a derivation from the dynamics and cannot be defined by CODATA fitting;
- \(\Phi_P\), a candidate relative phase from a conditional SO(4) representation.

The 2026-10-21 sandbox explicitly finds \(\Phi_P-B_0\approx0.00694024\) rad and \(\Phi_P-0.24177\approx0.00390265\) rad. Numerical proximity is not identity: B is used as a bending-response/projection quantity, whereas \(\Phi_P\) is an angle. A separate native 4D helix torsion-deficit negative control at \(v=B_0\) gives approximately 0.17174212 rad, not \(\Phi_P\). A different 4D S3 normal-bundle fixture gives a selected-curve holonomy residual about 2.22043761 rad; its value varies with the selected geometry and is not the musical comma. A separate constrained torus/Hagalaz computation gives extrinsic normal-frame return \(\Omega\approx0.2737972612\) rad. These are distinct transport constructions and must remain separate until a common physical return map identifies their variables and readout.

**December 9 user correction: B and scaling.** Nathan's direct input says the Pythagorean comma may be the correction to B, or part of it, and relates that possibility to \(\alpha\) as an asymptotic function. Scaling is not a simple linear curve: it depends on local and global geometry and proportionality across scales. The controlling instruction is to map CODATA and covariant equations into the 4D geometry, treating that mapped structure as the object of study; Kelvin vortices were named as primary force-transmission factors in the interactive medium. The later TX architecture must incorporate these as source-level constraints/conjectures, not discard them or silently promote them to established laws.

The archive's December 9 proposed scale-aware action and bridge formulas contain contradictory arithmetic and unsupported inserted quantities. Direct arithmetic audit:
\[
\frac{3}{2B_0^5}=1934.3466495\ldots,
\qquad
\frac{3}{2(0.24177)^5}=1815.8468066\ldots.
\]
Thus the December 9 text's stated 1944.158 and 1825.04 values are incorrect. The target CODATA proton/electron mass ratio would imply \(B\approx0.2412328757\) **if** the uncorrected fifth-power formula were assumed; this is an inverse fit, not a derivation and not permission to define B that way. The quoted \(\Delta_{bridge}\), \(\mathcal K\), and \(\alpha^{(o)}\) expressions are not accepted as a correction until each factor is dimensionally typed, independently derived, and tested on held-out quantities. The user's recent “comma is the correction” instruction should be pursued through the actual return-map/holonomy derivation, not by multiplying a fitted B by a convenient comma factor.

**Nonuniform closure is mandatory to test.** The November 2026 research handoff records Nathan's explicit preference for Bach/well-tempered, nonuniform discrepancy distribution over imposing equal temperament. For a cycle of local phase increments, preserve the total defect but do not require equal local shares:
\[
\sum_{i=1}^{12}c_i=\log_2 C_P,
\qquad c_i\text{ need not be equal}.
\]
The continuous geometric analogue is
\[
\int_0^L q(s)\,ds+\Omega=2\pi N,
\]
where \(q(s)\) is local winding rate and \(\Omega\) is the relevant frame holonomy. The gauge-invariant rate from the Hagalaz/Mercer review is
\[
D_s\phi=\phi'(s)+A(s),
\]
so coordinate phase rate alone is not the physical winding when the transverse frame itself rotates. The torus metric example with \(R/r=3\) produced a length-stationary, exactly closing unequal winding, with a 5.7931% length reduction relative to the imposed uniform comparator. It is a mathematical control surface, not a physical SAT carrier. Its lesson is to derive local phase distribution from the metric and constraints, not import a musical temperament or force uniform sharing.

**External mathematical context reviewed.** Baez's 2026 *Mathematics of Tuning Systems* explains the comma as nonclosure of the 12-fifths/7-octaves cycle and treats alternative temperaments as different ways of allocating the discrepancy. Hansen's August 2026 *Comma pumps, impossible musical figures, and holonomy* models chord progressions as a graph with multiplicative edge gains; loop products define holonomy and distinguish cycles with zero from nonzero accumulated defect. This suggests a useful abstract tool for SAT: define the admissible sequence/crossing graph, assign each transition its typed transport/gain map, and compute loop products. It does **not** imply that SAT's physical connection is the musical tuning connection, nor that the comma value is universal in SAT. Nyhoff, Aarskog and Holm's geometric construction supplies an independent geometric account of the musical scales and the exact ratio. Sources: Baez (2026), https://math.ucr.edu/home/baez/tuning_book/index.html; Hansen (2026-08-05), https://jakobhansen.org/2026/08/05/comma-pumps/; Nyhoff et al. (2023/2024), https://doi.org/10.1007/s00283-022-10260-4.

**Required migration tasks.**
1. Add the comma as an explicit candidate closure/holonomy invariant in the TX action and return-map design; do not leave it in a side note.
2. Derive the physical section-crossing sequence and its transport/gain maps from the filament–timesheet geometry. Compute loop products, SO(4) principal angles, and the material-frame readout.
3. Derive whether the geometry selects the prime generators 2 and 3, the 12/7 winding relation, and opposite equal-magnitude plane rotations. Keep same-sign and independently wound planes as null controls.
4. Derive \(B\) and \(\alpha\) from the same scale-aware action/geometry, with \(\alpha\)'s proposed asymptotic behavior stated and tested. Separate local scale, global scale, and coarse-graining; do not assume a linear scaling law.
5. Compare comma-induced correction against the native geometric return maps and held-out CODATA observables without fitting the same data used to construct the correction.
6. Keep all zero-adjustable-constants requirements: no chosen pitch, amplitude ratio, velocity, stiffness, projection factor, or frequency ratio may be smuggled in as a “geometric” constant.

## 4. Exact mathematical gates found in the Blockwave action

### Gate B1 — the advertised local field strength vanishes

The recovered Blockwave definition is

\[
A=\alpha_*d\theta,\qquad F=dA.
\]

For constant \(\alpha_*\), smooth \(\theta\), and a torsion-free connection,

\[
\boxed{F=\alpha_*d^2\theta=0.}
\]

Therefore the local coupling \(\tfrac{g_h}{2}F_{\mu\nu}J^{\mu\nu}\) vanishes on every smooth patch. A circle-valued phase can still have nonzero global periods/winding on a non-simply-connected domain, but that is flat-connection holonomy; it is not nonzero local curvature. A nonzero local field strength requires a separately defined connection, defect/patch data, or another derived structure. This is an exact identity, not a numerical approximation.

### Gate B2 — the proposed metric covariance does not yield Lorentzian signature as written

The 4DHH/UC compilation proposes a metric from an ensemble second moment. For real vectors and nonnegative weights,

\[
C^{\mu\nu}=\sum_i w_i v_i^\mu v_i^\nu,\qquad w_i\geq0,
\]

obeys

\[
z_\mu C^{\mu\nu}z_\nu
=\sum_i w_i(z_\mu v_i^\mu)^2\geq0.
\]

Thus \(C\) is positive semidefinite; if invertible, its inverse is positive definite. It cannot by itself be a Lorentzian metric. A Lorentzian signature requires additional structure: for example, a derived signed/indefinite bilinear form, a separately defined time direction and signature map, or another explicit construction. Simply calling the inverse “Lorentzian” does not supply that construction.

There is also an index-type issue in the source notation: the inverse of \(\langle v_\mu v_\nu\rangle\) has upper indices. Define either a contravariant second moment and invert it to obtain \(g_{\mu\nu}\), or a covariant second moment and invert it to obtain \(g^{\mu\nu}\). The signature obstruction remains either way for a positive measure.

### Gate B3 — the Blockwave action's scalar kinetic sign needs a declared convention

With metric signature \((-+++ )\), the conventional positive-energy scalar term is

\[
\mathcal L_\theta=-\frac{f_\theta}{2}g^{\mu\nu}\partial_\mu\theta\partial_\nu\theta-V(\theta)
\]

for \(f_\theta>0\). The recovered assistant action writes the opposite sign while also using \(u^2=-1\) and \(\sqrt{-g}\). Unless its metric/action sign conventions differ and are stated consistently, that is a ghost-sign problem. Do not silently flip the source equation; record a corrected convention-specific version separately.

### Gate B4 — support degree and conservation are not notation choices

The 4DHH/UC material alternates among a 3-form current \(J_{\mu\nu\rho}\), while Blockwave uses a rank-2 current \(J^{\mu\nu}\). These have different degrees and support interpretations. One cannot turn one into the other by changing index labels. An explicit Hodge dual, pullback, pushforward, contraction, or integration map is required, with domains and boundary conditions.

## 5. Later finite-core/frame construction: strongest current bridge candidate

The October 2026 sandbox kernel provides a useful intermediate representation:

\[
X=X(s,\tau)\in\mathbb R^4,\qquad
Q=(T,N_1,N_2,N_3)\in SO(4),\qquad
\Omega_s=Q^{-1}Q_s.
\]

A finite core is represented by a transverse support \(K_s\), with embedding

\[
Y(s,\xi,\tau)=X(s,\tau)+N_a(s,\tau)\xi^a.
\]

The frame generator has six independent components and

\[
\mathfrak{so}(4)\cong\mathfrak{su}(2)_+\oplus\mathfrak{su}(2)_-.
\]

This supplies a mathematically real 3+3 algebraic split. Whether it is the project's independently developed 3+3 split is a separate calculation.

The later trial carrier/frame density is

\[
\begin{aligned}
\mathcal L_{carrier/frame}={}&
\frac{\mu}{2}|X_\tau|^2+
\frac{I}{2}\|\Omega_\tau\|^2
-\frac{T}{2}|X_s|^2
-\frac{B}{2}|X_{ss}|^2\\
&-\frac{C}{2}\|\Omega_s-\Omega_*(K,\chi,n)\|^2
-\frac{D}{2}\|\partial_s\Omega_s\|^2
-V_{core}(K)-V_{med}-V_{int}.
\end{aligned}
\]

The simple carrier sub-action

\[
S_0=\int d\tau\,ds\left[
\frac{\mu}{2}|X_\tau|^2-
\frac{T}{2}|X_s|^2-
\frac{B}{2}|X_{ss}|^2-V(X)
\right]
\]

gives, by direct variation,

\[
\boxed{\mu X_{\tau\tau}-TX_{ss}+BX_{ssss}+\nabla V=0.}
\]

For a Fourier mode \(X\sim e^{i(ks-\omega\tau)}\) around a constant-potential background,

\[
\boxed{\mu\omega^2=Tk^2+Bk^4.}
\]

This is an actual derived equation from the stated sub-action. It is not yet a complete SAT/H(s)H field equation.

### Gate H1 — the carrier and frame must actually be coupled

The kernel states both

\[
Q_s=Q\Omega_s,\qquad X_s=Qe_1,
\]

but the displayed trial density treats \(X\) and \(Q\) as independent variables and does not enforce \(X_s=Qe_1\). If both are independent, the action does not yet describe a framed curve. The next version must either:
- define \(X\) by integrating \(X_s=Qe_1\), with closure/boundary conditions; or
- retain independent \(X,Q\) and add a vector multiplier enforcing \(X_s-Qe_1=0\).

The arclength condition \(|X_s|=1\) alone is insufficient to couple the carrier to the frame.

### Gate H2 — close the carrier/frame kinematics and remove a redundant constraint

The declared frame equations are

\[
Q_s=Q\Omega_s,\qquad X_s=Qe_1,\qquad Q^TQ=I.
\]

They imply the exact identity

\[
X_{ss}=Q_s e_1=Q\Omega_s e_1,
\qquad
\boxed{|X_{ss}|^2=|\Omega_s e_1|^2}.
\]

Thus the bending energy can be written directly in frame variables once the carrier/frame constraint is enforced. Also, \(|X_s|=1\) follows from \(Q\in SO(4)\) and \(X_s=Qe_1\); the separate multiplier \(\Lambda(|X_s|^2-1)\) is redundant in that constrained formulation.

A minimally repaired local density can retain \(X,Q\) as independent variables and impose the vector constraint with a multiplier \(p(s,\tau)\):

\[
\mathcal L_{constrained}
=\mathcal L_{carrier/frame}
+p\cdot(X_s-Qe_1).
\]

Alternatively, define \(X\) by integrating \(X_s=Qe_1\) and enforce positional closure as a boundary condition. Do not keep both the vector constraint and a redundant unit-speed constraint unless a separate reason is supplied. With the constraint in place, the tension term \(-T|X_s|^2/2\) is constant per unit arclength for fixed \(T\); its role is then a line-energy normalization, not a bending equation.

This repairs the displayed action's decoupling problem at the kinematic level. It does not yet solve the dynamics of \(Q\), the finite-core constitutive law, or the time-surface coupling.

### Gate H3 — interaction terms remain typed slots, not force laws

The kernel explicitly leaves \(V_{med}\) and \(V_{int}\) unspecified. For the current two-force architecture, keep separate slots:

\[
S_{int}=S_{EG}+S_{IB},
\]

where Electrogravity (EG) and Interbraid (IB) are distinct interaction families. The author-labelled Superhelicalism document distinguishes filament-on-filament trans-temporal tug from vortical medium response, and describes EG as toroidal vortices spun by helical filaments and IB as braid-on-braid action. The separate `SPHERES2QC.txt` backend boundary is more operational: EG is a nonlocal BEC-medium response to worldtube motion; IB is direct contact, braid, exclusion, reconnection, and history tension. It explicitly allows observed gravity to combine outputs from both without merging their primitive operators. These are source descriptions, not completed constitutive laws. Do not collapse both into one generic \(V_{int}\) without first testing whether their configuration variables, support, range, and conservation laws differ.

## 6. Candidate migration architecture

The strongest provisional architecture for the next derivation cycle is

\[
\boxed{
S_{candidate}
=S_{carrier/frame}[X,Q,K]
+S_{resolver}[\Sigma\ \text{or}\ \phi]
+S_{readout}[X,Q,K;\Sigma]
+S_{EG}+S_{IB}.
}
\]

The corresponding maps must be explicit:

\[
\text{filament history}
\to (X,Q,K)
\to \text{worldtube}
\leftrightarrow \text{resolving timesheet}
\to \text{intersection/readout}
\]

and

\[
(X,Q,K,\Sigma)\to
\{\text{EG observables},\text{IB observables}\}.
\]

The phase-field resolver \(\phi\) in EXP002 is an optional mathematical import, not a primitive forced by the source. Keep a thin-level-set/timesheet construction as a control.

Do not put \(\sqrt{-g}\,d^4x\) around every term until the metric, field domains, pullbacks, and units have been specified. A worldtube integral \(d\tau\,ds\), a discrete unit-cell sum, and a bulk four-volume integral need explicit conversion maps before they can be assembled into one action.

## 7. Minimal typed translation of the May-2026 core pack

This is the first explicit normal-form translation. It preserves the source equations while making the type assumptions visible. It is a working reconstruction, not a claim that all source symbols have already been identified.

Let \(E^4\) be the four-dimensional Euclidean carrier space and let \(\lambda\) be the filament parameter. Define

\[
H_1(\lambda)=f_1(\lambda),\qquad
H_k(\lambda)=f_k(\lambda)\prod_{j=1}^{k-1}H_j(\lambda),
\quad f_k\in\{\sin(n_k\lambda+\phi_k),\cos(n_k\lambda+\phi_k)\}.
\]

To make the source's vector-valued \(X\) well-typed, write its coefficients as \(a_k\in E^4\) (the source's \(R_k\) is retained verbatim in the source register; the vector type is a reconstruction):

\[
\gamma_0(\lambda)=\sum_{k=1}^{N}a_kH_k(\lambda).
\]

The particle-family operation is then represented as a family of curves rather than an undefined direct sum:

\[
\gamma_i(\lambda)=R_i\gamma_0(\lambda+\delta_i),
\qquad R_i\in SO(4),\quad \delta_i\in\mathbb R.
\]

This is the typed form of the source's shifted/rotated-copy construction. The configuration is \(\Gamma=(\gamma_i)_{i\in I}\); braid/interbraid operators act on this family, not on a scalar sum unless a separate reduction is supplied.

For the radialized indicatrix, take \(n_0\in S^3\), \(R(\lambda)\in SO(4)\), and \(r(\lambda)>0\):

\[
y(\lambda)=r(\lambda)R(\lambda)n_0,
\qquad \Omega=R'R^{-1}\in\mathfrak{so}(4).
\]

Then

\[
y'=r'Rn_0+r\Omega Rn_0,
\qquad |y'|^2=(r')^2+r^2|\Omega Rn_0|^2.
\]

The natural curve-speed cost is therefore

\[
\mathcal C_{UI}[y]=\frac12|y'|^2
=\frac12(r')^2+\frac12r^2|\Omega Rn_0|^2.
\]

This is the trajectory-level translation. The source's \(\frac12(r')^2+\frac12r^2\Omega_{\mu\nu}\Omega^{\mu\nu}\) remains a distinct possible frame-rotation cost; it is not substituted without an explicit statement that all frame rotations, including stabilizer rotations, are being penalized.

The May-2026 \(L_{SAT}\), \(L_u\), gauge connection, and 3-form dual remain separate sectors until their variables and measures are closed. In particular, the gauge curvature

\[
F=d\Omega+\Omega\wedge\Omega
\]

is a non-Abelian connection curvature, while the Blockwave pure-gradient ansatz is an Abelian exact 1-form. They have different mathematical types and different failure modes.

The source's \(\psi_{spin}=\operatorname{Sec}(S^3\to S^2)\) is interpreted only as local spin-bundle section data unless transition functions are supplied. A global continuous section of the Hopf fibration does not exist.

## 8. Immediate derivation sequence

1. **Recover exact 4DHH generator and source chronology.** Compare the SAT-O1 curve, early-2026 UI generator, 4DHH particle-only form, and unit-cell action without blending duplicate or assistant-generated text into direct source.
2. **Make the carrier/frame action kinematically closed.** Enforce \(X_s=Qe_1\), define the core support, and derive the Euler–Lagrange equations with boundary conditions.
3. **Derive the resolving-surface coupling.** Begin with the direct intersection geometry; compare thin-surface and finite-thickness readout. Do not identify \(\theta_4\) with a compact phase without a map.
4. **Construct EG and IB independently.** Derive their support, variables, symmetries, and conservation laws; only then test whether they can be combined.
5. **Recover the discrete unit-cell limit.** Specify a consistent finite-dimensional model and derive its continuum/coarse-grained correspondence, or retain it as a separate sector model.
6. **Choose the metric route.** Repair the positive-covariance/Lorentz-signature obstruction before claiming emergent GR. Compare the result to standard GR in a declared limit.
7. **Derive each sector's equations and cross-sector identities.** Keep units, sign conventions, and independent parameters explicit.
8. **Formalize the mathematical core in Lean.** Formalize exact algebraic/variational identities after the definitions stabilize; Lean validates the formal statement, not the physical premises or the correctness of the translation.

## 9. Status and exclusions

- No historical source file was modified.
- No old action was silently overwritten.
- No master action is declared canonical by this note.
- No physical prediction, CODATA comparison, fit, or independent observation is claimed.
- No Lean compilation is claimed in this note.
- The equations in Sections 4 and 5 are exact mathematical checks or derivations under the stated assumptions; the proposed full architecture remains a working reconstruction.
