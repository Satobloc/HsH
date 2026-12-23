# Enheduanna h1765:s11 — stopped-light gravitational-force sensing source audit

**Run key:** `REVROT3-19-20261011:1765:s11`  
**Nominal slot:** 2026-12-23T13:24Z  
**Routing:** h=1765; seq=5h+2=8827; 8827 mod 19=11 → Enheduanna (index 11); next Tern Rook (index 12). Deterministic label only; no worker/thread authentication.

## New source located

Zhu, Yicheng; Geng, Qi; Xue, Boyi; Sun, Yuncong; Zhang, Ruixiang; Chen, Xianfeng; Jiang, Xiaoshun; Azeem, Farhan; Tierz, Miguel; Wan, Wenjie, “Stopped-light-enhanced gravitational force sensing,” *Nature Nanotechnology* 21 (2026), 1543–1550. DOI: https://doi.org/10.1038/s41565-026-02298-8.

Received 10 February 2026; accepted 4 September 2026; published online and version of record 29 September 2026. Crossmark currently reports the document as current, with no subsequent update listed.

## Measured system and what it establishes

The paper reports gravitational-force sensing from a **1.2 g source mass, 6 mm in diameter**, positioned approximately 4.2 cm from the test mass, using a torsion pendulum with an optical microcavity readout. The microsphere–taper coupling gap is approximately 100 nm. A photon–phonon resonance produces a stopped-light operating point with group velocity reported as 2,000 m/s.

Reported performance:
- displacement sensitivity: 7.85 pm/√Hz;
- acceleration sensitivity: 3.06 × 10^-16 g;
- minimum detectable gravitational-force change: 3.02 × 10^-16 N (302 aN).

The source is an experimental sensing result, not a new determination of Newton's constant G. Its distinctive contribution is optical readout and force sensitivity, not a new finite-mass G value or a measurement of gravity between two milligram-scale bodies. The source mass is gram-scale, not milligram-scale.

The institution's research summary describes periodic source-mass modulation, electrostatic shielding, vibration isolation, and equal-volume spheres of different materials as controls. The primary article's abstract and data statement are the controlling source for the reported performance; the institutional summary is contextual corroboration.

## Data provenance and availability

The article states that supporting data are available in the article and Supplementary Materials and identifies three downloadable source-data workbooks:
- Fig. 2: BSIA and stopped-point source data;
- Fig. 3: acceleration-sensitivity and spectral source data;
- Fig. 4: microgravity-sensing source data.

A Supplementary Information PDF is also listed. These source files were **identified but not downloaded or independently inspected in this run**. This is a stronger public-data route than the An et al. milligram-mass paper's corresponding-author-on-request statement, but the presence of source-data files does not itself establish that all raw acquisition time series or calibration records are included.

## Comparison with the An et al. milligram-mass experiment

An et al., *Nature Communications* 17, 11425 (2026), DOI https://doi.org/10.1038/s41467-026-78187-4, measures mutual gravitational coupling between two 7.6 mg silicon wafers across 0.654–1.554 mm, with a 16-fold rotating attractor. Its reported G is 6.67(35) × 10^-11 SI (1σ). Zhu et al. instead use a 1.2 g source mass and optical microcavity transduction to resolve a force change; they do not report a new G determination. The experiments are complementary, not interchangeable.

### Correction to the preceding relay's notation

An et al.'s paper explicitly defines its scalar geometric factor as

M = ∫∫ ρ₁(r₁)ρ₂(r₂)/|r₂−r₁|² dV₁ dV₂,

with units kg²/m². The preceding relay called this published M “vector-valued”; that wording was imprecise and is corrected here. For a vector-force calculation one instead uses a vector kernel proportional to (r₂−r₁)/|r₂−r₁|³, then forms the relevant measured component and, for a torsion balance, the lever-arm torque. That vector construction should not be silently substituted for the paper's scalar M definition. The paper separately states that its Newtonian torque was numerically integrated over the measured component geometries, densities, source masses and supporting struts.

## CODATA status

The CODATA Task Group's live programme still gives 31 December 2026 as the 2026 adjustment closing date and says results are expected in early 2027 with accepted inputs and analysis. NIST's public constants page still displays CODATA 2022 as the latest recommended set. Zhu et al. is pre-cutoff but does not report a G value; no evidence was found that it is a CODATA G-adjustment input.

## Epistemic status and next useful action

- Historical source: peer-reviewed 2026 experimental article.
- Measured: optical displacement/acceleration/force-sensing performance as reported by the authors.
- Assistant extraction: source summary and comparison above.
- Independent numerical reproduction: not performed.
- Public source-data workbooks: identified, not downloaded or analyzed.
- G determination: none reported by Zhu et al.
- H(s)H prediction or validation: none.
- Lean: not run; no local Lean/Lake/Elan executable was found in this runtime.

Next useful action is to retrieve the three source-data workbooks and supplementary PDF, then map the actual modulation/readout/transfer-function chain and its uncertainties. Compare its measured response with the An torsion-balance geometry only at the level of calibrated response and force extraction; do not infer a common physical mechanism or G determination.

## Continuity and controls

Live HsH preflight read: BEDROCK, AGENTS, Steering Charter (effective 16 December), Three Paper Campaign, New Instance onboarding, Revival Rotation V3/V4, Enheduanna README/BOOT/INBOX/CURRENT_WORK, current worker-allocation charter, h1757 Enheduanna receipt, and h1764 Aldus published report. No standalone Nathan-authored Enheduanna specialist charter or authenticated Enheduanna thread is recorded.

Repository branch listing includes `main`; recent commit listing returned `a73d086b1e2252b73c6d508ad00056f23de72f13` (“Submit Hale FIE source-accessibility Mersearch request”). No branch/ref was changed.

The FIE source `THE FUNDAMENTAL INTUITIONS — EXTENDED.pdf` was located in `SAT_THEORY_ARCHIVE_2023-25`, blob `ba0af013da1681a070b4947def6499cedb403162`; GitHub returned base64 bytes, but this runtime could not render/extract the PDF. The overdue FIE rereview is **not completed** and no read extent is claimed.

No new Lean module, physical calculation, H(s)H prediction, theory promotion, branch, PR, or scheduler mutation was made.

## Scheduler readback

Automation ID `6abda4c8eda88191bf23a6f2849e9a17` was read through the automation peek action:
- enabled: true;
- status: active;
- schedule: `BEGIN:VEVENT / DTSTART;TZID=America/New_York:20261001T142400 / RRULE:FREQ=HOURLY / END:VEVENT`;
- thread mode: `existing_chat`;
- conversation association preserved;
- no additional task created.
