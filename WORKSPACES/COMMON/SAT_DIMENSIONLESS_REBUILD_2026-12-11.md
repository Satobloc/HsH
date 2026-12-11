# SAT/H(s)H Dimensionless Rebuild — Protocol and First Mathematical Specification

**Date:** 2026-12-11  
**Status:** REBUILD-SEED / NOT A CLOSED ACTION / NO PHYSICAL VALIDATION CLAIM

## 0. Controlling intent

This rebuild combines the Looping Protocol, Back Halls/Back Hallways, Star-Shaped Derivation Map, Constant Torquing, and Unodrop/One Drop/Standalone/From-Scratch testing modes as one constraint-propagation procedure.

Their common operation is:

1. Start with the best-supported known relationships.
2. Express them in a shared geometric/model representation.
3. Propagate them through independently constrained domains.
4. Use every known constant to constrain the others.
5. Return around the loop and test closure without reusing target information.
6. Perturb or corrupt one known input deliberately.
7. Observe which equations, constants, and spokes fail; use the pattern to locate missing or erroneous dependencies.
8. Correct the structural source of the error, freeze the repaired relations, and repeat.

**Global fault rule:** deliberately inserting a known-wrong measurement must make the entire dependent constraint network fail its acceptance test. Every spoke connected to that input must show the propagated inconsistency; the integrated model must not quietly absorb the fault by retuning a sector-specific parameter. Unconnected negative-control spokes should remain unchanged. If the network does not react where it should, a dependency is missing; if it reacts where it should not, a spurious dependency has been introduced.

This is failure rigidity. It does not require unrelated physics to change when a datum is corrupted. It requires the complete coupled model to reject the contaminated input.

## 1. Source hierarchy and documentary controls

The controlling primary-source hierarchy is:

1. **2023–25 archive root:** original root-level SAT documents.
2. **Bramwell workspaces in both archives:** the complete Bramwell workspace in Satobloc/SAT_THEORY_ARCHIVE_2023-25 and Bramwell workplace in Satobloc/HsH, including direct source conversations.
3. **2023–25 H(s)H folders:** all H(s)H-named folders and nested source documents.

Sources checked for this rebuild:

| Source | Role |
|---|---|
| SAT UNODROP.txt | Original stripped-down theory-testing protocol and historic master-action/benchmark claims. Retain instructions to test dimensionlessly, vary inputs, use an anchor, and preserve failure. Old assistant-generated numerical verdicts are not validation. |
| _AUTO_EXTRACTED_TEXT/ONE FILE SAT 2.txt | One-file test regime and historical action/Indicatrix specification. Its SI-first instruction is superseded by Nathan's current dimensionless-first instruction; SI conversion follows the single-anchor lock. |
| HsH-SAT Roundup 2/SAT_STANDALONE.txt | March 7 4DHH/Indicatrix and historical cross-scale testing material. Proposed B^4, 2B, Z3, lattice and mass rules remain candidates, not accepted equations. |
| ..BRAMWELL_WORKSPACE/BRAM_CONVOS/A_STANDALONE_VERSION.txt | Strongest operational run protocol: choose a system; instantiate degrees of freedom; separate known inputs and unknowns; solve simultaneously; freeze calibrated universal quantities; move to an independent system; distinguish calibration, derivation and holdout; forbid post-target rules; preserve failures. |
| Misc HsH-SAT/NESTED HOLONOMIES.txt | Direct user corrections on scale maps, structural versus contingent dynamics, two forces at every scale, nested holonomies, multiple-scale quantization, cross-scale echoes and nonuniform scale asymmetries. |
| _AUTO_EXTRACTED_TEXT/GRAVITATIONAL NANOSTRUCTURE (Nolat).txt | NotebookLM-derived source for **Fractalscope** and its relation to coarse-graining scale l_c and resolving surface Σ_t. Proposed Lagrangian and claims remain tentative. |
| DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/LOOPING PROTOCOL.txt and DEVELOPMENT_FULL_CONVOS/SAT 2026 Looping Protocol.txt | Historical loop/bridge exemplars. Claimed numerical successes are not imported as proof; reusable method is cross-domain constraint propagation and return testing. |
| DEVELOPMENT_FULL_CONVOS/MOSTLY_EARLY_NLM/Back hallways .txt | Historical cross-framework translation/round-trip method. |
| WORKSPACES/COMMON/DERIVATION_LOOP_STAR_MAP_CURRENT_PROCESS_2026-10-21.md | Current operational definition of hub/spokes, independent anchors, rotating holdouts, identifiability and failure propagation. |
| DEVELOPMENT_FULL_CONVOS/30SEP26_DUMP/HsH-SAT Roundup 3/FINAL BOLT TIGHENING LOG.txt | Tentative constant-torquing exemplar. It records mismatch as a diagnostic, but its claimed numerical snaps and correction factors are not accepted without re-derivation. |
| Satobloc/BELLOMY-CASES-FULL-RECORD/TASKHEAD.md and WORKFLOW_EXAMPLE_HSH_PUBLICATION_RELEASE.md | Core Taskhead grammar and worked expanded-workflow/compressed-runnerbar implementation. |
| Satobloc/BELLOMY-CASES-FULL-RECORD/RUNNERBAR_SNAP.py | Existing Taskhead codelet for runnerbar arrow/glyph auditing. |

