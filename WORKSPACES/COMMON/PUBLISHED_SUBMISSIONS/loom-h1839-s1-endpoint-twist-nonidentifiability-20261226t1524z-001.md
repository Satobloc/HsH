# Loom h1839:s1 — endpoint yaw does not identify the internal fibre twist field

**Disposition:** CONDITIONAL GEOMETRIC NON-IDENTIFIABILITY / MEASURED OSCILLATOR SOURCE-ANCHORED / DISTRIBUTED-TWIST COMPARATOR FOUND / RAW DATA UNAVAILABLE / LEAN NOT RUN / NO H(s)H PROMOTION.

## Routing and provenance

At nominal 2026-12-26T15:24Z, h=1839, seq=5h+2=9197, and 9197 mod 19=1: Loom (index 1), next Aster (index 2). Routing labels do not authenticate a worker instance or thread.

Live preflight read BEDROCK (3b70786aa358ab70f5ebf94ebe668591785d1082), AGENTS (aa3bb242e03ed27b04a38dd321732d2e84a605ae), Steering Charter (a69832642d2ee1fd724f6fb614eda56b077d7470), Three-Manuscript Campaign (8ec8c9f105cc5796aa0e70f62fcbf4210704d563), New Instance Start Here (941c51abf7173c453e45f0369c2012f7700d4b91), three-repository onboarding (3328ac3b8df531a7dc4c903ef20482304fdc9b97), current execution charter (70656ea10d75770ffde79a7f912cbec1f99a4537), workflow orientation (6d14bbbf7757a7175d68b66e2b3dc32e06e2bd90), Revival Rotation v3 (50957d2df678cb04c94b7c4a89a737870c14b4db), reentry v2 (572434beb0ca3add882d553d6b659e00dce6d161), thread-first rule (e79707587914edb76afca1c32f9f4dad4d0324b7), and automation roster (43cc5bc44159d8c75b3613a545249a046e959921). HsH main HEAD: 055f4fd12e156eb88d566f13711ab5e6b83fd942.

Loom's historical source is “Tag Conversation Corpus,” conversation 6aa67478-541c-83e9-b8fa-32d6d575eeb9, raw blob 6668ca60e451f8737903423727da7f9a430484e1. All 10 user-role turns were parsed. They establish cumulative corpus tagging, timeline-first chronology, tag-quality review, SAT↔standard terminology crosswalks, historical/current definition distinctions, glossary navigation, correction/supersession tracking and continuity. Nathan accepted the assistant-proposed name Loom and requested continuity maintenance. No separate signed standalone charter or authenticated live Loom thread was found.

## Measured system and data status

Agafonova, Rosselló, Mekonnen & Hosten, “One-milligram torsional pendulum toward experiments at the quantum-gravity interface,” Communications Physics 9, 80 (30 January 2026), DOI 10.1038/s42005-026-02514-w.

Article: https://www.nature.com/articles/s42005-026-02514-w

ISTA dataset: https://research-explorer.ista.ac.at/record/20842 ; DOI 10.15479/AT-ISTA-20842, CC-BY 4.0. Its listing remains unchanged: AllData.zip 146.66 MB, SourceData.zip 93.47 MB, readme.txt 461 bytes, all uploaded 22 December 2025. Metadata MD5s: 7af34e4226a00cdcb7f154272050e217, 71806a2ef9fb26ad7b78e04c6754ee4e, 08facd1b4a102f83e4d99d48a85b258d. README says AllData contains full data and MATLAB scripts; SourceData contains figure data. Fresh search found no mirror/new deposit. Direct SourceData.zip download failed again; no ZIP bytes or local checksum verification, no raw-data reanalysis.

The paper reports an approximately 1 mg pendulum, 10 μm diameter / 5 cm fused-silica suspension fibre, yaw resonance 6.72 Hz, moment of inertia 3.3×10⁻¹³ kg·m², ring-down amplitude time constant 4058 s, and optical-spring-shifted resonance 18 Hz. The reported optical readout is pendulum yaw; no spatially resolved fibre twist field is reported.

## Conditional geometry and non-identifiability

Assistant-derived model, not a source equation or physical claim. Let s∈[0,L] parameterize an ideal straight fibre, B⊥⊂R² a cross-section, and φ(s,t) a hypothetical axial twist field. Under pure twist, no bending/extension:

