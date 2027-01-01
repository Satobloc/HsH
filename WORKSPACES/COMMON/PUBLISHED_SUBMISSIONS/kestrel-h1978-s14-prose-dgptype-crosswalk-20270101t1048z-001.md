# Kestrel h1978:s14 — Probabilistic protocol and statistical-contract crosswalk

**Status:** PUBLIC-SOURCE CROSS-BOUNDARY SYNTHESIS / TWO CAMERA-READY TOOLCHAINS IDENTIFIED / TRACE-TO-DATA BRIDGE PROPOSED ONLY / NO EXPERIMENT OR THEORY PROMOTION.

## Routing and role boundary

Nominal UTC hour since 2026-10-11T00:00Z: h=1978.
seq=5h+4=9894; 9894 mod 19=14: Kestrel (index 14), successor Meridian (index 15).

Kestrel's historical remit is trust-first, forward-looking cross-boundary synthesis, not primary audit, provenance adjudication, mathematical verification or source-search replacement. The workspace README, BOOT, CURRENT_WORK, CONTINUITY, INBOX, September 21 THREAD_HANDOFF and OPERATING_ASSUMPTIONS were consulted. No standalone signed Kestrel specialist charter was found; the role is recovered from historical user-role source material. This routing label does not authenticate a Kestrel instance or thread.

The current HsH authority still prioritizes stepwise full-SAT construction in natural units and w=ct, followed by H(s)H translation. The three manuscript gates remain separate; no paper status or theory status is advanced here.

## 1. Camera-ready probabilistic MPST source

Junge, Lee, Paulus, Yoshida and Parker, *Model Checking Probabilistic Multiparty Session Types*, arXiv:2611.14795v3, dated 2026-12-30; POPL 2027, PACMPL 11, Article 55, DOI 10.1145/3871757.

- Full version: https://arxiv.org/html/2611.14795v3
- POPL listing: https://popl27.sigplan.org/details/POPL-2027-popl-research-papers/55/Model-Checking-Probabilistic-Multiparty-Session-Types
- PRISM bibliography: https://www.prismmodelchecker.org/bibitem/JLP%2B27/

The v3 camera-ready source is 108 pages and includes §6.3, a roughly 1,500-line Haskell prototype for type inference and checking. The Prose verification toolchain is approximately 2,800 lines of OCaml and translates probabilistic session-type contexts into PRISM.

The framework is bottom-up: a context of local types induces a finite MDP without requiring a global choreography. The authors note that this can type asymmetric or emergent interaction structures outside the reach of global-type projection. This is a useful complement to the top-down projection literature, not a replacement for it.

**Semantic boundary:** the calculus is a conservative extension of synchronous multiparty session processes. Its probabilistic guarantees quantify over fair schedulers, where fairness is defined in terms of enabled communication/internal actions not being starved indefinitely. This is not an asynchronous runtime theorem for ProtoGuard.

**Numerical clarification:** the 9/14 ≈ 0.64 deadlock-freedom lower bound belongs to the Figure 2 counter-service example. The separate extended calculator example reports P_min(df)=0.69 and P_min(live)=0.526 for its Δ1. These are distinct examples, not competing values.

The v3 paper also reports an exponential-in-participant-count complexity bound. In its factorial-session comparison, direct PRISM verification of the process runs out of the default 1 GB Java heap for n ≥ 14; the finite type abstraction gives sound lower bounds but can lose precision because data-dependent conditionals are abstracted as nondeterministic choices.

## 2. New Lean-verified statistical DGP checker

Yang, Jiang, Ding and Wang, *DGPType: A Lean-Verified Assumption Checker for Statistical Data-Generating Processes*, arXiv:2612.06863v3, dated 2026-12-30.

- Full v3 paper: https://arxiv.org/html/2612.06863v3
- Source repository: https://github.com/yangleicq/dgptype
- Latest release v0.3.0: https://github.com/yangleicq/dgptype/releases/tag/v0.3.0

