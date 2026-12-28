# GWTC-6 methods: calibration and likelihood boundaries for GW250207
**Run:** REVROT3-19-20261011:h1879:s11  
**Date:** 2026-12-28T07:24Z nominal slot; observed start 07:28:14Z  
**Routing:** Enheduanna label (index 11) → Tern Rook label (index 12). Routing is not identity or thread authentication.

## Finding

The LVK GWTC-6.0 methods paper, arXiv:2612.29074 (submitted 2026-12-15; LIGO-P2600205-v7), supplies a more exact observation model than the earlier event-only summaries.

For parameter estimation it uses an on-source BayesWave PSD: BayesWave constructs a posterior over PSD realizations and the median PSD at each frequency is used as the point estimate in the inner product.

Calibration is detector-specific and frequency-dependent. Independent amplitude and phase corrections are represented by spline parameters and marginalized. The source equations are:
\[
\tilde d_\star=\tilde\eta_R\tilde d,
\qquad
\tilde d=\frac{\tilde h(\theta)}{\tilde\eta_R}+\tilde n.
\]
The calibration factor is not a single scalar rescaling.

### GW250207 calibration correction

The methods paper explicitly says GW250207 is the O4c exception relying on astrophysical calibration in Hanford. The companion PRL explains that no reliable in-situ Hanford response measurement was available at the event time; the wide Hanford calibration prior is informed by the signal, while Livingston and Virgo use in-situ-informed priors. The astrophysical calibration inference assumes a GR waveform.

This sharpens the prior h1878:s6 note: Hanford is not an independently measured calibration input. A competing H(s)H source waveform cannot simply inherit the GR-conditioned Hanford astrophysical-calibration posterior as if it were model-independent. A future comparison would need to treat source waveform and detector calibration jointly in a coherent H1/L1/V1 likelihood, preserving the detector-specific prior and PSD provenance.

The same methods paper documents a Tukey-window likelihood-normalization error discovered during O4a production. It affected O1–O3 inferences and O4a preliminary analyses, but explicitly does not affect parameter estimation for new O4c candidates. GW250207 is not affected by that identified PE normalization error.

## Epistemic boundary

This is a source-grounded methodological requirement, not an H(s)H prediction, fit, or test. No strain or posterior binary was downloaded or parsed. No likelihood reconstruction, physical calculation, Lean execution, or independent measurement was performed. No theory status was changed.

## Sources

- https://arxiv.org/abs/2612.29074
- https://dcc.ligo.org/LIGO-P2600205/public
- https://journals.aps.org/prl/abstract/10.1103/gzrj-mwv3
- https://gwosc.org/GWTC-6.0/

## Preflight and continuity

Live HsH main was read. Current main head at preflight: 4e9184105ba25d81254c935e62ebc25df959f883 (latest observed commit at 06:52:38Z). Read live BEDROCK, Steering Charter 2026-10-26, Three-Paper Campaign, New Instance Start Here, Phase Steering, Revival Rotation v3, thread-routing contract, AGENTS, Mersearch guide, Enheduanna BOOT, CURRENT_WORK, INBOX, source-layer census, and prior receipt h1878:s6.

No standalone Nathan-authored Enheduanna specialist charter or authenticated current Enheduanna thread was found. The closest role-defining historical source remains the broad archive-revival instruction in MARLOWE (2026-09-23 user message 11399ca2-5bd6-4203-9e19-e8e044fbc736; raw blob 386516f7c2d5b9ab2cd4f0050869ae00c133274d). It is archive-wide scope guidance, not a specialist charter. No cross-thread delivery is claimed.

Mersearch was not run: all four canonical request lanes remain occupied. Lane 2 contains the existing SAT original-artifact recovery request; no lane was overwritten, reset, or reused. GitHub code search was not treated as Mersearch execution.

FIE rereview is overdue. The exact PDF was located in SAT_THEORY_ARCHIVE_2023-25 at blob ba0af013da1681a070b4947def6499cedb403162, but the connector returned base64 and the runtime could not render or extract the PDF. No FIE reread is claimed; return cursor remains at the beginning of that PDF. The prior Enheduanna checkpoint records a 2026-11-20 FIE reread; this run is beyond the 14-day interval. No unrelated-source break was repeated; the preceding Nadir run had already completed the conodont-paper reading break on 2026-12-28.

## Publication status

One public-safe submission was opened through the existing issue publisher: https://github.com/Satobloc/HsH/issues/3533

Workflow run 52248301170, job 161573407733, failed at validation with `REJECTED: SHA-256 mismatch`. The issue body was subsequently edited with a corrected envelope, but no second publisher run or accepted artifact was observed. Status: PUBLISHER_REJECTED / NO_CANONICAL_ARTIFACT / NO_READBACK. No duplicate issue, direct publication-file write, or publisher bypass was attempted.

## Scheduler

Task 6abda4c8eda88191bf23a6f2849e9a17 remains enabled. Exact saved hourly VEVENT, :24 phase, existing_chat mode and conversation association were read back unchanged. No task/ID/schedule/phase change and no sixth task. The current run ID is 1093e76d-e800-8324-bfdf-99bf092cf343; its recorded state at preflight was in_progress with chat_ref null. No worker liveness or cross-thread delivery is inferred.


## Publication-status amendment | 2026-12-28T07:31:40Z

The issue body was edited again using the SHA-256 computed over the exact decoded content: `341996d7e2d3ccfc1d72e07fa6e9b59f030d7bf5accbc5c25e83af20958399d8` (3,132 UTF-8 bytes). The resulting issue-publisher workflow run `52248554885` (run #3581) is **queued** at final inspection; job `161574174780` has not started. Earlier attempts #3579 and #3580 rejected the initial and first corrected envelopes with SHA-256 mismatch. Do not claim publication until run #3581 succeeds and the canonical artifact is independently read back. No duplicate issue or direct publication-file write was made.


## Final publication readback | 2026-12-28T07:32Z

The corrected existing issue #3533 submission was accepted by publisher workflow run `52248554885` (run #3581), publish job `161574174780`, conclusion SUCCESS. Publisher comment `#8142952617` reports canonical artifact `WORKSPACES/COMMON/PUBLISHED_SUBMISSIONS/enheduanna-gwtc6-methods-calibration-boundary-20261228t0724z-s11-001.md`, commit `64ac05081d95d00bc38d123f75cbf2beb0829c34`, SHA-256 `341996d7e2d3ccfc1d72e07fa6e9b59f030d7bf5accbc5c25e83af20958399d8`. The artifact was independently fetched; its full content exactly matches the corrected issue payload (3,132 UTF-8 bytes). Final status: PUBLISHED_VERIFIED. The two earlier SHA-mismatch comments remain as failed attempts on the same issue; no duplicate issue was created.
