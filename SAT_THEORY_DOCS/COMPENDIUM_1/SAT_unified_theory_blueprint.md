# SAT across drafts: strongest common theory and a repairable equation set

## Verdict

**A substantial common framework can be assembled, but the documents do not yet establish a complete unified physical theory.** The strongest throughline is a continuum, covariant effective theory of filament/worldline configurations, a time-foliation field, compact phases and topological sectors, with geometric interactions feeding into effective masses and response functions.

**This conclusion is conditional on explicit choices.** If every literal statement in every draft must remain true, the answer is no: positive-definite Euclidean geometry cannot become a Lorentzian metric by ordinary projection alone; incompatible definitions of charge and induced mass cannot all be one equation; and the printed universal mass formulas do not reproduce all their stated targets. If the shared geometric premises are retained while those stronger statements become hypotheses or are repaired, there is a viable architecture to develop. Its full stability, quantum completion and empirical adequacy remain unproved.

The result below is a **candidate specification with an honest completion boundary**, not a claim that inserting placeholders proves unification. A placeholder is an obligation, not an equation that has been established. No sector is counted as derived merely because a familiar field-theory term can be included in the action.

## 1. Sources, scope and selection rules

All five new PDFs were read in full. Ambiguous equations were checked against page images; values taken from the Geometry scorecard were read from its page-16 table image and aligned layout. The previously audited recoil paper is included as a downstream consistency test.

| Alias | Document | Role in the synthesis |
|---|---|---|
| **C** | `SAT EARLY 2026 — cSAT_2026.pdf`, 4 pp., 30 March 2026 | Best available covariant action skeleton; broad sector inventory |
| **G** | `SAT EARLY 2026 — FINAL_FINALL-nolattice 2.pdf`, 18 pp., 21 March 2026 | Most explicit operational geometric functional and its variation; numerical targets |
| **W** | `SAT EARLY 2026 — FULL_THEORY_Line.pdf`, 6 pp., 30 March 2026 | Worldline-first interpretation, local geometry and geometric observables |
| **N** | `SAT EARLY 2026 — NOETHER NSATOBLOC_pre_lean.pdf`, 5 pp., undated | Conservation-law framework, with transformation conventions to repair |
| **V** | `SAT EARLY 2026 — sSubmission_for_Physics_Review_D.pdf`, 11 pp., 30 March 2026 | Field/time-sheet architecture, inverse-charge mass branch, constrained fluid action and proposed topological sectors |
| **R** | Previously supplied `Single-Photon Molecular Recoil as a Direct Test of the SAT/H(s)H Kinetic Coupling`, 5 pp., 10 September 2026 | Best explicit reduced observable: conditional recoil response |

The new G is another version of the already audited *Geometric Foundations* manuscript, not independent confirmation of that manuscript’s claims. Dates or filenames such as “FINAL” were not used to rank mathematical authority. This is a source synthesis and internal mathematical audit, not an external literature or observational validation.

**Status key:** **KEEP** = usable under stated assumptions; **REPAIR** = a correction or more precise definition is supplied; **PLACEHOLDER** = retain the role or best current ansatz, but do not treat it as derived; **BRANCH** = a premise choice is necessary; **QUARANTINE** = retain a target or historical candidate outside the predictive core. Equation identifiers U01–U32 also index the accompanying CSV.

### Premises retained, and premises not silently smuggled in

Retain: four-dimensional filament/worldline configurations as the proposed underlying objects; particles as localized intersections with a three-dimensional slice; geometric phase and topology as candidate organizing variables; a common variational description where it exists; and the requirement that the same parameters and definitions propagate across sectors.

Keep conditional: that the field description is a coarse-grained limit of the filaments; that a preferred time-flow direction exists; that spin, gauge representations and quantum probabilities emerge; that all dimensionless couplings are fixed by geometry.

Do not assume as already proved: Euclidean-to-Lorentzian emergence, a GR–QM isomorphism, ultraviolet completeness, a unique numerical mass spectrum, or Lean certification. No executable Lean project or checked theorem inventory was among the uploads.

## 2. The organizing picture

The cleanest dependency chain is

**filament configurations → admissible geometry and phases → coarse-grained fields and defects → one effective action → equations/conserved currents → localized states and modes → calibrated observables.**

This reverses a weakness in several drafts: numerical coincidences should not determine which microscopic law was supposedly derived. They are tests at the end of the chain.

Use separate mathematical levels:

1. **Auxiliary geometric level:** positive-definite geometry may describe shapes, packing and regulated overlap of filaments.
2. **Physical effective-spacetime level:** a Lorentzian metric describes causal propagation and measured clocks. The relation to level 1 is a named matching problem, not an ordinary projection identity.
3. **Observable level:** solve the selected action, identify the measured quantity and apply its apparatus transfer. A geometric cost, a mass ansatz and a laboratory signal are not interchangeable.

W’s “ontological neutrality” can coexist with a foliation: the same histories can be described without committing to a metaphysical flow of time. A **physical** preferred vector field is still extra dynamical structure with observational consequences; neutrality is not proof of Lorentz symmetry.

W’s final sentence refers to a “rigid geometric lattice.” Do not import that literal substrate into the selected continuum branch without a specified lattice model and a continuum/covariance limit. References to lattices in material applications need not imply a universal spacetime lattice. This is an explicit branch choice, not evidence that the formulations already agree.

