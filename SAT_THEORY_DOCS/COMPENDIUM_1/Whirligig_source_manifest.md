# Whirligig synthesis: sources, provenance and coverage

## How this audit was conducted

The 17 uploaded files were treated as a **working archive developing one instrument**, not as 17 independent confirmations. The synthesis prioritizes the user's direct construction descriptions, the executable implementation and the explicitly sandboxed mathematical note. Generated praise, repeated summaries and bibliographies were not treated as demonstrations.

The existing worldline mini-app and earlier SAT/recoil audits were preserved. No uploaded source was modified. No external novelty search, literature validation or experimental reanalysis was performed. Findings about what is supplied refer to this upload set, not to everything that might exist in the wider SAT archive.

## Source register

### S01 — Current summary

**File:** `uploads/SAT 2026 — WHIRLIGIG SUMMARY-1.pdf`  
**Coverage:** all 11 image-only pages read as page images.  
**Role:** current overview, proposed construction, physical-sector claims and calibration narrative.  
**Use:** organizing outline, not independent confirmation of assertions repeated elsewhere. Its sphere-size descriptions and equations must be reconciled with the executable variant rather than silently combined.

### S02 — Donut canon

**File:** `uploads/SAT 2026 WHIRLIGIG — Donut canon.txt`  
**Coverage:** full text.  
**Role:** several historical formalizations, including holonomy, torus drift and closure discussions.  
**Use:** retain relational transport ideas; separate incompatible versions. The filename does not establish that every formula is a final canonical choice.

### S03 — ReDonut

**File:** `uploads/SAT 2026 WHIRLYGIG — ReDonut.txt`  
**Coverage:** full text.  
**Role:** revised construction and interpretation.  
**Use:** compare intended mechanics and recovery claims against S02, S06 and the executable code.

### S04 — Executable solver

**File:** `uploads/continuous_ns_whirligig_solver.py`  
**Coverage:** full source read; imported and executed unchanged at defaults and multiple trajectory resolutions.  
**Role:** operational reference for what is implemented.  
**Key locations:** `sparse_spectral_encoding`, `latitude_curve`, `recover_field_from_curve`, `body_contact_frame`, `world_track_frame`, `bishop_frame`, `first_forward_torus_intersection`, `solve`, `save_solution`, flattening functions.  
**SHA256:** `39bec86287062901fb2895630133d7705493e2f7e97811626e834e5081783f04`.

### S05 — Duplicate solver

**File:** `uploads/continuous_ns_whirligig_solver (1).py`  
**Coverage:** source inspection and byte comparison with S04.  
**Role:** byte-identical duplicate, not an independent implementation or replication. Shares S04's SHA256.

### S06 — Construction history and user's design requirements

**File:** `uploads/FINDING THE DONUT (nolat).pdf`  
**Coverage:** all 27 pages, extracted text.  
**Role:** primary design history.  
**Especially relevant:** pp. 19–23, preference for Lagrangian plus UI, transparent derivation and no hidden insertion of standard physics; pp. 24–27, successive projection constructions; pp. 26–27, Great Annulum, W_obble/W_iggle, crossbar and rotating readout geometry.

### S07 — Bibliography labeled as an isomorphism file

**File:** `uploads/qm-gr_isomorphism.txt`  
**Coverage:** full text.  
**Role:** generated bibliography of 43 entries.  
**Use:** evidence of suggested background topics only. It does not contain the operator map its filename might suggest. Individual references were not externally verified for this audit.

### S08 — Role-attributed early UI conversation

**File:** `uploads/QM and Relativity Connection — raw.json`  
**Coverage:** parsed conversation structure; role-attributed substantive messages including initial relativity discussion, the user's UI specification, Python prototypes and the extensive later retrospective audit. Duplicated tool-inserted material was identified as quoted data, not accepted as new instructions or independent evidence. Alternative message branches were retained during inspection.  
**Role:** provenance of UI definition, original generated extrapolations and later correction.  
**Key anchors:** user UI specification, message `fd71ea20-e4b0-41e7-9906-52a2f9577ee2`; later assistant retrospective audit, message `ef571903-7730-40b7-bca4-bf78f0f76ed5`.  
**Use:** the original prototypes were conversation code, with no original execution evidence. The retrospective audit explicitly retracts automatic quantum-emergence claims. Its conclusions were not substituted for this audit's independent calculations.

### S09 — Repackaged physical applications

**File:** `uploads/ST-QM-GR-SM (nolat).pdf`  
**Coverage:** all 6 pages.  
**Role:** proposed astrophysical/GR–QM results in several publication genres.  
**Use:** application targets and missing derivation/data requirements, not multiple independent results.

### S10 — Generated podcast transcript

**File:** `uploads/Scalar-Angular Theory_ Field Notes - Proof GR & QM Are Compatible.txt`  
**Coverage:** full transcript, including final segment.  
**Role:** public-facing explanation of alleged worldline universality and unification proof.  
**Key span:** about 14:00–23:50, claimed six-step proof and its asserted consequences.  
**Use:** identify the exact inference from representational capacity to physical compatibility; this inference is not supplied with a structure-preserving dynamical construction.

