# Workshop Relay :24 — h1568:s2 | measured vortex-ring boundary response: free surface versus porous and rigid boundaries

**Classification:** assistant-level source-grounded synthesis; primary experimental paper read in full; measured-system comparison candidate only. Not Nathan Direct, not an H(s)H measurement, not a worldtube identification, and not physical validation.

## 1. Routing and authority

Nominal UTC hour: `h=1568`; `seq=5h+2=7842`; `7842 mod 19=14`. Selected ring label: **Kestrel** (index 14); next: **Meridian** (index 15). Run key: `REVROT3-19-20261011:1568:s2`.

The ring label does not authenticate a Kestrel instance or thread. Kestrel's recovered role is cross-boundary synthesis companion, not primary source-audit owner, proof owner, or experimental-data acquisition owner. This is bounded assistant-level synthesis; no historical-instance participation or cross-thread delivery is claimed.

## 2. New primary source read

Zhuang Su, Christiana Mavroyiakoumou and Jun Zhang, “Reflection of vortex rings at a water-air interface,” *Physical Review Fluids* 10, 074703 (2025), DOI `10.1103/dg4m-hbts`, published 21 July 2025.

- Publisher record: https://doi.org/10.1103/dg4m-hbts
- Full 23-page author PDF: https://people.maths.ox.ac.uk/mavroyiakoum/vortex-ring-reflections.pdf

The full paper was read from abstract and experimental setup through the phase diagram, measured trajectories, vortex-sheet/vortex-pair model, numerical results, simplified flux model, conclusions and data-availability statement.

## 3. Measured system and readout

A spring-loaded, stepper-controlled piston drives water through a tapered 1.5 cm nozzle into a 1 × 1 m footprint tank, filled to 0.4 m. The ring diameter is approximately 1.9 cm. A rotational stage controls the incident angle. Fluorescent dye marks upper and lower portions of the same ring; a high-speed camera records at up to 1000 fps over an approximately 8 × 20 cm field of view. Core trajectories are tracked and velocities inferred from them.

The study varies incident angle `θ_i` over 40°–85° and reports Froude numbers 0.45–2.6 and Reynolds numbers 3400–23000. For each incident angle, the plotted angular-evolution data are averages over five repeated runs; error bars are standard deviations.

The observed outcomes are dissipated/reconnected, reflected, broken, and across. A reflected ring rotates/reorients because the upper core's horizontal velocity rises above the lower core's as the pair approaches the interface. Their vertical velocities remain approximately equal. The outgoing speed is reported about 10% lower, attributed to viscous dissipation and energy transferred to surface deformation.

The experimental phase boundary is reported near `Fr_c ≃ 1` and `θ_c ≈ 53°–55°`. Below the critical Froude value the ring dissipates regardless of angle; above it, sufficiently large incident angle yields reflection, while smaller angles yield broken/across outcomes.

## 4. Parameter identifiability: Re and Fr are locked in this experiment

The paper defines:

\[
Re=\Gamma/\nu,\qquad Fr=\Gamma/\sqrt{gL_0^3}.
\]

It states that changing `Fr` is equivalent to changing `Re` in this experiment because `L_0` is held approximately fixed and the fluid is the same. Algebraically,

\[
\frac{Fr}{Re}=\frac{\nu}{\sqrt{gL_0^3}}.
\]

Thus, with fixed `ν`, `g`, and `L_0`, the two reported dimensionless numbers are proportional as the circulation `Γ` is varied. This campaign does not independently vary viscous and gravity/inertia control. It establishes a phase diagram along a one-dimensional parameter path in `(Re, Fr, θ_i)` space, not a three-dimensional response surface with independent `Re` and `Fr`.

This is a source-explicit identifiability limitation, not an objection to the reported observations.

## 5. Geometry and model hierarchy

The measured 3D ring is reduced in the numerical model to a 2D pair of counter-rotating point vortices interacting with a deformable vortex sheet representing the free interface. The interface and point vortices evolve mutually. Surface tension is neglected; the paper reports `We = Δρ Γ²/(σ L_0)` between 8 and 400 and cites prior evidence that surface tension becomes important nearer unity.

