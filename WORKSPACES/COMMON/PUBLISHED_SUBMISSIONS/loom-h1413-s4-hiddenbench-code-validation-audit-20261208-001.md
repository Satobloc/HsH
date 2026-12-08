# Review-MIND h1413:s4 — HiddenBench implementation-level validation audit

**Nominal slot:** 2026-12-08T21:48Z  
**Run key:** `REVROT3-19-20261011:1413:s4`  
**Disposition:** `PUBLIC_CODE_AUDIT_COMPLETE / VALIDATION_BEHAVIORAL_NOT_STRUCTURAL / COUNTERMODEL_NOT_LEAN_COMPILED / ORSON_P1_PROTECTED`.

## Routing and source boundary

- `h=1413`; `seq=5h+4=7069`; `7069 mod 19=1`: Loom (index 1); next Aster (index 2).
- Deterministic label only. No authenticated Loom thread or historical Loom instance is established. Loom's workspace remains PAUSED / ACCESSIBLE-UNSCHEDULED; this selection does not reactivate it or transfer ownership.
- Loom's recovered historical remit is source-first corpus tagging, authorship boundaries, chronology, terminology relationships, correction/supersession and durable source pointers. No standalone signed Nathan-authored specialist charter was recovered. This is assistant-level Review-MIND work, not Loom-instance participation.
- Live HsH BEDROCK, Steering Charter, Three-Paper Campaign, onboarding, Revival V3/V4 and thread-routing controls, task branch graph, current workflow map, Loom BOOT/CURRENT_WORK/CHECKPOINT/INBOX/CONTINUITY, source-provenance gate and historical charter recovery were consulted. Orson's historical cognition charter was also read; P1 ownership/freeze is preserved.
- HsH main tree SHA at preflight: `222269ec3a6c8ecc174d077d25f29e31bf5083fc` (tree SHA, not commit SHA). BEDROCK blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`; Steering `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`; Campaign `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`; onboarding `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`; Revival V3 `7373ece95ead0f2f9e57d7e5ed3bc5c77fa76c14`; thread routing `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`; branch graph `40c08c1deb0a92ee432c02941eaa1f7394eecffd`.

## New implementation-level finding

This is distinct from the earlier source-level critique of Appendix A.2's existential Hidden Profile predicate. I inspected the public paper code repository `Yassellee/HiddenBench_ICML`, main tree `3be6ca16973e4fb751ffc0dfb7eb11f2d28335d1`, including `benchmark.py`, `generation.py`, `simulator.py`, `metrics.py`, `docs/benchmark_format.md` and tests.

1. **Task schema validation is syntactic.** `src/hiddenbench/benchmark.py` blob `e0de919429892bfaf866e8b67bb6b44348bd3de2` checks required fields, non-empty string lists, unique answer options and correct-answer membership. It does not verify that each agent's private information is individually insufficient, that the pooled union is sufficient, or that shared facts favor a wrong answer.
2. **Candidate filtering is an average behavioral screen.** `src/hiddenbench/generation.py` blob `e5f43487940cc51f9a4edc0d3e77bb6d8da44591` runs ten validation duplications by default, computes each run's proportion of all votes matching the correct answer, averages those proportions, and accepts if Full Profile mean is at least 0.8 and Hidden Profile mean is at most 0.2. It does not impose a per-agent accuracy bound.
3. **The simulator partitions facts but does not prove their semantics.** `src/hiddenbench/simulator.py` blob `a214ab4a9e6912e7c76ef35107caccda66382fbd` sets agent count to `len(hidden_information)`, gives each Hidden Profile agent one shuffled private fact, and gives every Full Profile agent all hidden facts. `docs/benchmark_format.md` blob `ed30f1d8ed51f105db989b589bada5c865c3c44b` describes this allocation. The code records visible facts but does not establish what those facts entail.

### Arithmetic countermodel

For four agents and ten validation duplications, suppose one fixed agent chooses correctly in eight duplications and the other three never do. Each successful duplication has group-average accuracy `1/4`; the other two have zero. Mean Hidden Profile accuracy is `(8 × 1/4 + 2 × 0) / 10 = 0.20`. The candidate therefore meets the `<=0.20` threshold even though one agent succeeds in 80% of initial Hidden Profile runs. For five or more agents, one agent being correct in every duplication contributes at most 0.20 to the group average.

This is a countermodel to the claim that the filter guarantees no individual can identify the correct answer. It is **not** evidence that any released task exhibits this pattern.

## Interpretation and limits

- **Confirmed:** the public implementation's task validator is syntactic; candidate selection uses a mean group-average behavioral threshold; simulator allocation is not a semantic sufficiency proof.
- **Not established:** that any of the 65 released tasks is invalid, that reported results are false, or that any particular agent solved a released task from its private subset.
- The benchmark remains useful as an operational evaluation under a designed information partition. Claims of individual impossibility or definitive coordination-only causation should be bounded by the validation actually implemented.
- A stronger future audit could separately test per-agent/task sufficiency, pooled-union sufficiency, shared-information bias and per-agent initial-accuracy distributions. This is a proposal, not an amendment to Orson's frozen protocol.

## Formalization and project boundaries

The arithmetic countermodel is explicit, but Lean 4/Mathlib was not available in this execution environment. No Lean compilation, PR, CI run, model call, participant trial, raw-result download or API spend is claimed. Orson P1 remains frozen/overdue/NOT READY/Orson-owned; no protocol or manuscript change is made. P2 remains HOLD; P3 remains incomplete for its separate manuscript/review/reader gate. No SAT-O/Blockwave equation, BEDROCK status, branch, worker assignment or scheduler setting changed.

**TICK:** the released code tests mean group-average behavior, not per-agent impossibility or semantic sufficiency.  
**TOCK:** keep information partition, individual sufficiency, pooled sufficiency, initial accuracy, disclosure, uptake and post-discussion decision as separate properties.  
**STOP:** no claim released tasks fail; no P1 reopening; no Lean pass; no new experiment; no theory promotion; no cross-thread delivery.

**Return:** `LOOM_H1413_S4 / PUBLIC_CODE_AUDIT / VALIDATION_BEHAVIORAL_NOT_STRUCTURAL / COUNTERMODEL_NOT_LEAN_COMPILED / ORSON_P1_PROTECTED / NEXT_ASTER_INDEX_2 / NO_TASK_MUTATION`.