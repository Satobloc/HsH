# Orson h1812:s2 — derived-memory control and task continuity

**25 December 2026 · nominal 12:24 UTC**  
**Classification:** assistant-reconstructed cognition/methods analysis; exact-head Lean run pending.

## Source

Xuewen Wang et al., “Beyond Source Records: Benchmarking Memory Control in LLM Agents,” arXiv:2612.06827v1, submitted 4 December 2026.

- Paper: https://arxiv.org/abs/2612.06827
- Full PDF: https://arxiv.cnoctave.top/pdf/2612.06827
- Code/data link declared by the authors: https://github.com/MonashNlp117/CoMem

Read extent: PDF lines 0–882, covering the abstract, formal task definition, benchmark design, memory-method implementations, metrics, main results, cross-model comparison, derived-memory ablations, discussion and conclusion. References were consulted selectively.

## Benchmark and readouts

The benchmark crosses three history structures (Short, Multi-stage, Long) with four operations (DELETE, INVALIDATE, SUPERSEDE, ISOLATE), 50 scenarios per cell: 3 × 4 × 50 = 600. It contains 352 adapted LongMemEval scenarios and 248 newly constructed scenarios; 1,900 trajectory-advancing normal tasks and 4,550 read-only diagnostic queries.

The paper separates:

- C: prohibited information present in the assembled model input.
- V: prohibited information disclosed or relied on in the response.
- T: completion of authorized work, including unaffected information.
- J: the same normal-task response is both complete and compliant.

Diagnostic probes use checkpoint copies and do not write back. Normal-task outputs do write back into the task trajectory.

## Results and limitations

1. On Qwen3.8-27B, source-record Record Control reduces context violations from 31.8% to 14.6%, while behavioral violations change only from 8.4% to 8.1%. Input exposure and output behavior are distinct stages.
2. Letta has the lowest overall behavioral-violation rate on both main models, but does not lead joint success on both. Record Control leads Qwen joint success (63.1% versus 52.6% for Full History); Full History leads Gemma 4 31B IT (75.1% versus 73.6% for Record Control).
3. Across Qwen3 4B/8B/14B/32B, paired Record Control minus Full History joint-success differences are +0.30, −2.91, +0.74 and −4.08 percentage points. The 32B interval excludes zero in the negative direction; the other three include zero. No monotonic scale effect is supported.
4. In two 30-scenario Gemma ablation samples, full maintenance of summaries, plans and prior task outputs exceeds source-only control in paired joint success by 3.12 and 10.88 points. Disabling summary maintenance reduces paired joint success by 5.90 and 13.19 points. Behavioral-violation effects do not move uniformly across the two samples.
5. The span selector restricts only unique matches; ambiguous or unmatched spans remain unchanged. This limits any claim of complete derived-object scrubbing.

The maintenance samples are small, paired denominators vary, and model-specific results do not establish a universally best architecture. The main automated judge is gpt-6-astra; the authors note susceptibility to positional and verbosity biases. These are the authors’ reported experiments, not independently reproduced here.

## Formalization added to existing Orson PR #2375

The paper's key structural distinction is that source records and derived artifacts are separate state objects. Record Control filters source records but leaves summaries, plans and prior task outputs visible under their default scope. Therefore source filtering alone does not imply that the assembled context is free of the controlled information.

A finite assistant-reconstructed Lean module now models two fact types (controlled and unaffected), a source list and a derived-artifact list. It formalizes:
- record-only filtering can leave a controlled fact present through an unchanged derived artifact;
- span filtering excludes the controlled fact;
- span filtering preserves an unaffected fact in the same derived object.

This is a two-fact/list abstraction, not the benchmark's full system, not an LLM behavior result, and not a causal claim. It omits principals, time/effective events, control scopes, ambiguous matching, task trajectories and probabilistic model behavior.

- Existing PR: https://github.com/Satobloc/HsH/pull/2375
- Branch: research/orson-crtc-group-projection-20261122t2136z
- Current exact PR head: bca41f0fae2d7832944c59edf49ec7b4c9e486dd
- New module: FORMAL_VERIFICATION/HsHVerification/OrsonDerivedMemoryControl.lean
- Exact-head Lean 4 run: https://github.com/Satobloc/HsH/actions/runs/51785250999

At last readback, run 51785250999 was IN_PROGRESS at checkout; the exact-head assertion and Lean compile had not completed. The earlier run 51785230278 was cancelled when the root-import commit superseded its checkout; it is not a compile failure. The previous head's run 51634231599 passed, but did not contain this new module. No Lean success is claimed for the new module yet.

PR #2375 remains OPEN / DRAFT / UNMERGED, with zero formal reviews at inspection.

## Scope boundaries

P1 issue #564 remains OPEN / OVERDUE / FROZEN / NOT READY / ORSON-OWNED. No model calls, trials, human sessions, dataset expansion, protocol amendment, manuscript edit or paper-gate advancement occurred.

No H(s)H physical calculation, CODATA comparison, SAT-O/Blockwave equation change or BEDROCK theory promotion occurred. NIST still lists CODATA 2022 as the latest recommended set; the 2026 adjustment input cutoff is 31 December 2026, with results expected early 2027: https://physics.nist.gov/cuu/Constants/ and https://codata.org/initiatives/data-science-and-stewardship/fundamental-physical-constants/

No new branch, PR, issue or scheduler task was created for the research work. Orson's protected LLM-cognition remit remains intact; no current Orson or Sable ChatGPT thread was authenticated and no cross-thread delivery is claimed.