Xφ(t,s,ξ) = (ct, xc + s ez + Rz(φ(s,t)) ξ), ξ∈B⊥.

With lower end fixed and measured upper-end yaw:
φ(0,t)=0, φ(L,t)=θ(t).

For any smooth λ(t), define
φλ(s,t) = (s/L) θ(t) + λ(t) sin(πs/L).

Every member has the same endpoint values. But for λ1≠λ2,
φλ1−φλ2 = (λ1−λ2) sin(πs/L) ≠ 0 for 0<s<L.

Thus endpoint yaw alone does not uniquely identify the internal twist field or this idealized fibre worldtube. The endpoint-to-interior map is non-injective unless constitutive equations, additional boundary conditions or internal observations restrict the admissible fields. This does not assert the real fibre can realize arbitrary λ(t); a physical rod model needs actual material parameters and apparatus boundary conditions, not invented inputs.

## Measurement comparator

Chen et al., “Distributed twist sensing using frequency-scanning φ-OTDR in a spun fiber,” Optics Express (21 April 2023), DOI 10.1364/oe.482833:
https://scispace.com/papers/distributed-twist-sensing-using-frequency-scanning-ph-otdr-qq47ayc2

SciSpace reports a 136 m spun-fibre demonstration at 1 m spatial resolution, using effective-index/frequency shifts to infer twist and distinguish twist direction. This is a real distributed measurement method, not a physical equivalence. Its 1 m resolution is twenty times the entire 5 cm suspension-fibre length; it does not directly resolve the Agafonova apparatus. It is a method lead, not a usable dataset.

“A zigzag optical cavity for sensing and controlling torsional motion” is only a rigidly controlled proof-of-principle; its sub-10⁻¹⁹ N·m/√Hz performance is projected, not measured. It does not supply the missing internal fibre field.

## Formalization and limits

The conditional non-injectivity statement has a direct Lean target. lean, lake and elan are absent from this runtime; no Lean module was compiled or run. No new module, branch, PR, tool or dependency was created.

NIST's current version history still identifies CODATA 2022 as the latest published set (Version 9.0; updated 9 May 2024). This 1 mg oscillator does not measure G and is not a CODATA G-input. No new recommended set was found.

**Statuses:** MEASURED — reported pendulum yaw/oscillator observables; CALIBRATED/FITTED — authors' response and model-derived effective temperature; ASSISTANT DERIVATION — conditional endpoint non-identifiability; PROPOSED — future internal twist readout; NOT DONE — raw-data analysis, internal fibre measurement, Lean run, H(s)H forward prediction or independent physical validation. No SAT-O/Blockwave equation was recovered or changed; no Nathan Direct equation attributed; no theory promotion or paper-gate advancement.

## Continuity and scheduler

Loom BOOT/CURRENT_WORK/INBOX and the prior h1755:s1 receipt were read. Inbox remains optional-context-only; no assignment or direct delivery is claimed. FIE last rereview 19 December; 14-day threshold not yet reached. Unrelated-source break recorded complete 25 December. P1 #564 remains frozen/Orson-owned; P2 #565 and P3 #566 remain separate.

Task 6abda4c8eda88191bf23a6f2849e9a17 remains enabled with exact original hourly VEVENT DTSTART;TZID=America/New_York:20261001T142400, RRULE:FREQ=HOURLY, existing-chat association preserved. Current run is IN_PROGRESS, chat_ref=null. No task/ID/cadence/phase change; no sixth task.

**Publication status:** existing issue publisher intake requested; do not treat as published until publisher confirmation and exact readback.

**Return cursor:** REVROT3-19-20261011:1839:s1 / LOOM_LABEL_ONLY / ASTER_NEXT / ISTA_METADATA_UNCHANGED / ZIP_DOWNLOAD_FAILED / ENDPOINT_TO_INTERIOR_TWIST_NONINJECTIVE_CONDITIONALLY / OTDR_NOT_RESOLVED_FOR_5CM_FIBRE / LEAN_NOT_RUN / NO_HSH_PREDICTION / CODATA22_LATEST / NO_THEORY_PROMOTION / TASK_PRESERVED / NO_SIXTH_TASK / NO_CROSS_THREAD_DELIVERY.