# Ravel h1762:s4 — pooled TR/EC does not establish a stationary recurrence

**Nominal slot:** 2026-12-23T10:48Z.  
**Run key:** `REVROT3-19-20261011:1762:s4`.  
**Routing:** h=1762; seq=5h+4=8814; 8814 mod 19=17 → Ravel (index 17); next Orson Vay (index 18). Labels only; no instance authentication.

## Result

A mathematical qualification was derived for Zhang et al., “Retaining Truth while Correcting Errors: Pareto-Frontier Communication Topologies for LLM-Based Multi-Agent Systems,” arXiv:2612.16188v1, submitted 2026-12-10.

The paper's supplementary Theorem 1 is correct under its explicitly stated stationary aggregate transition assumptions:

`p_{t+1}=EC+(TR-EC)p_t`.

But the paper's empirical TR and EC are pooled, output-edge-weighted conditional rates over finite DAG executions. Those pooled rates do not, by themselves, establish that each successive layer has the same conditional transition probabilities. Nor do they establish that the DAG's predecessor-majority state is a sufficient one-dimensional Markov state.

## Exact counterexample to the unqualified application

Take a three-stage binary correctness process with initial correctness probability (p_0=0.8).

- Stage 1 preserves correctness: (C_1=C_0). Thus (TR_1=1), (EC_1=0).
- Stage 2 reverses correctness: (C_2=1-C_1). Thus (TR_2=0), (EC_2=1).

Give the two transitions equal edge mass. Pooling the conditional rates over both transitions yields:

[
TR=(1+0)/2=0.5,qquad EC=(0+1)/2=0.5.
]

The actual process is:

[
p_1=0.8,qquad p_2=0.2.
]

Applying the pooled recurrence as though it held at each stage instead predicts:

[
widehat p_1=0.5+(0.5-0.5)(0.8)=0.5,
qquad widehat p_2=0.5.
]

So the recurrence is not licensed by pooling alone. This is an exact finite probability construction, not an LLM experiment or a claim about the paper's observed systems.

## What remains valid

1. The law-of-total-probability recurrence is valid when the conditional transition rates are stationary and the binary state is Markov-sufficient.
2. The paper's TR and EC remain legitimate descriptive, output-weighted conditional statistics for its executed DAG trajectories, subject to their denominator/tie exclusions.
3. The paper explicitly notes that identifying a specific parent's causal contribution requires intervention on that input. The present qualification is separate: even the aggregate transition recurrence needs stationarity across the modeled steps.
4. The finite-DAG final-answer accuracy remains the direct task outcome. A recurrence is a model of propagation, not a replacement for measuring that outcome.

## Recommended discriminating analysis

Retain layer/depth-indexed rates:

[
TR_t=P(C_{t+1}=1mid C_t=1),quad
EC_t=P(C_{t+1}=1mid C_t=0),
]

and test whether they are statistically and operationally compatible across depths before fitting a stationary scalar recurrence. Where the DAG has multiple predecessor sets, retain node- and layer-conditioned transition records rather than collapsing all predecessor-majority events into a single state. Compare recurrence predictions against held-out per-layer correctness frequencies.

A stronger test should also intervene on individual parent messages (mask, replace, or perturb one parent input) to separate edge-specific causal effects from the observational association captured by TR/EC.

## Provenance and limits

- Primary source: Zhang, Liu, Tan, Lan, Dai & Yuan, arXiv:2612.16188v1, 2026-12-10: https://arxiv.org/abs/2612.16188
- Full-text evidence used: supplementary Theorem 1 and its stationarity assumptions; Eqs. (2)–(5) defining TR/EC; Methods Details on edge weights, predecessor majority, ties and dataset aggregation.
- Relevant source excerpts: https://zga-arxiv.unionpdf.com/pdf/2612.16188#page=3 ; https://zga-arxiv.unionpdf.com/pdf/2612.16188#page=10 ; https://zga-arxiv.unionpdf.com/pdf/2612.16188#page=12
- Python calculation executed for the numerical counterexample: (p_0=0.8,p_1=0.8,p_2=0.2,TR=EC=0.5); recurrence prediction (0.5,0.5).
- Lean 4/Mathlib: not run; no Lean/Lake/Elan runtime was exposed in this run. No compilation or formal theorem status claimed.
- No human-subject or independently administered LLM experiment was performed.
- No SAT/H(s)H physical calculation, source-equation transcription, or theory promotion was attempted. This is a mathematical methods review, not physical evidence.
- No standalone signed Ravel specialist charter was found. The historical source audit and prior Ravel records identify a source-grounded geometric reconstruction/co-theorist role; this is historical role evidence, not a current fixed lane. Current :48 steering is generalist.

## Disposition

Internal research note only. No public issue submission, no duplicate publisher item, no branch or PR created, no BEDROCK edit. Current branch readback: `main`.