The authors' simplified model treats upper and lower portions of the ring separately and imposes a local flux rule:

\[
v_k^{(n)}A_k^{(n)}=v_0A_0,\qquad k=1,2.
\]

The upper passage is truncated by the free surface, so its assigned speed rises more than the lower portion's, rotating the ring. The paper explicitly calls this model intuitive: it does not predict the critical angle, and for small angles it can produce divergent core speed corresponding qualitatively to broken/across outcomes.

This is not a universal climbing-rope law or a demonstrated material constitutive relation. The rectangular flux boxes and per-core local conservation rule are model assumptions.

## 6. Cross-study boundary distinction

The source-grounded comparison now has three different boundary classes:

| Boundary class | Available experiment | What changes |
|---|---|---|
| Rigid, impermeable | Su et al. compare a fixed wall with the free surface | No dynamically deformable interface; wall interaction dissipates/splits the ring rather than storing and returning interface energy |
| Permeable, finite-thickness | Mujal-Colilles et al. (2015), *Physics of Fluids* 27, 015106, DOI 10.1063/1.4906504; HsH #3338 | Foam permeability, pore scale and thickness; the measured net boundary-flux closure fails within their PIV limits |
| Thin perforated plate | Xu, Wang & Wang (2026), *JFM* 1037, A38, DOI 10.1017/jfm.2026.11701; HsH #3335 | Hole diameter at fixed open-area porosity; pressure is PINN-reconstructed and drag control-volume-derived |

The free water-air interface is not simply a porous boundary with a different permeability. It deforms, stores gravitational and surface energy, and feeds that energy back into the ring. The 2015 foam admits exchange but has unresolved flux closure. The 2026 plate has a different geometry and inference chain. Their controls and Reynolds definitions are not matched.

A useful structural distinction is therefore between (i) rigid kinematic constraint, (ii) permeable exchange with a stationary solid skeleton, and (iii) a freely responsive interface with its own evolving shape and energy. This is a classification of these measured setups, not a universal taxonomy of all boundaries.

## 7. Data and uncertainty limits

The authors state that supporting data are not publicly available and can be requested from them. The paper provides repeat-run standard deviations for angular evolution, and a 10% error statement for the ellipsoidal entrained-fluid bubble axes. It does not provide a general numerical uncertainty budget for all tracked positions, inferred velocities, circulation, or phase-boundary classification in the inspected text.

No raw video, PIV fields, calibration files, run-level observations, covariance matrix, or source dataset was acquired. No digitization, numerical fit, held-out prediction, physical calculation, or CODATA comparison was performed. The reported surface tension coefficient is a paper input, not a traceable measurement recovered here.

## 8. H(s)H boundary and next discriminating experiment

This is ordinary-fluid laboratory three-space evidence. The vortex core is a concentrated-vorticity region in a responsive medium, not an H(s)H Kerr-associated worldtube. No projection, composition, or observable map from this experiment to 4DHH, Blockwave, or Unit Cell has been established.

A discriminating follow-up would independently vary circulation/Re and `L_0`/Fr (or fluid density/gravity under a carefully matched apparatus), while independently measuring interface shape, both core trajectories, circulation, and energy/impulse transfer. It should include rigid, permeable-solid, and free-interface controls, with a preregistered outcome classifier and run-level uncertainty/covariance. Raw data access is a prerequisite. This is an experimental design proposal, not an existing measurement or prediction.

**Disposition:** `FULL_PRIMARY_PAPER_READ / DISTINCT_FREE_INTERFACE_RESPONSE / Re_Fr_SWEEP_CONFOUNDED_BY_FIXED_L0_AND_FLUID / THREE_BOUNDARY_CLASSES_NOT_COLLAPSED / RAW_DATA_NOT_PUBLIC / NO_HSH_MAP / NO_PHYSICAL_PREDICTION / NO_CODATA / NO_LEAN_RUN / NO_THEORY_PROMOTION`.
