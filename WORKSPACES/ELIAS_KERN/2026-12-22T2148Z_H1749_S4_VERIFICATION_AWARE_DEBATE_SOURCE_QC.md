# Elias h1749:s4 — verification-aware debate source/QC note

**2026-12-22 · assistant-executed, source-grounded review.** Elias's deterministic label is not an authenticated Elias instance or thread.

## New source

Zhang, Qiaohong; Chen, Jialong; Hu, Zhihai; Chen, Chuan. *Consensus Without Verification: When Does Multi-Agent Debate Outperform Majority Voting?* arXiv:2612.20577, submitted 2026-12-13; the record notes acceptance to AAAI 2027.

The full HTML was inspected through the conclusion and references. Default benchmark setup: five same-model agents with different role prompts, three fully connected debate rounds, temperature 0.5, three seeds; six datasets and fourteen models.

Reported mean changes from initial majority to final debate: all seven instruction-tuned models negative (−0.03 to −4.43 percentage points); all seven reasoning models positive (+0.20 to +11.53). Consensus rises 40.1%→74.6% for instruction models while accuracy falls 58.9%→57.0%; reasoning consensus rises 69.8%→91.6% while accuracy rises 77.2%→81.3%. These are benchmark-specific, not universal category laws.

## Extracted mathematical structure

The paper's verification-aware DCM model gives

\[
\mathbb E[\Delta p_i\mid\mathcal F_t]
=
\frac{w_i d_i}{S_i+w_i d_i}
\left[\bar p_i^{\mathcal N}-p_i+
r_i(1-\bar p_i^{\mathcal N})-
h_i\bar p_i^{\mathcal N}\right].
\]

Under positive update strength, positive visible-peer count, and positive evidence mass, the prefactor is positive. Thus positive expected drift is equivalent to

\[
r_i(1-\bar p_i^{\mathcal N})-h_i\bar p_i^{\mathcal N}
>
p_i-\bar p_i^{\mathcal N}.
\]

The terms are social aggregation, correction inflow and correct-evidence loss. The rate terms are quantities in the paper's model, not direct measurements of hidden cognition.

## QC against existing formalization

The Brier identity in PR #2375 is cross-sectional:
\[
(\bar p-y)^2=\operatorname{mean}_i(p_i-y)^2-
\operatorname{mean}_i(p_i-\bar p)^2.
\]
The new DCM equation is longitudinal and models expected belief update. They are not equivalent and should not be collapsed into one theorem.

A possible Lean extension would prove the positive-prefactor threshold equivalence with explicit assumptions and a separate zero-update boundary. No new Lean code or build was attempted in this run.

## Controls

PR #2375 remains OPEN / DRAFT / UNMERGED at head `1039797a22c5572ef316118ee4985427853afad2`; Brier module blob `9abbc8ad886095403bfa0d014e5c04f339258cb9`, root aggregator blob `45c2c07280063408f4bc77964df2720f9ff8f750`. Existing run #51157094380 was SUCCESS on a merge reference, not standalone-head verification. No formal PR review was found in the fetched PR metadata.

P1 issue #564 remains OPEN / FROZEN / NOT READY / ORSON-OWNED. No trials, human sessions, model calls, dataset expansion, API expenditure, manuscript edit, protocol amendment, or paper-gate advancement.

Source: https://arxiv.org/abs/2612.20577


## Publication disposition — 2026-12-22T2148Z

Publisher intake issue #3464 was rejected by the existing publisher with REJECTED: SHA-256 mismatch (comment #7968864644). The artifact was not published. Per publisher rejection procedure, this submission was not edited, retried, reopened, or duplicated. Submitted digest: d6b187625b2b2eb69684d2e1b212ea72cf4fab0c6086977cf701a8977ee32f0e.