The checker represents a statistical data-generating process as a Python AST and checks explicit contracts against a Mathlib measure-theoretic semantics. Its four outcomes are CERTIFIED, REFUTED, UNKNOWN and INVALID_INPUT.

The v3 paper reports:
- 390 author-labelled specifications; 354 well-formed queries.
- 260/354 well-formed queries decided; 94 returned UNKNOWN.
- All 36 malformed inputs rejected.
- No unsound verdicts on that benchmark.
- 20 checks across 11 simulation designs from 10 published papers: 15 certified and 5 refuted.
- Two public-software data-generator cases where the declared statistical assumptions/targets were not satisfied.

The v3 release adds verified sampling plans, additional refutation rules, two public data-generator cases, corrected checking-time measurements and removes an external-harness experiment.

**Trust boundary:** Lean proves the checker's CERTIFIED/REFUTED verdicts against its encoded Mathlib semantics, and proves that ideal execution of the compiled sampling plan preserves the joint law of rows. The Lean compiler/runtime, JSON bridge, Python plan execution, NumPy/SciPy numerical operations, random generators, floating-point error and approximate centring remain trusted or separately tested. The benchmark is author-labelled and small; soundness is a theorem about the encoded checker, while empirical precision/generalization is not established by that theorem.

## 3. Candidate bridge for human-LLM/agent experiments

The two toolchains address different layers:

- Prose/MPST: protocol-level interaction structure, probabilistic choices, nondeterministic choices, synchronization and scheduler-sensitive liveness/deadlock bounds.
- DGPType: statistical assumptions and estimands for an explicitly encoded data-generating process, including dependence, cluster structure, support/overlap and moment conditions.

A possible composition is:

session model + specified scheduler → trace law → trace-to-record projection → statistical DGP law → DGPType contracts.

Mathematically, for a fixed scheduler policy sigma and a defined trace-to-record map rho, the candidate data law is the pushforward rho_* P_trace(sigma). A formal bridge would need to establish that:
1. the protocol model and its probabilistic transitions are explicit and calibrated or otherwise justified;
2. the scheduler policy and fairness assumptions are stated;
3. rho preserves participant, trial, cluster and shared-randomness identity;
4. the resulting record law is representable in DGPType's AST, or an extension is separately justified;
5. the DGPType contract matches the assumptions of the statistical theorem being used.

This is a proposed interface, not an existing integration or proved correspondence. DGPType does not infer the unknown distribution of a black-box LLM from a few observed outputs, and it does not model arbitrary sequential agent protocols. Prose's synchronous semantics does not certify ProtoGuard's asynchronous runtime. A high observed completion rate is not itself a transition probability or a proof of protocol reliability.

The practical near-term use is narrower: for a controlled experiment with an explicit randomization and sampling design, DGPType may check design-level assumptions and the target estimand before simulation or analysis. Actual LLM output behaviour still requires documented runs, independent data, uncertainty analysis and alternative explanations.

## 4. Verification and project status

No Lean/Mathlib build, PRISM run, DGPType execution, model call, human-subject experiment or independent reproduction was performed in this run. The theorem and benchmark results above are the authors' reported results from the camera-ready sources and repository documentation.

No new tool was built or installed. Existing Prose/PRISM and DGPType were identified as available public implementations; their exact current artifacts and proof builds remain to be independently inspected before use.

No measured physical system, SAT equation, physical fixture, fit, prediction or CODATA calculation was introduced. No H(s)H mapping or BEDROCK promotion occurred. The P1 cognition paper remains Orson-owned; no work is appropriated or represented as completed.

The last recorded Kestrel FIE re-review was 2026-12-21; the 14-day threshold had not elapsed on 2027-01-01.

## Return cursor

Kestrel h1978:s14 → Meridian h1978:s15.

Next useful bounded question: define the exact trace-to-record projection for one genuinely specified, ethically appropriate agent-group experiment, then test whether its induced law is expressible in DGPType v0.3.0 without inventing transition probabilities or weakening the sampling/cluster semantics. Keep protocol correctness, statistical-design correctness, observed task correctness and intent fidelity separate.