## 3. Conventions that stop false unifications

In bulk equations below use \(c=\hbar=1\) and signature \((-+++)\), except where SI factors are displayed. Auxiliary Euclidean arclength is \(s\); laboratory time is \(t\); proper time and an arbitrary parameter are not denoted by either without explanation.

| Use | Meaning; do not identify with |
|---|---|
| \(h\) | Auxiliary positive-definite metric; not automatically the physical metric \(g\) |
| \(u^\mu\), \(u^2=-1\) | Physical time-flow/foliation vector |
| \(\kappa_1,\kappa_2,\kappa_3\) | Local Euclidean curve curvatures; not bending stiffness or gravitational coupling |
| \(\tau_{\rm top}\) | Discrete sector label; not curve torsion or spacetime Cartan torsion |
| \(Q_{\rm int}\) | Proposed positive internal mass-branch label |
| \(q_3\in\mathbb Z_3\) | Fusion residue; not an unrestricted integer charge |
| \(N_{\rm node}=3A\) | G’s composite node count; not a bound on an elementary internal charge |
| \(n_{\rm wind},N_{\rm osc}\) | Winding and excitation numbers; different integers |
| \(B_0=3/(4\pi)\), \(\mathcal B_2\) | Proposed projection number and a two-form field, respectively |
| \(\Omega_\epsilon\), \(\omega^I{}_J\) | Overlap observable and spin/frame connection |
| \(\theta\), \(\Phi\) | Compact phase and hydrodynamic scalar; equality requires a separate map |
| \(j^\mu\), \(T_{\mu\nu}\) | Conserved current and metric stress tensor; not one undefined \(J\) |

Merely renaming quantities is not a derivation. The renaming above is a proposed type system: each identification still needs a matching equation.

## 4. Selected kinematic and geometric core

### U01–U03. Filaments, intersections and a valid superhelix

**KEEP/REPAIR — W §§I–II; C Eq. 2; V §XII.** A filament is a map \(X_i:I_i\to\mathcal M\), and a particle location is an appropriate intersection \(X_i\cap\Sigma_t\). Specify which objects are curves, finite-width tubes or world sheets: their topological protections and allowed currents differ.

Retain finite harmonic expansions as an **ansatz class**, not a proof that all solutions are harmonic. A concrete auxiliary Euclidean example is

\[
X(s)=(a\cos\omega s,\;a\sin\omega s,\;b\cos\nu s,\;b\sin\nu s),
\quad a^2+b^2=R_s^2,\quad a^2\omega^2+b^2\nu^2=1. \tag{U02}
\]

The last condition makes \(s\) arclength. The notebook checks radius and speed. A general harmonic construction has to be reparameterized by \(s(\lambda)=\int\|dX/d\lambda\|_h d\lambda\) when its speed is nonzero; arbitrary frequency choices do not automatically preserve arclength.

W Eq. 3 correctly uses \(\kappa_1=\|X''(s)\|\). Retain that. For a nondegenerate four-curve the full Euclidean moving frame is

\[
e_1'=\kappa_1e_2,\quad
e_2'=-\kappa_1e_1+\kappa_2e_3,\quad
e_3'=-\kappa_2e_2+\kappa_3e_4,\quad
e_4'=-\kappa_3e_3. \tag{U03}
\]

This defines the missing geometric data without assuming one torsion scalar describes every four-dimensional curve. W Eq. 4’s determinant divided by the squared triple-wedge norm is dimensionless under arclength scaling, whereas a Frenet curvature has units of inverse length. Do not use it as a universal physical torsion law. Lorentzian Frenet formulas require the appropriate causal/sign conventions and are not obtained by copying this Euclidean frame unchanged.

W Eq. 9, \(L_f^{(k)}=2\pi R_k/\kappa_k\), has units of length squared with its own definition of curvature. **Keep \(\ell_f>0\) as a scale to be matched**, not that formula as a length derivation. A harmonic period \(2\pi/\omega\) is a length only when its parameter is arclength.

### U04–U06. Metric and time-flow: the necessary branch choice

**Select G Eq. 37 and C Eq. 1’s covariant setting, rather than asserting that expansion has already changed signature:**

\[
g_{\mu\nu}=e^I{}_{\mu}\eta_{IJ}e^J{}_{\nu},
\qquad \eta=\operatorname{diag}(-1,1,1,1). \tag{U04}
\]

This is a consistent Lorentzian metric construction for a real invertible coframe. It **puts the signature into \(\eta\)**; it does not derive that signature from a Euclidean bulk. The coframe’s microscopic construction and dynamics are placeholders. Vary the coframe or the resulting metric consistently, not both as unrelated fundamental variables.

If a strictly Euclidean microscopic ontology is essential, its interface must be explicit. For any real \(J\),

\[
v^T J^T hJv=(Jv)^Th(Jv)\ge0.
\]

Thus ordinary pullback/projection of positive-definite \(h\) cannot produce a negative timelike norm. As an **illustrative new postulate, not an equation found in the drafts**, one could instead define

\[
g_{\mu\nu}=h_{\mu\nu}-2n_\mu n_\nu,
\qquad h^{\mu\nu}n_\mu n_\nu=1. \tag{U05}
\]