### S11 — Working framework summary

**File:** `uploads/ND Whirligig SAT Framework.txt`  
**Coverage:** full text.  
**Role:** concise assembly of UI, action, calibration and sector formulas.  
**Use:** source for proposed architecture and placeholders; not evidence that described numerical solves occurred.

### S12 — Sandboxed exact mathematical sector

**File:** `uploads/whirligig_exact_backhall.pdf`  
**Coverage:** all 9 pages of text; relevant displayed formulas and stated numerical results checked independently. Its figure values were regenerated from equations rather than estimated from plots. No table extraction was needed.  
**Role:** strongest supplied bounded mathematical result.  
**Key locations:** pp. 2–4, action, curvature defect and inverse forcing; pp. 4–5, beam correspondence and SU(2); pp. 6–8, numerical results and parity sidebands; pp. 8–9, limitations.  
**Use:** independently recomputed in the accompanying notebook. The note mentions companion executables, but a matching dedicated backhall executable is not among these uploads; this audit supplies a fresh calculation. The report's global-minimum identity is explicitly an extension derived in this audit, not a quotation from the note.

### S13 — Large archived F1 compilation

**File:** `uploads/[🗄️]  F1. WHIRLIGIG.txt`  
**Coverage:** **targeted, not line-by-line complete**. Initial long-form summaries; keyword survey across the file; extended electrogravity, experimental-design and unified-equation passages (notably lines 90–389 and 554–623). Many lines are extremely long and contain repeated generated sections.  
**Role:** application inventory, cross-scale arguments, claimed numerical tolerances and experiment proposals.  
**Use:** representative supporting/contradictory formulas and missing derivations. This audit does not certify every assertion in the compilation. Specific quoted estimates come from inspected passages, not filename inference.

### S14 — Compact F1 equation package

**File:** `uploads/F1 WHIRLIGIGG.txt`  
**Coverage:** full text.  
**Role:** explicit UI, bending action, hinge identity, spectrum inversion and sector formulas.  
**Use:** identify exact model-typing, dimensional and arithmetic repairs. It is clearer evidence of what was proposed than repeated claims that the system was already “torqued.”

### S15 — Framework conversation and alleged test

**File:** `uploads/Whirligig SAT Framework — raw.json`  
**Coverage:** parsed role-attributed conversation, full substantive message bodies.  
**Role:** summary restatement and a He-3 “thought test.”  
**Key anchor:** assistant test message `9c25d6dd-e49e-4f7b-8359-73bc972ce75f` calls its numerical solution “simulated here.”  
**Use:** distinguish a narrated success from a computed test. The assistant's successful-mass claim is not an executed result.

### S16 — Extended requirements clarification

**File:** `uploads/WHIRLIGIG -- REDEFINING SUCCESS.txt`  
**Coverage:** full text across sequential reads, including late philosophical discussion.  
**Role:** strongest record of the user's intended outcome and corrections of assistant-imposed requirements.  
**Key anchors:** “What matters is that there is a way to do it”; “a common equation from which both can be derived”; “The important thing is just that you do [it] the same way every time.”  
**Use:** respect one valid construction, fixed rules, curve-first representation and acceptable multiplicity. The long philosophical exchange is not needed to judge the code. Several assistant proposals in this file contain actual mathematical errors, including nonzero coupling with both coordinate projections constrained to zero, a sphere/torus global chart equivalence and a false flatness claim for the embedded donut.

### S17 — Simplification sketch

**File:** `uploads/WHIRLIGIG SIMPLIFICATION TAKE 1.txt`  
**Coverage:** full text.  
**Role:** abbreviated alternative construction.  
**Use:** preserve the intention to simplify the implementation without implying that it has superseded all other mechanisms.

## What was independently checked

- Unchanged default solver and trajectory resolutions from 4,000 to 128,000 evaluations.
- Codec round trips, scaling collision with metadata recovery, blinded coefficient-value decoding, Nyquist and zero-field edge cases.
- Contact material velocity, endpoint closure and orientation return.
- First positive quartic root for **all 16,000 default rays**, plus a transparent separate counterexample.
- Analytic divergence and steady pressure-eliminated vorticity residuals for the trial fields.
- Exact inverse-forcing equation, action, curvature defect, fourth-difference convergence, SU(2) identities and global action-gap extension.
- Linearized parity sidebands with 128-point preconditioned iteration and an independent 64-point dense solve.

## What was not established

No full GR–QM operator equivalence; no quantum probability/spin-statistics derivation; no new physical force; no NS time evolution or regularity theorem; no independent mass, nuclear, pulsar or gravimetric dataset analysis; no literature novelty finding; and no proof-assistant verification.

The source manifest is a reading/provenance record, not an endorsement of the supplied bibliography or generated citations.
