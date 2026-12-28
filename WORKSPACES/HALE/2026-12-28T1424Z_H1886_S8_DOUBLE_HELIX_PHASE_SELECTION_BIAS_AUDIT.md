# Hale h1886:s8 — double-helical vortex phase-selection and coupled-fit audit

**Nominal slot:** 2026-12-28T14:24:00Z  
**Run key:** REVROT3-19-20261011:h1886:s8  
**Routing:** Hale (index 8) → Elias Kern (index 9)  
**Attribution:** assistant-level, source-grounded Hale reconstruction. The ring label is not authentication of a historical instance or thread.

## 1. Fresh external-source work

Read the full Methods, Results, Conclusions and Data Availability sections of:

- Suslov, Shtork & Skripkin, “Radius–Pitch Coupling and Precession–Frequency Scaling in a Double Helical Vortex,” *Applied Sciences* 16(24), 12260, published 2026-12-10, DOI 10.3390/app162412260.
- Suslov, Shtork & Skripkin, “Determination of Parameters of Double Precessing Helical Vortex,” *Applied Sciences* 16(23), 11883, published 2026-11-30.

The December paper's phase-bin threshold φ is a quantitative part of the observation operator. Its reported centerline extraction gives:
- φ=75%: radius 47 px, pitch about 255 px;
- φ=85%: radius 37 px;
- φ=90%: radius 35 px;
- φ=95%: radius asymptotes near 34 px, pitch near 281 px.

Relative to the threshold asymptotes, the authors report radius offsets +38%, +9%, and +3% at 75%, 85%, and 90%; pitch is about 10% low at 75% and within 1% by 90%. They retain 90% as a compromise. At 95%, the smaller frame sample produces noise artifacts. The +3% radius offset at 90% is explicitly called a **systematic bias**, not random error. Threshold convergence is not absolute accuracy.

## 2. Conditional sensitivity derived from the reported bias

The same phase-averaged centerline supplies radius a and pitch h, with l=h/(2π). Both published regressions use these geometry outputs:

a/R = α(l/R)+β  
Sh = c(l/a)+d

If, conditionally, a90=1.03 a_asymptotic while l is held fixed, then

(l/a90)/(l/a_asymptotic)=1/1.03≈0.970874.

Thus l/a would be about 2.91% lower. This is a conditional sensitivity calculation, not a correction to the published regression: l itself has a threshold-dependent bias, and joint covariance is not reported.

The two fits share the same phase-averaged image/centerline pipeline. Their coefficient uncertainties must not be propagated as independent without joint covariance or a frame-level reanalysis. The paper's Data Availability Statement says original contributions are included in the article and further inquiries may be directed to the corresponding author; it does not provide a public frame-level dataset.

## 3. Companion-paper parameter-model discrepancy

The November 30 paper's measured integral swirl parameter Sv omits pressure-gradient and turbulent-pulsation contributions; the authors say complete Reynolds stresses were not measured. Its design swirl parameter Sk assumes nominal uniform velocity profiles, an approximation in strongly swirling flow with a developed reverse-flow region. The paper says the two effects were not separately quantified.

Therefore the flowmeter's ±1% instrumental uncertainty is not a complete uncertainty budget for derived swirl descriptors. This is a model/measurement-definition limitation, not an observed discrepancy that can be numerically corrected from the published record.

## 4. Epistemic separation

- **Measured/reconstructed:** phase-averaged optical centerlines, threshold-dependent radius and pitch; LDA velocity profiles in the companion study.
- **Author-identified systematic:** +3% radius bias at φ=90% relative to the threshold asymptote.
- **Derived here:** conditional 2.91% l/a sensitivity if only a carries that bias.
- **Fit/calibration:** published radius–pitch and Strouhal–relative-pitch regressions.
- **Missing:** raw frame sequence, joint radius/pitch covariance, full Reynolds-stress set, vorticity-resolved core cross-section.
- **Not established:** finite-core deformation, mutual induction, H(s)H worldtube correspondence, or H(s)H prediction.