HsH synthesis/CURRENT_SYNTHESIS.md is explicitly quarantined and must not control the rebuild. SAT_unified_theory_blueprint.md is a generated synthesis/audit artifact, useful as a contradiction checklist but not a primary authority. SAT-O, 4DHH and Blockwave remain historical mathematical quarry; no inherited master action is promoted automatically.

## 2. Fractalscope: the scale operator, not a picture viewer

The recovered spelling is **Fractalscope**. The NotebookLM-derived GRAVITATIONAL NANOSTRUCTURE source describes it as the structural application of coarse-graining scale l_c, which changes the resolution of the resolving surface Σ_t as it sweeps through the 4D block. The direct NESTED HOLONOMIES discussion adds these mathematical requirements:

- The same structural form should recur at every scale.
- Scale-dependent variations should follow from geometry and composite structure, not arbitrary correction factors.
- The scale transformation should mirror the fundamental 4D hyperhelical form.
- It should connect to classical/mesoscopic dynamics and contain nested contour integrals where geometrically warranted.
- Both fundamental interaction channels remain present at every scale.
- Holonomic memory is included where cycles exist, not imposed on every process.
- Scale asymmetries can accumulate, stack and nest, but need not all nest identically; some may be invariant globally or over a bounded range.
- Simultaneous adjacent-scale effects are possible; He-3 was proposed as a diagnostic candidate for a cross-scale echo, not as an established example.

Nathan's direct correction is important: **morphology determines fundamental properties; holonomy quantizes them.** This implies multiple-scale quantization. Geometry is not merely decorated with holonomy after the fact.

**NotebookLM wording recovered.** In the 6 October 2026 NotebookLM transcript, *The New Physics - Is Quantum Gravityfoam The Answer?*, the speech-to-text line reads “the scale and variant fractal scope,” immediately glossed as the framework's coarse-graining scale and a mathematical zoom dial; the next lines say the same underlying topological structures resolve differently at high- and low-frequency focus. This may be a transcription of “scale-invariant fractal scope”; I am not silently correcting the source. The canonical archive spelling elsewhere is **Fractalscope**. The exact compound “self-expanding fractalscope” has not yet been located verbatim, so retain it as a possible remembered variant, not a verified quotation. The SAT-TO-STANDARD 2 terminology map gives the operational equivalents: coarse-graining operator, resolution-scale map, and multiscale renormalization lens.

The Fractalscope must distinguish:

1. **Unit/coordinate rescaling:** reversible changes of units or dimensionless coordinates.
2. **Geometric scale nesting:** construction of a larger or smaller worldtube/ensemble from the same structural grammar, with geometry-derived changes.
3. **Coarse-graining:** integrating out or averaging unresolved degrees of freedom; generally non-invertible and requiring an explicit map.
4. **Holonomic transport:** path-dependent return information, included only for cycles with a defined transport object and connection.
5. **Contingent history:** impacts, environmental interactions, and other events not part of the object's intrinsic structural 4DHH morphology.

Do not collapse these operations into one multiplier or universal holonomy factor.

## 3. Dimensionless foundation and one-anchor dimensionalization

### 3.1 Dimensionless first

Let L_0 be a reference length and define

\[
\hat X^\mu=X^\mu/L_0,\quad
\hat s=s/L_0,\quad
\hat r=r/L_0,\quad
\hat\ell_f=\ell_f/L_0.
\]

Use dimensionless geometric quantities such as

\[
r_{\rm core}/R_{\rm bend},\quad
p/r_{\rm helix},\quad
d_{\rm tube}/D_{\rm separation},\quad
\kappa L_0,\quad
\tau L_0,\quad
\ell_{\rm coarse}/L_0,\quad
Q,\ n,\ \mathrm{Lk},\ \mathrm{Wr}.
\]

Each ratio must be tied to a declared object and measurement; similarly named radii are not interchangeable.

Normalize the action by the quantum of action:

\[
\hat S=S/\hbar,\qquad e^{iS/\hbar}=e^{i\hat S}.
\]

If a line parameter is used, its measure and Lagrangian density must be typed before writing \(\hat S=\int d\hat s\,\hat{\mathcal L}\). If the parameter is time, use d\hat t=dt/T_0. The old expression containing |dλ/dH|², μ, κF_braid, and α(λdot·T)² is not dimensionally closed: meanings and units of λ,H,T,F_braid, the integration measure, and every coefficient must be supplied before normalization. This is a hard type gate.

### 3.2 Candidate anchor: Rydberg wavenumber

The standalone material repeatedly names R∞ as the scale anchor. Use it for the first run because it is precise and source-motivated—not because it is the only possible choice.

Take

\[
R_\infty=10\,973\,731.568157\ {\rm m}^{-1}
\]

as the one measured dimensional anchor. Use exact SI values of c and h as unit-conversion constants, not additional empirical fit anchors. Set

\[
L_0=R_\infty^{-1},\quad
T_0=L_0/c,\quad
E_0=hc/L_0=hcR_\infty,\quad
M_0=E_0/c^2,\quad
F_0=E_0/L_0.
\]

Numerically:

| Derived unit | Value |
|---|---:|
| L_0 | 9.1126705058 × 10^-8 m |
| T_0 | 3.0396596921 × 10^-16 s |
| E_0 | 2.1798723611 × 10^-18 J = 13.6056931230 eV |
| M_0 | 2.4254351048 × 10^-35 kg |
| F_0 | 2.3921334144 × 10^-11 N |

This is dimensionalization only. It does **not** establish the SAT filament scale. The theory must derive a dimensionless scale ratio for each explicitly typed geometric length; then \ell_{\rm object}=\hat\ell_{\rm object}L_0. Do not assume every historical symbol \ell_f denotes the same physical scale.

Two distinct historical length claims must remain separate until their referents are recovered:

- The March 7 standalone material reports \ell_f\approx0.7937\,\mathrm{fm}, corresponding to \hat\ell\approx8.70985075\times10^{-9} under this anchor. This is a holdout, not a second anchor.
- The 2026 inverse-refractive-index/NotebookLM source uses \ell_f=1.6177\times10^{-12}\,\mathrm m, explicitly selected so that \hbar=m_0c\ell_fB. That is a calibration choice by construction and a different scale by roughly three orders of magnitude; its meaning must be typed separately (the source relates it to the reduced Compton wavelength divided by B).