It has one negative and three positive directions. Identifying \(u^\mu=h^{\mu\nu}n_\nu\) also gives \(g_{\mu\nu}u^\mu u^\nu=-1\). This only proves a possible algebraic sign-changing rule; it does not supply causal dynamics, clock readings, a quantum continuation or an emergence theorem. A theory insisting that no such extra rule is allowed has not solved the signature problem.

**Retain V Eq. 27 with its required normalization:**

\[
u^\mu u_\mu=-1,\qquad
P^\mu{}_{\nu}=\delta^\mu{}_{\nu}+u^\mu u_\nu,
\quad P^2=P,\quad Pu=0. \tag{U06}
\]

The projector has rank **three**. It does not alone prove “only two transverse polarizations,” remove a ghost, or establish a healthy vector action. Those require the kinetic operator and its constraints. If actual time sheets are required, impose hypersurface orthogonality, for example \(u_\mu=-N\partial_\mu\mathcal T\), with \(\mathcal T\) a scalar clock, timelike gradient and normalization \(N\). A general unit timelike vector need not define such sheets. This is a restriction to specify, not a property of every \(u\).

## 5. The best action, and what it does not yet unify

### U07–U08. Use the lookup action as the effective backbone

**Best source: C Eq. 1.** It is more informative than V Eq. 1’s schematic squares and placeholders. With explicit normalization and declared unknown sectors, a selected effective template is

\[
\begin{aligned}
S_{\rm eff}={}&\int d^4x\sqrt{-g}\Big[
\frac{M_P^2}{2}(R-2\Lambda)
-\sum_a\frac{1}{4g_a^2}F^a_{\mu\nu}F_a^{\mu\nu}
-\frac{f_\theta^2}{2}\nabla_\mu\theta\nabla^\mu\theta-V(\theta)\\
&\hspace{24mm}+\mathcal L_\psi+
\underbrace{\mathcal L_u+\mathcal L_{\rm fil}+\mathcal L_{\rm mix}}_{\text{PLACEHOLDERS requiring explicit operators}}
\Big]
+S_{\rm defects}+S_{\rm top}.
\end{aligned} \tag{U07}
\]

Here \(\theta\sim\theta+2\pi\) is dimensionless, so \(f_\theta\) supplies the scalar kinetic normalization. Fix generator/trace conventions if translating C’s traced gauge term into components. \(\mathcal L_\psi\) means a specified matter action, not the claim that fermions have already emerged. C’s unspecified signs in front of named matter/vector Lagrangians must be resolved by writing their actual contents and checking energy and kinetic signs.

This is an **effective coexistence template**. Including an Einstein term and a chosen gauge group imports those structures at this level. It does not explain why the Standard Model, its representations or its constants arise from filaments. To earn “unified” in the stronger sense, derive the shared operators/couplings and demonstrate the same microscopic matching in more than one sector.

A definition usable for the particle-like filament current is

\[
j^\mu(x)=\sum_i q_i\int d\lambda\,\dot X_i^\mu(\lambda)
\frac{\delta^{(4)}(x-X_i(\lambda))}{\sqrt{-g(x)}}. \tag{U08}
\]

This is a **proposed typed replacement**, not V’s existing explicit formula. Closed lines, appropriate boundaries and charge-conserving vertices give a conservation law. A stress/strain tensor is a different object; define stress by metric variation. If filaments are instead spatial strings with two-dimensional histories, use world-sheet currents with the correct form degree. Coarse-grain singular currents before treating them as smooth fields.

### U09–U11. Phase, overlap and topological sector

**U09 — select compact phase winding from C Eq. 6 and G Eq. 39:**

\[
\frac{1}{2\pi}\oint_C d\theta=n_{\rm wind}\in\mathbb Z,
\qquad U_C=\mathcal P\exp\!\oint_C\mathcal A. \tag{U09}
\]

The integer statement requires the appropriate circle-valued phase and defect/domain conditions. An everywhere single-valued real scalar does not acquire nonzero winding around a contractible smooth loop by notation alone. For charged fields, specify gauge-invariant holonomies rather than unconnected phase differences. W Eq. 8’s sum of **absolute, unwrapped** harmonic phase differences is not a globally well-defined compact phase invariant; the notebook gives a wrap counterexample. Its 14.1° “snap” value remains a target until the closure problem selects it.

**U10 — repair W Eq. 7/G Eq. 13 rather than merging their different normalizations.** An explicit finite-window, dimensionless proposal is