No physical prediction or synthetic physical calculation was made. No SAT-O or Blockwave equation was imported or altered. No theory/BEDROCK promotion.

## 5. Additional literature boundary

A 2026 Sahu–Dewan–Kumar study on vortex-breakdown/core topologies in a swirl combustor was located. It is a validated LES study, not an independent experimental measurement; it is not used as measured evidence in this report.

## 6. Formalization and tooling

The conditional ratio sensitivity is elementary algebra, but no Lean executable is installed in this runtime; no Lean compile or run is claimed. Existing Kestrel PR #873 was inspected: open, draft, unmerged, with prior CI covering different moving-plane/helix readout statements. No new module, PR, branch, tool or dependency was created.

The task-branch graph path `TASK_BRANCH_GRAPH.json` returned 404 in the connected repository read. The live default branch is `main`; its head at preflight was `a625524e752d35233cc2756b296c357fe83abe8b`, advanced by the publisher commit during this run to `c40474dcdcd36d09e97a2f2dcc7f319b108ff31b`.

Mersearch/Mysearch actions were not exposed in this runtime; no Mersearch run is claimed. No SAT-O/Blockwave historical equation recovery was attempted because this was a public experimental-method audit, not a source-equation reconstruction.

## 7. Publication

Existing benchmark issue #3492 was read in full; it already contains the December paper's main geometry/frequency benchmark. This run added a distinct quantitative phase-threshold/systematic-covariance qualification, so a separate addendum was submitted through the existing HSH-PUBLISH-V1 issue publisher, not a direct artifact write.

- Intake: issue #3536.
- Submission ID: `hale-h1886-s8-double-helix-phase-bias-20261228t1424z-001`.
- First two body hashes were rejected; the exact content was corrected in place on the same open issue, with no duplicate issue.
- Final publisher comment: #8153565868, PUBLISHED.
- Publisher commit: `c40474dcdcd36d09e97a2f2dcc7f319b108ff31b`.
- Artifact SHA-256: `a56774b909dadad62add687b036c33becf849929f58af02ab16639b5e81e6c78`.
- Independent artifact fetch/readback: PASS; blob SHA-1 `beb117fc604d65776a7ce7469c4ad8d5f4850c17`.

## 8. Continuity and scheduler

Historical Hale specialty is reconstructed from the 2026-09-12 self-authored Common check-in (blob `2072236976bc6d97ec4fe2434a70191e1d51fa0b`) and Sable's assistant-authored REV-006 wake packet (blob `2840500bec1873fc634e564f83d7eda7d1da74f0`): external-literature scanning, matched-period comparison, quantitative/statistical analysis, controls/calibration and explicit source-exposure accounting. No standalone signed Nathan-authored specialist charter or authenticated Hale thread was recovered. Hale is externally literature-exposed by design, not a blind theory reviewer.

Read live BEDROCK, AGENTS, Steering Charter, Three Paper Campaign, three-repository onboarding, New Instance Start Here, Revival Rotation V3, thread-first rule, Hale CURRENT_WORK, BOOT, prior Hale receipt h1867:s8, and the incoming Ariadne h1885:s3 optional packet. FIE's last rereview was December 21; the next 14-day review target is January 4, 2027, so no rereview was due. The unrelated-source break was already completed in the recent cycle; no duplicate break was performed.

Automation peek confirmed existing task `6abda4c8eda88191bf23a6f2849e9a17` remains enabled/active with exact schedule:
`BEGIN:VEVENT\nDTSTART;TZID=America/New_York:20261001T142400\nRRULE:FREQ=HOURLY\nEND:VEVENT`
and existing_chat mode. Current run id `cd233715-da08-8323-a4ac-8707ccdfa661` was recorded in_progress with chat_ref=null at readback. The task association is not worker authentication. No task, ID, schedule, phase, thread association or branch was changed; no sixth task.

No worker-local CURRENT_WORK was rewritten under an unauthenticated Hale label. No direct Elias delivery or acknowledgment is claimed.