Neither value is inserted into the dimensionless geometry. If a source-faithful construction produces either, record which object it represents and whether the result was derived, calibrated or fitted.

### 3.3 Anchor rotation

After the Rydberg-anchored run is frozen, repeat dimensionalization with a different precisely known quantity, such as a particle mass, without changing the dimensionless theory. All derived dimensional quantities must agree within propagated uncertainties. Anchor dependence is a failure signal unless explained by a declared domain or scale limitation.

### 3.4 B is a bundle-dependent bending response, not one universal scalar by default

The direct user statement preserved in the inverse-refractive-index key document changes how B must be represented. B is analogous to an **inverse refractive index of a worldtube relative to the timesheet/spacetime medium**: the medium is invariant, while the incident worldtube's internal structure determines its bending response. The source says B should be specific at Q=1; Q=2, Q=3 and higher bundle classes should follow from explicit bundling rules; atomic bundles make the response increasingly emergent from detailed braiding; and bulk matter should approach an averaged inertial response.

The correct initial mathematical object is therefore a response functional, not an assumed universal number:

\[
B_{\rm resp}=
\mathcal B(Q,\mathcal T,\mathcal G_{\rm local},
\mathcal R_{\rm readout};\rho),
\]

where topology/bundle class, local worldtube geometry, interaction conditions, readout and scale must all be defined. This is a candidate type signature, not a completed constitutive law.

Keep at least these historical B lineages distinct:

1. \(B_0=3/(4\pi)\): historical dimensionless Q=1 baseline candidate.
2. \(B_{\rm resp}(Q,\mathcal T,\rho)\): inverse-refractive-index-like bending response proposed by Nathan.
3. \(B(t)\): unwrapped braid-history count in another H(s)H notation.
4. \(B\approx0.2387\,\mathrm{rad}\): assistant-generated angular description; the radian meaning is not source-defined.

The conditional historical relation \(\mu_{p/e}=3/(2B_p^5)\) gives

\[
B_p=\left(\frac{3}{2\mu_{p/e}}\right)^{1/5}
=0.24123287565685633
\]

when the CODATA mass ratio is inserted. This is a **calibrated proton/bundle response target under that auxiliary relation**, not a derived universal correction to \(B_0\). The older pasted value \(B_{\rm stable}=0.24177\) fails its own displayed mass equation and must not be used as an anchor. The same inverse-index source reports a possible independent transfer \( \theta_{12}=B(1-B^2)\), giving about 0.22719 against a Cabibbo angle near 0.22724 rad. That relation is not promoted until its geometric derivation, observable convention (angle versus sine), and source lineage are independently established.

Nathan's associated empirical map is: worldtube bending resistance ↔ inertia; worldtube bending ↔ acceleration; worldtube angle ↔ speed; worldtube helicity ↔ orbit/oscillation. A clean standard-physics bridge begins with a Minkowski worldline parameterized by proper time:

\[
u^\mu=\frac{dx^\mu}{d\tau},\quad
u^\mu u_\mu=-c^2,\quad
a^\mu=\frac{du^\mu}{d\tau},\quad
\kappa=\frac{\sqrt{a^\mu a_\mu}}{c^2}.
\]

Here \(\kappa\) is the worldline curvature when arclength is \(s=c\tau\). In one-dimensional motion, rapidity \(\varphi\) obeys

\[
\frac vc=\tanh\varphi,\qquad
p=mc\sinh\varphi,\qquad
E=mc^2\cosh\varphi.
\]

This gives an exact kinematic comparison. It does **not** yet derive the SAT constitutive law that determines how a particular bundle resists curvature under a specified interaction. The Euclidean/S³ angle convention and its map to Lorentzian rapidity remain an explicit representation bridge, not a silently chosen identity.

The proposed alpha extension is similarly a scale-dependent response,

\[
\alpha_{\rm eff}=
\mathcal A(\rho,\mathcal G_{\rm bundle},
\mathcal I_{\rm EM},\mathcal R_{\rm readout}),
\]