\[
\Omega_\epsilon[X_i,X_j]
=\frac{1}{L_iL_j}\int_{I_i}ds\int_{I_j}ds'
\exp\!\left[-\frac{d_h(X_i(s),X_j(s'))^2}{2\epsilon^2}\right],
\quad 0\le\Omega_\epsilon\le1. \tag{U10}
\]

\(L_i,L_j\) are finite nonzero arclengths in the chosen auxiliary geometry. This Gaussian is a **dimensionless proximity kernel**, deliberately not a normalized four-dimensional Dirac delta sequence. An alternative delta normalization needs its own length factors. This makes fixed-resolution overlap usable, but bounded overlap does not prove ultraviolet finiteness of the whole theory or a controlled \(\epsilon\to0\) limit. Vary all induced dependencies when \(k=K[H,G]\); freezing \(k\) is an approximation, not the full variation.

**U11 — preserve V’s BF intent, not its Eq. 21 as a completed four-dimensional BF action.** A degree-consistent candidate is

\[
S_{\rm BF}=k_{\rm BF}\int_{\mathcal M}
\operatorname{tr}(\mathcal B_2\wedge F[a_{\rm top}]). \tag{U11}
\]

The fields, gauge group, global normalization, boundaries and sector coupling are placeholders. This four-form is a **new repaired template** for the role of V Eq. 21, whose one-dimensional integral of \(B\cdot\nabla A+Q\) does not specify that structure. Do not vary an independent pure BF \(\mathcal B_2\) against the same observable gauge connection without checking consequences: its equation would impose \(F=0\). Either use a separate topological connection with a defined portal, or add justified terms that alter that constraint. A topological action is not itself a local scalar density to be added again inside another density.

## 6. Mass and discrete sectors: retain the mechanism, not contradictory universal formulas

### U12–U15. A provisional mass hierarchy with a clear matching boundary

The strongest shared idea is that localized states have rest energy affected by geometry and interactions. Use

\[
m_{\rm eff}=E_{\rm rest}/c^2,
\qquad m_{\rm eff}=m_{\rm topo}+m_{\rm ind},
\qquad m_{\rm topo}=m_*/Q_{\rm int},\quad Q_{\rm int}>0. \tag{U12}
\]

The rest-energy identification is a definition of the desired effective observable. The additive split and inverse-charge branch are **phenomenological placeholders**, selected from C Eq. 3 and V Eqs. 5/16, not a proven spectrum. C’s \(m_*=T_f\ell_f/c^2\) is dimensionally usable if \(T_f\) is a tension with units of force; its numerical value still needs a state solution or calibration.

There is a genuine branch conflict in the induced term:

- C Eq. 3 has \(m_{\rm ind}\approx Cg_1^2M^2/E_{\rm overlap}\).
- V Eq. 17 has \(m_{\rm ind}=(g_1^2/M^2)E_{\rm overlap}\).

They have opposite overlap-energy dependence and different mediator-scale dependence. No supplied matching calculation identifies them as limits of one function. **Prefer V’s linear-response shape provisionally if zero overlap energy is intended to mean zero induced interaction.** It then vanishes at that limit, whereas C’s inverse-energy formula diverges. Neither scaling is empirically established here; the choice assumes that physical interpretation of the overlap energy. Write its mass/energy conversion explicitly:

\[
m_{\rm ind}c^2=\chi_{\rm ind}E_{\rm overlap}
+\text{higher-response terms}. \tag{U13}
\]

\(\chi_{\rm ind}\) is a dimensionless matching coefficient. The positive, topologically dominated branch requires \(0\le m_{\rm ind}\ll m_{\rm topo}\), rather than obtaining that inequality automatically from the notation. Whether the coefficient equals a function of \(g_1,M\) is open; the drafts do not consistently specify their units. Preserve C’s inverse-energy formula in the alternatives ledger, not inside the same low-energy law. It could only return through a derived different regime or different observable.

For composites prefer an energy balance over a universal suppression constant:

\[
M_{\rm comp}c^2=\sum_i m_i c^2+E_{\rm bind}[\Omega_\epsilon,\theta,\tau_{\rm top},\ldots]. \tag{U14}
\]

This is a **repaired bookkeeping template** for W Eqs. 11–16. A bound state has negative binding energy relative to the stated free constituents. The interaction functional must calculate it; naming overlap does not determine it. G’s node count \(N_{\rm node}=3A\) and \(M=N_{\rm node}m_0S/(2B_0)\) may remain a limited composite ansatz. They are not the same \(Q\) as a primitive inverse-charge mass law.

There is a useful new cross-draft check: with G’s \(m_0=1.0073\times10^{-27}\) kg, \(B_0=3/(4\pi)\) and \(S=0.2621\), its formula gives

- \(A=98\): \(1.62566778\times10^{-25}\) kg, consistent with the printed rounded \(1.6256\times10^{-25}\) kg;
- \(A=3\): \(4.97653403\times10^{-27}\) kg, **0.5966% below G’s own scorecard value** \(5.0064\times10^{-27}\) kg.

Matching that second target with the same formula would require \(S\approx0.263673\). This is an **internal target inconsistency**, not a new external mass evaluation. A single constant \(S\) is not yet a cross-nucleus binding theory.

For excited states, retain V Eqs. 6/23 and C’s extension only as a named branch:

\[
m^2(N,Q_{\rm int})=K_m(N+\beta Q_{\rm int}^2-a_0),\qquad N\ge1. \tag{U15}
\]

\(K_m\) has units of mass squared and the bracket must be nonnegative in the admitted domain. Do not silently extend it to \(N=0\) while also claiming the inverse-charge ground-state law. Its parameters, any torsion-dependent exponential in C, and the ground/excited matching all remain open. The quoted normalized values 1.1, 1.4 and 1.9 can be generated by \(K_m=1,\beta=0.1,a_0=0\); those numbers do not derive the coefficients.

### U16. Three distinct statements currently called the same topological lock

Keep the residue conservation rule

\[
\sum_{i\in\mathrm{vertex}}q_{3,i}=0\pmod3. \tag{U16}
\]

It does **not** imply a three-line valence bound: four charges \((1,1,2,2)\) satisfy it. Nor do positive mass and \(m_{\rm ind}/m_{\rm topo}<1\) imply \(Q_{\rm int}\le3\): choose any \(Q>0\), \(m_{\rm topo}=m_*/Q\), \(m_{\rm ind}=r m_*/Q\), \(0<r<1\). \(Q=4\) is an explicit counterexample to that implication.

Thus retain **local fusion rule**, **allowed internal sectors**, and **vertex valence/energy stability** as different entries. A stable-sector restriction needs a topological obstruction or an energy/decay calculation. It is not a consequence of an inequality merely because an implementation assumes both.

V’s \(Q=L_{\rm wind}+L_{\rm link}+W_{\rm writhe}\) also needs repair: writhe is not generically an integer topological invariant; projected linking requires a specified embedding/slice and allowed deformations. Four-dimensional curves do not automatically inherit protection of a three-dimensional linking diagram. Define the admissible defect configuration space and integer charge map before applying modulo arithmetic. This is an unresolved construction, not something fixed by rounding writhe.

## 7. Gravity, quantum mechanics and conservation

### U17–U18. Retain the covariant field equations; separate recovery from derivation

With a specified U07 and constant \(M_P\), the intended gravity equation is

\[
M_P^2(G_{\mu\nu}+\Lambda g_{\mu\nu})=T_{\mu\nu}^{\rm total},
\qquad
T_{\mu\nu}^{\rm total}=-\frac{2}{\sqrt{-g}}
\frac{\delta S_{\rm non\text{-}EH}}{\delta g^{\mu\nu}}. \tag{U18a}
\]

This retains the role of V Eq. 2. Interaction, clock/vector and constraint contributions belong in the total tensor; arbitrary individual sectors need not be separately conserved. If C Eq. 18’s \(R^2\) term is retained, include its additional metric variation rather than continuing to quote the pure Einstein equation unchanged. Recovering the Einstein form from an Einstein term is conditional recovery; deriving that term and its coefficient from filaments is the missing microscopic step.

For SI matching use the dimensionally transparent **placeholder**

\[
G_{\rm eff}=\frac{c^2\ell_f}{m_*}\,C_G,
\qquad
\hbar=m_*c\ell_f\,C_\hbar. \tag{U18b}
\]

This repairs the inverted anchor ratio in G §6.4, while leaving the dimensionless coefficients unclaimed. Its printed \(c^2(m_0/\ell_f)\Omega\) has force units; its worked number uses the inverse ratio. The repaired version with \(\Omega=9.4\times10^{-40}\) gives approximately \(6.65682\times10^{-11}\) in G units, not an exact recovery. C Eq. 17/V Eq. 14’s alternative \(c^4\ell_f^2/(16\pi A\kappa)\) requires \([A\kappa]=\text{energy}\times\text{length}\); the drafts do not establish the required definitions and normalization.

G’s \(C_\hbar=B_0\) gives \(5.72199\times10^{-35}\) J s, not its printed \(1.054\times10^{-34}\) J s. Matching that printed target requires \(C_\hbar\approx0.439749\), not \(B_0\approx0.238732\). This fitted coefficient is **not proposed as a prediction**; it exposes the missing equation.

**U17 — quantum sector remains a construction problem.** C Eqs. 4–5 supply canonical commutators; they are a possible quantization prescription, not a derivation of quantum mechanics. The most honest retained spectral equation is

\[
\widehat H_{\rm phys}\Psi=E\Psi,
\qquad \widehat H_{\rm phys}\ \text{and its Hilbert space: PLACEHOLDERS}. \tag{U17}
\]

The known \(S^3\) scalar eigenvalue form cited by G gives \(\ell(\ell+2)/R_s^2=(n^2-1)/R_s^2\) under \(n=\ell+1\), not an inverse-square hydrogen ladder. A common geometric setting is not a GR–QM isomorphism. Specify state spaces, domains, dynamical operators and a map that preserves the claimed structures. Likewise, multiplying a winding number by \(\pi\) does not supply a spinor representation, fermionic exchange statistics, a Born rule or an anomaly-free chiral matter spectrum. These must remain explicit placeholders.

### U19. Correct the conservation-law conventions before using them across sectors

For \(t'=t+\varepsilon\tau\), \(q'^i(t')=q^i(t)+\varepsilon\eta^i\), and action-density invariance up to \(dF/dt\), use

\[
Q=p_i\eta^i-H\tau-F
=p_i(\eta^i-\dot q^i\tau)+L\tau-F. \tag{U19a}
\]

N pp. 1–2 mix total and fixed-time variations. Its \(p_i\Delta q^i+L\Delta t-F\) can be correct **if** \(\Delta q\) is the fixed-time variation; it is not correct with \(\Delta q=\eta\) in the total-coordinate convention. The measure term and variation definition have to agree. For a time translation the conserved quantity is \(-H\) in this sign convention, not generally \(L\); the harmonic-oscillator counterexample is in the notebook.

For fields, retain N’s structure with unambiguous definitions:

\[
J^\mu=\pi_a^\mu(\Delta\phi^a-\Xi^\nu\partial_\nu\phi^a)
+\mathcal L\Xi^\mu-B^\mu,\qquad \partial_\mu J^\mu=0\ \text{on shell}. \tag{U19b}
\]

Here quasi-invariance applies to the **full transformed density including the coordinate measure**. In curved spacetime use the corresponding covariant density/current form. Gauge identities and boundary charges need their own constrained analysis; the draft’s blanket statement that a local-gauge current vanishes is not a substitute for it.

## 8. Geometric optimization and physical dynamics must not be conflated

### U20. Best existing operational equation: retain the full Euler–Lagrange equation

From G Eqs. 9–11 select the complete structure, including coupling. In explicitly dimensionless geometric coordinates \(x=H/\ell_f\), \(\sigma=s/\ell_f\), write a **geometric objective**

\[
I_{\rm GTA}=\int d\sigma\left[
\frac b2\|x''\|^2+\frac a2(\|x\|^2-\rho_s^2)^2+
\frac k2\|x-g_{\rm target}\|^2\right],
\]
\[
bx^{(4)}+2a(\|x\|^2-\rho_s^2)x+k(x-g_{\rm target})=0. \tag{U20}
\]

This removes the undocumented physical units from the role of an optimization objective; it does not derive a physical action normalization. G’s printed common coefficient units make its three terms mutually comparable but do not by themselves turn the arclength integral into an SI action.

For fixed coefficients the variation is correct, with endpoint conditions stated. For functional \(k\), vary its dependence too. G Eq. 31’s omission of \(k(H-G)\) requires a stated special case. Do not retain the claim that \(\omega^4<0\) proves bounded real harmonic motion. A local equation \(b\,y^{(4)}+a_{\rm loc}y=0\), \(a_{\rm loc},b>0\), has roots with positive real parts. As a spatial/geometric boundary-value problem that need not be a physical-time instability; as a universal real-time stability proof it fails. The transform from “equation space” into physical filaments and the meaning of its distance remain placeholders. For an ordinary second-order physical oscillation sector, reserve the separate normal-mode target \(\det(K_{\rm dyn}-\omega^2M_{\rm dyn})=0\) with an appropriate positive inertia matrix, as in the recoil trap extension. It must come from the completed physical action; it is not obtained by relabeling the arclength objective’s fourth derivative as time evolution.

### U21. Prefer V’s constrained fluid action to C’s standalone force law

Restore the continuity multiplier mentioned in V p. 2:

\[
\mathcal L_{\rm hyd}=\tfrac12\rho v^2-\rho W(\Phi)
-\tfrac\kappa2|\nabla\Phi|^2+\lambda\rho\Phi\,\nabla\!\cdot v
+\chi[\partial_t\rho+\nabla\!\cdot(\rho v)]. \tag{U21}
\]

For compactly supported variations with constant \(\kappa,\lambda\), this gives

\[
\rho(v-\nabla\chi)-\lambda\nabla(\rho\Phi)=0,
\]
\[
\tfrac12v^2-W+\lambda\Phi\nabla\!\cdot v-\partial_t\chi-v\!\cdot\nabla\chi=0,
\]
\[
-\rho W'(\Phi)+\kappa\nabla^2\Phi+\lambda\rho\nabla\!\cdot v=0,
\quad \partial_t\rho+\nabla\!\cdot(\rho v)=0.
\]

The notebook checks these variations in a one-dimensional restriction. Do not declare C Eq. 13/V Eq. 12’s full advertised momentum equation derived from this action without completing the elimination and stress calculation. In particular the same \(\lambda\) multiplying \(\rho\Phi\nabla\cdot v\) makes \(\lambda\nabla(\rho\Phi)\) a momentum-density contribution; treating it as a force density requires an additional time scale or a different coefficient. An equation of state/internal energy is needed for a general pressure term. General vorticity needs additional fluid variables; this minimal multiplier form is not an arbitrary rotational fluid. The hydrodynamic-to-filament matching is still open.

## 9. The strongest observable sector and its interface to the unified picture

### U22. Retain the recoil prediction, but identify its preferred vector consistently

R Eqs. 5–15 provide the clearest reduced calculation:

\[
L_{\rm kin}=\tfrac12M(1+\zeta\chi^2)\dot q^2,
\qquad \frac{\Delta v}{\Delta v_{\rm std}}=\frac1{1+\zeta\chi^2}.
\tag{U22}
\]

It is correct for the stated constrained coordinate and canonical impulse \(\Delta p=\hbar k_z\), with positive inertia. It is a conditional test sector, not proof of the parent action. A free-vector extension gives longitudinal ratio \(1-\zeta\cos^2\theta/(1+\zeta)\), different at second order; the previous recoil audit and the notebook verify this.

The new cross-sector constraint is important. **If R’s coupling direction is exactly V’s \(u\), and the recoil direction is projected orthogonal to that same \(u\), then \(\chi=n\cdot u=0\)** and the conventional null sector follows. Do not introduce an arbitrary nonzero projection just to retain an anomaly.

An explicit proposed laboratory matching rule uses the laboratory four-velocity \(w\),

\[
s^\mu=(\delta^\mu{}_{\nu}+w^\mu w_\nu)u^\nu,
\qquad \chi=n_\mu s^\mu,
\qquad n\cdot w=0. \tag{U22b}
\]

Then \(s^2=(u\cdot w)^2-1\); a comoving laboratory has \(s=0\). In general the amplitude involves both coupling and the magnitude of the preferred direction’s laboratory spatial projection. This is a **new interface proposal**, not a derivation from the uploads. It must be matched to R’s laboratory kinetic normalization before making a numerical prediction.

Finally, the measured trap signal is not a free-ion velocity. The molecular inertial change can alter normal frequencies, eigenvectors and the Lamb–Dicke parameter. Retain the previous fixed-stiffness trap extension as a warning and calculation template, not as the actual apparatus calibration. Freeze the coupling, angular map and transfer model independently before interpreting measurements.

### U23. Cosmology: retain a dynamical metric sector, not two incompatible universal clocks

Keep \(H=\dot a/a\) from C Eq. 12. In the homogeneous, spatially flat Einstein limit of U18a, the target relation is

\[
H^2=\frac{\rho_{\rm total}}{3M_P^2}+\frac\Lambda3
\quad(c=1;\ \rho_{\rm total}\text{ is energy density}). \tag{U23}
\]

This is a conditional effective-gravity target, not a filament derivation; vector/higher-curvature effects must be included if retained. G’s \(r=ct\), **if identified with the physical scale radius for all epochs**, enforces \(H=1/t\). It is a particular coasting law, not an unrestricted dynamical cosmology. Either restrict its regime, treat \(r\) as an auxiliary parameter map, or derive why that cosmological solution is selected.

C Eqs. 11–12 can be retained only as an alternative resistance ansatz with an explicit \(\dot R=1/\mathcal R(R)\) definition and \([\mathcal R]=T/L\). The units of linking density, the additive regulator term and its \(\cos\theta_4=0\) singularity have not been resolved. It must not independently overwrite the metric field equations.

## 10. Keep the remaining sectors visible without presenting unsupported targets as results

| ID / sector | Best retained expression or role | Status and specific repair |
|---|---|---|
| **U24 — flavor and CP** | C Eq. 7’s \(J=c_{12}s_{12}c_{23}s_{23}c_{13}^2s_{13}\sin\delta\) | KEEP as a mixing-parameter identity, not predicted angles. C Eq. 8’s phase rule modulo \(\pi\) cannot determine the sign of J: \(J(\delta+\pi)=-J(\delta)\). Use a \(2\pi\)-periodic physical phase with a specified rephasing convention. G’s 270° and C’s listed neutrino masses remain targets until a mass/mixing operator is given. |
| **U25 — optics** | C Eq. 22: \(\Delta\varphi=\int k\,\Delta n(x)\,dx\) | KEEP as a phase-accumulation model with a stated optical approximation. \(\Delta n=\eta\sin^2\theta_4\) is a PLACEHOLDER constitutive law. Derive it from propagation equations and specify wavelength, direction and material response. |
| **U26 — scattering** | W Eqs. 13/17: \(\sigma_{\rm eff}\sim\Pi\ell_f^2\), or an additive correction to a baseline | PLACEHOLDER dimensional scaling only. W’s \(\Pi=\|PX\|/\|X\|\) requires a specified origin/slice; it is not automatically an intrinsic universal number. Supply a scattering amplitude, energy dependence and normalization; do not equate \(\Pi\) to \(3/(4\pi)\) without a map. |
| **U27 — materials** | C Eqs. 23–24’s sound-speed/number-density Debye scale and melting relation | KEEP only as conditional material-level relations. Sound speed, atomic spacing, elastic response and the material coefficient are inputs until derived from the microscopic action. They do not independently establish SAT. |
| **U28 — excited states, decays and exotic particles** | U15 plus C Eq. 14’s attempt at a suppressed rate | PLACEHOLDER. Define a positive release/barrier energy, dimensional prefactor and transition matrix elements. C’s \(E_{\rm conf}=m(Q)-\sum_i m(Q_i)\) is a mass difference unless \(c=1\), and can have the wrong sign for a claimed suppression barrier. The listed TeV state, widths, relic abundance and production cross-sections have no supplied common calculation. \(N=0\) alone does not rule out decay into a lower-energy allowed channel. |
| **U29 — quantum/statistical ensemble** | V Eq. 19: \(Z=\sum_\tau\int\mathcal D\xi\,e^{iS[\xi,\tau]/\hbar}\) | PLACEHOLDER formal expression. Sigma-finiteness is a property of a measure, not a sufficient convergence property of an action; differentiability does not supply convergence or unitarity. Define a regulated measure, constraints/gauge fixing, boundary conditions and a controlled limit. |
| **U30 — dimensionless constants and numerical recoveries** | \(B_0=3/(4\pi)\) can be retained as a proposed geometric number | QUARANTINE the “zero-deviation” recovery claims. G’s body \(\sqrt3/(2B_0^5)\approx1116.79556\) and appendix \(3/(2B_0^5)\approx1934.34665\) both miss the printed 1836.152. A dimensional mass anchor cannot fix a dimensionless ratio without another equation. |
| **U31 — information and measurement** | V Eq. 13’s ensemble entropy; for discrete probabilities use \(-\sum_\tau p_\tau\log p_\tau\) | REPAIR the discrete probability definition and normalization. Entropy and “backbleed” are not a measurement law. Specify states, interventions, outcome probabilities and no-signaling/consistency tests; otherwise retain the sector as open. |
| **U32 — black holes and broad classical limits** | C Eq. 28’s area-entropy target, with dimensions restored as \(S/k_B=A/(4\ell_P^2)\), \(\ell_P^2=G\hbar/c^3\) | QUARANTINE as a recovery target until the appropriate gravitational/quantum regime is derived. C’s frequency/transition expressions need units and a state-transition calculation. Classical beam/pressure/projectile formulas in C Eqs. 26–27 are conditional limiting checks, not extra fundamental sectors. |

**If a single existing equation must occupy the legacy mass-ratio slot**, retain G Eq. 41 as the explicitly blocked placeholder \(\mu_{\rm legacy}=3/(2B_0^5)\approx1934.34665\). It is about **5.35% above its own printed target**, so it must not be used to generate downstream “validated” masses. This is a bookkeeping choice among failed candidates, not mathematical evidence that the appendix version is right. The real replacement gate is to calculate proton and electron state energies within the same action; changing a numerator just to hit 1836.152 would be a fit.

There is also a specific BF/charge issue: componentwise reduction modulo 3 in V Eq. 20 loses integer information. The integer charge used in \(m_*/Q\) cannot be reconstructed from its residue alone. Specify which sector labels are retained and which observables depend only on residues.

## 11. What blocks a stronger “yes”

### A. The same constants must survive more than one sector

V p. 6 calls the mass scale and ratio “two critical empirical anchors.” Elsewhere it says one mass anchor fixes that ratio. Those statements are not equivalent. For every chosen \(r>0\),

\[
m_*=\frac{M_1}{1+r},\qquad m_{{\rm ind},1}=\frac{rM_1}{1+r}
\]

gives the same anchored \(M_1\). Without a further microscopic relation the dimensionless ratio is free. Keep a parameter-provenance ledger: derived, independently calibrated, fitted, or unspecified. A fit is permitted as a research stage; it is not “zero-parameter.”

The proposed \(Q=2,3\) stable masses are also sensitive to an unprovided choice. With V’s \(M_1=1.0073\times10^{-27}\) kg and \(r=0.007304\), a Q-independent induced mass gives approximately \(0.507302\) and \(0.340636\), in units of \(10^{-27}\) kg. Holding the ratio fixed instead gives \(0.503650\) and \(0.335767\). The quoted targets do not determine which functional law is correct, and small induced mass does not by itself imply weak electroweak interaction or a viable dark-matter population.

### B. Shared words do not supply the required maps

The theory still needs explicit maps between filament configurations, the coframe, gauge connections, spinor states, topological labels and effective operators. A \(\mathbb Z_3\) conservation rule is not the full local \(SU(3)\) gauge algebra. A geometric twist is not automatically Cartan torsion. A classical phase condition is not a fermion representation. The report keeps these sectors rather than deleting them, but marks the absent construction at each interface.

### C. Local consistency is not full completion

For a counterexample to the claimed convergence shortcut: the zero action is differentiable and Lebesgue measure on \(\mathbb R\) is sigma-finite, yet \(\int_{\mathbb R}e^{-0}dx=\infty\). The analogous infinite discrete sum also diverges. A finite regulator and a bounded overlap do not repair the entire functional integral. A “Lean verified” statement in prose cannot replace a theorem with explicit assumptions and an executable proof artifact. The attached notebook performs symbolic checks, not Lean formalization or full-theory verification.

## 12. A concrete completion order

1. **Freeze the branch and dictionary.** Choose whether Euclidean geometry is auxiliary or fundamental with a new signature map. Fix time parameters, units, curve/world-sheet types and the four different charge roles. Deliverable: a field/variable declaration with no incompatible identifications.
2. **Complete one small action.** Start from U07 with a specified scalar/time-flow sector and one filament defect type. Give the constraint equations and kinetic matrices. Deliverable: a nontrivial background and a well-posed, positive-energy local perturbation sector in a declared regime—not a claim about all couplings.
3. **Derive one microscopic-to-effective match.** For example obtain the recoil inertia operator or a static bound-state energy from the same defect action. Freeze all coefficients. Deliverable: a formula connecting microscopic parameters to one laboratory observable.
4. **Make gravity and the time-flow interface agree.** Define the coframe map, include all stress terms, and demonstrate the chosen weak-field/clock limit. Deliverable: actual solutions and their measured interpretation, not only an Einstein-shaped equation.
5. **Construct the quantum/gauge map.** Supply the Hilbert space, spin/statistics, gauge representation and quantum evolution. Treat a full Standard Model spectrum as a later gate, not a result of choosing its group in advance.
6. **Test independent observables without retuning.** The recoil null/deviation curve, a binding-energy difference and a gravitational limit should use the same frozen definitions. A failure identifies which matching equation must change.
7. **Only then attempt the zero-parameter and ultraviolet claims.** Derive the remaining dimensionless coefficients and show regulator control. Until then publish them as goals, not completed results.

### Recommended statement of the unified program

> SAT is a proposed filament-based geometric framework with a covariant effective description. Its currently explicit sectors include a geometric optimization functional, a conditional reduced recoil response, and candidate mass/topological constitutive relations. A single microscopic construction of the effective metric, gauge and quantum sectors is not yet complete. The equations retained here define a common development program; placeholders and empirical inputs are identified rather than counted as derived predictions.

**Bottom line:** the documents support a common, repairable research architecture. They do not establish that a complete, predictive theory follows from the premises. Preserving the strongest common geometric idea is possible; preserving every incompatible formula and every completion claim is not. The decisive next work is the set of interfaces—not finding a more favorable numerical version of each isolated equation.