whose asymptotic behavior is Nathan's conjecture. No SAT beta function, scale variable, or geometry-to-electromagnetic-readout map is yet defined. Do not import QED running as if it were already the same flow, and do not fit an exponent or bridge coefficient.

## 4. From-scratch structural action: two reciprocal channels

The primary architecture has two elementary objects—filaments/worldtubes and the time surface—and two fundamental actions:

- filament–timesheet interaction, with reciprocal variation of both filament configuration and timesheet;
- filament–filament mechanical interaction.

At scale ρ, write

\[
\boxed{\hat S^{(\rho)}_{\rm SAT}
=\hat S^{(\rho)}_{F\Sigma}+\hat S^{(\rho)}_{FF}}
\]

with reciprocity conditions

\[
\frac{\delta\hat S_{F\Sigma}^{(\rho)}}{\delta\hat X_i}\ne0,\qquad
\frac{\delta\hat S_{F\Sigma}^{(\rho)}}{\delta\hat\Sigma}\ne0,
\]

and, for an interacting pair,

\[
\frac{\delta\hat S_{FF}^{(\rho)}}{\delta\hat X_i}\ne0,\qquad
\frac{\delta\hat S_{FF}^{(\rho)}}{\delta\hat X_j}\ne0.
\]

These are architectural requirements, not completed functional definitions. Integrands, support, boundary conditions, regularity, symmetries and variational derivatives remain to be derived from the source-defined geometry. A one-sided passive-timesheet term does not satisfy the first channel. A one-sided external potential does not satisfy the second.

The structural 4DHH morphology and contingent interaction history must remain distinguishable. Impacts and environmental histories enter as specified forcing/boundary/history data; they do not automatically become a third fundamental force or get mistaken for intrinsic worldtube structure.

At every scale both channels remain present. Their relative magnitude and observable form may change through geometry-derived quantities such as core thickness, spacing, flexibility, winding, curvature, ensemble diversity, contact and timesheet response. Macroscopic worldtube properties are not assigned by analogy; they must be derived by the scale map.

## 5. Fractalscope as a scale-dependent geometric map

Let ρ denote dimensionless resolving scale. Define

\[
\mathscr C_\rho:
(\{X_i\},\Sigma,\mathcal I)
\longmapsto
(\{X_i^{(\rho)}\},\Sigma^{(\rho)},\mathcal I^{(\rho)}),
\]

where \(\mathcal I\) records contingent history. The effective action is

\[
\hat S_\rho=\mathscr C_\rho[\hat S_{\rm SAT}],
\qquad
\hat S_\rho=\hat S_{F\Sigma}^{(\rho)}+\hat S_{FF}^{(\rho)}.
\]

The map must preserve the structural grammar of the base 4DHH model while allowing derived scale-dependent variation. It is not assumed to be a simple multiplication or to be holonomic at every scale.

For a sequence of scales, composition may be noncommutative:

\[
\mathscr C_{\rho_3\leftarrow\rho_2}\circ
\mathscr C_{\rho_2\leftarrow\rho_1}
\ne
\mathscr C_{\rho_3\leftarrow\rho_1}
\]

unless a derivation establishes equality. This leaves room for accumulated asymmetry and path dependence without presuming that all scale changes share one universal nesting rule.

Where a closed transport cycle exists, define its transport object and return map. For a connection A_ρ,

\[
\mathcal H_\rho(C)=\mathcal P\exp\oint_C A_\rho.
\]

For teleparallel constructions, retain the distinct torsional/translational closure readout. Where no cycle exists, do not invent holonomy. Morphology constrains allowed properties; the spectrum of admissible return maps is a candidate quantization mechanism. The relation between morphology, transport spectrum and observed quantum numbers must be derived.

A cross-scale interaction operator K_{ρρ'} may be introduced only when geometry supplies overlapping support or another explicit coupling mechanism. Its presence and magnitude are outputs, not free knobs. He-3 is a proposed diagnostic for adjacent-scale echo; it is not assumed to prove one.

## 6. Unified constraint network: Loop + Back Halls + Star Map + Constant Torquing

### 6.1 Hub and spokes

Let H denote the shared dimensionless geometric/action structure. Let S_i denote independent physical or mathematical domains. Each spoke has its own native observables, uncertainty model and forward map:

\[
H\longrightarrow S_i,\qquad y_i^{\rm pred}=f_i(H,z_i),
\]

where z_i contains only system-specific quantities independently required by that spoke.

Use a constraint vector

\[
F(H,z;a)=0
\]

where a is the frozen anchor set and F contains all simultaneous relations. Solve the coupled system, not one equation at a time. Determine identifiability from rank and conditioning of

\[
J_{ij}=\frac{\partial F_i}{\partial z_j}.
\]

If relevant columns are rank-deficient, unknowns are not separately identified. Report the degeneracy; do not choose one value by taste.

For measured observables, retain the covariance matrix. For independent scalar uncertainties define

\[
r_i=(y_i^{\rm pred}-y_i^{\rm obs})/\sigma_i.
\]

With correlated measurements use the full covariance C and a joint residual statistic such as

\[
\chi^2=r^{\mathsf T}C^{-1}r.
\]

Do not count correlated measurements as independent spokes.

### 6.2 The loop

\[
E\longrightarrow G\longrightarrow D_1,D_2,\ldots,D_n
\longrightarrow G'\longrightarrow E'.
\]

Start with a source-defined equation or relationship E; construct its dimensionless geometry G; transport it into independent domains D_i; reconstruct common geometry G'; and return to E'. Compare functional form, dimensions, invariants, exponents, limiting behavior and observables.

The loop is predictive only when the return path does not reuse target or algebraically equivalent information. If the target is fed upstream, label the result reconstruction/calibration, not prediction.

### 6.3 Back Halls

Back Halls are cross-domain translation spaces. Every corridor identifies the source quantity and type, geometric translation map, domain-native equations and empirical constraints, inverse/return map, identifiability, degeneracy and uncertainty, and whether the round trip closes or forks.

A corridor is not a metaphorical assertion that two domains are connected. It is an explicit mapping with a calculable round-trip defect.

### 6.4 Star-shaped leave-one-spoke-out test

Partition spokes into calibration anchors A and validation spokes V. Determine the hub using A only, freeze it, predict V, then rotate the holdout. No target spoke may influence its own prediction.

First candidate spoke set:

| Spoke | Role in first run |
|---|---|
| Rydberg wavenumber R∞ | Single dimensional anchor |
| Proton/electron mass ratio | Dimensionless holdout |
| Hydrogenic isotope/reduced-mass relations | Independent atomic holdout family |
| He-3 binding/mass and magnetic response | Nuclear/multiscale holdout; test cross-scale echo without presuming it |
| Additional light/heavy nuclei | Nuclear scaling and nonlinearity holdouts |
| Optical/interferometric phase observables | Independent geometric-response holdout |
| Gravitational/clock/orbital observables | Macroscopic holdout, only after effective map is derived |

Historical claims such as the 0.246 rad optical shift, exact 270° phase, B^4 lepton rule, 2B baryon rule, Z3 gate and heavy-nucleus suppression are test candidates, not calibration truths. They must be derived before entering the frozen hub.

### 6.5 Constant Torquing

Constant Torquing is iterative tightening of the entire constraint network, not independent hand-adjustment of constants. At each iteration:

1. Solve all admitted constraints simultaneously.
2. Inspect residuals and sensitivity/Jacobian structure.
3. Identify the smallest upstream structural defect explaining the failure pattern.
4. Repair only that structure, with source and derivation recorded.
5. Refreeze the hub and repeat all prior spokes, not merely the failed one.
6. Rotate the holdout and rerun fault injection.

No sector-specific multiplier, power, correction factor, projection angle, lattice or integer gate may be added because it improves a target. It is admissible only if geometry independently forces it and it survives held-out tests.

### 6.6 Known-wrong-input injection

For every anchor and major measured input a_j, perform deliberate fault injections:

\[
a_j^{\rm fault}=a_j+\Delta_j,
\]

with sign reversals, unit mistakes, realistic kσ shifts and larger adversarial offsets. Re-solve the full coupled model without retuning frozen universal quantities.

Expected diagnostic behavior:

- Every downstream dependent spoke and the global closure gate must fail.
- The residual pattern must localize the path by which the bad datum propagated.
- Independent negative-control spokes must not respond.
- A fit that hides the injection by shifting a free parameter reveals identifiability/overparameterization.
- A spoke that does not respond despite a declared dependency reveals missing plumbing.
- A spoke that responds without a dependency reveals spurious coupling.

The network passes only if the injected error is detected, propagated and localized. A model that absorbs a known-wrong input is not failure-rigid.

## 7. Calibration, derivation, prediction: separate ledgers

Every quantity receives one role per run:

- **ANCHOR:** measured value used to set the one dimensional ruler.
- **CALIBRATION INPUT:** measured value used to determine a model quantity in the dimensionless solve.
- **FROZEN UNIVERSAL:** model quantity determined and frozen after calibration.
- **SYSTEM-SPECIFIC:** quantity determined by the physical system, not promoted globally.
- **DERIVED:** follows from stated geometry/action without using the target value.
- **HOLDOUT:** not used anywhere in selecting or fixing machinery that predicts it.
- **FAULT-INJECTION:** intentionally corrupted datum used only for failure-rigidity diagnostics.

No datum may silently change roles. Maintain a target-leakage register.

## 8. Initial hard gates

1. Object/type gate: distinguish centerline, finite-core worldtube, timesheet, intersection/readout and observer slice.
2. Parameter gate: define curve parameter, units, admissible reparameterizations and integration measure.
3. Action-dimension gate: every term and coefficient has correct dimensions before normalization.
4. Reciprocity gate: S_FΣ varies with filament and timesheet; S_FF varies with both participating filaments.
5. Symmetry gate: state invariances and derive conserved quantities from the actual action.
6. Scale gate: distinguish rescaling, nesting, coarse-graining and holonomic transport.
7. Identifiability gate: compute rank/degeneracies before claiming a unique parameter.
8. Anchor gate: one measured dimensional anchor only; exact SI definitions are conversions.
9. Holdout gate: no target leakage; rotate the star.
10. Fault gate: known-wrong input must break the dependent network.
11. Provenance gate: Nathan Direct, source-authored mathematics, assistant reconstruction, standard physics and numerical checks remain distinct.
12. Stop gate: unresolved dimensions, undefined operators or non-identifiable parameters stop the affected derivation; they do not license a fitted substitute.

## 9. First execution sequence

**Run 0 — source-to-object map.** Extract exact user-authored structural requirements from the source hierarchy and map every symbol to object, domain, units and role. Do not yet select a master Lagrangian.

**Run 1 — dimensionless kinematic core.** Rebuild 4DHH filament/worldtube morphology and time-surface geometry from minimum source-defined primitives. Establish admissible configuration space and geometric observables.

**Run 2 — action typing and reciprocity.** Construct candidate S_FΣ and S_FF terms from those objects. Reject any term failing dimensions, variation, symmetry or boundary requirements.

**Run 3 — Fractalscope.** Derive the scale map from base geometry. Test structural self-similarity, accumulated asymmetries, nonuniform nesting and conditions under which nested holonomy exists.

**Run 4 — one-anchor lock.** Use R∞ only to set the dimensional ruler. Derive \hatℓ_f and all other dimensional quantities from the frozen dimensionless solution.

**Run 5 — constant torquing and star tests.** Solve the simultaneous constraint system; freeze; rotate holdouts; inject known-wrong measurements; identify failures; repair upstream structure; rerun the complete network.

**Run 6 — alternate-anchor invariance.** Repeat dimensionalization using a second precise measured anchor without changing the dimensionless solution. Compare all derived dimensional quantities.

## 10. Taskhead implementation for this rebuild

The current Taskhead core grammar is flexible: left-to-right order is the default; glyph meanings are local and must be defined at point of use; the runnerbar compresses a workflow but does not replace expanded instructions. The worked publication-release example and RUNNERBAR_SNAP.py are implementation exemplars. Do not import older candidate icon semantics as mandatory global definitions.

**Local runnerbar**

🔰(🧾📚🗺️📐🧮)∥(🧬🌀🧭)∥(⚖️🔗🧮)→(🔭📏🧪)→(🧷🧮🔒)→(⭐🧪🔁)→(🪛🔄🧪)🚦

**Local key:** 🔰 active cursor; 🧾 provenance; 📚 primary-source reading; 🗺️ source/object map; 📐 dimensional/type audit; 🧮 calculation/constraint solve; ∥ independent lanes; 🧬 structural 4DHH; 🌀 Fractalscope; 🧭 geometry/scale map; ⚖️ action; 🔗 reciprocal interactions; 🔭 anchor; 📏 dimensionalization; 🧪 test; 🧷 freeze; 🔒 frozen universal set; ⭐ star/holdout map; 🔁 loop/round-trip; 🪛 constant torquing; 🔄 rerun all affected spokes; 🚦 acceptance/failure report.

The runnerbar is local. Its glyphs do not redefine the universal Taskhead vocabulary.

## 11. Repository branch hygiene — initial census

The HsH repository exposes **437 branches** across five branch-list pages. A branch/PR join found 22 branch refs with no PR head; 19 of those are neither a PR head nor a base branch. They include valuable-looking unsubmitted work (notably the comma/B/alpha audit branch and the scalar-sector sprint), so 'no PR' is not a deletion criterion. Two apparently distinct research refs share the same commit SHA, another possible duplicate to verify. The 14 merged-PR branches are also not automatically deletable: compare checks show their head refs still have commits ahead of their bases (consistent with squash/rebase merges), so each requires patch-equivalence and dependency review. The first five pull-request pages returned **416 pull requests: 371 open, 14 merged, and 31 closed without merge**. This is not a cleanup list: many open branches are active research dependencies or stacked PRs based on other research branches rather than main.

Required cleanup order:

1. Preserve every branch referenced by an open PR.
2. Preserve base branches of open stacked PRs.
3. Identify merged-PR branches and verify their commits are reachable from the intended base before considering deletion.
4. Classify closed-unmerged branches as superseded, withdrawn, abandoned or retained source evidence.
5. Identify branches without PRs and inspect their unique commits and artifacts.
6. Delete only verified redundant refs, retaining a branch/commit audit ledger.

**No branch has been deleted.** The connected GitHub actions available in this session expose branch/tree reads and file/PR writes but no branch-ref deletion operation. The census and cleanup rules are established; actual ref deletion requires an authorized GitHub operation that supports deleting refs. Do not simulate deletion by emptying a branch or closing its PR.

## 12. Completion criteria

The rebuild is not complete when a polished master-action formula exists. It is complete only when the dimensionless geometry and action are explicitly typed; both fundamental action channels are reciprocal and derived; the Fractalscope map is derived and tested across scales; one-anchor dimensionalization produces all dimensional quantities from the frozen dimensionless solution; constants constrain one another through a full dependency graph; star spokes predict held-out domains without target leakage; known-wrong-input injection breaks the dependent network and localizes the fault; alternate-anchor runs preserve the same dimensional predictions; and all failed, unresolved and superseded claims remain visible.

**Current status:** source and method reconstruction underway; dimensionless action not yet closed; R∞ selected as the first candidate anchor; no physical calibration or prediction is claimed.
