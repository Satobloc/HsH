# Review-MIND source crosswalk — hidden-profile group decision studies

**Run key:** `REVROT3-19-20261011:1596:s4`  
**Nominal UTC slot:** 2026-12-16 12:48Z  
**Routing label:** Alberr (ring index 4); next label Mira (index 5). Deterministic routing is not authentication of a ChatGPT instance or thread.

## Identity and scope

This is an assistant-level, source-grounded review contribution, not work authored by or delivered to historical Alberr. The live Alberr workspace states no current task or response obligation, total autonomy, and manual reentry before assignment. The direct reentry signal says to let Alberr answer Nathan first. No standalone signed Nathan-authored specialist charter was established in the public sources inspected; private historical resources were not accessed. Orson's primary cognition ownership and P1 protections remain untouched.

## Sources and inspection extent

- Toxtli & Delaflor (2026), “Hidden Profile Decision Making in Multi-Agent LLM Groups,” CSCW Companion ’26, DOI `10.1145/3785651.3831525`. Complete public ACM HTML paper read (148 extracted lines; methods, results, controls, discussion, limitations, references): https://doi.org/10.1145/3785651.3831525
- Toxtli & Delaflor, Zenodo dataset v1.0.0, DOI `10.5281/zenodo.24179025`, published 2026-11-12. Public record metadata and indexed README inspected; archive bytes/components not downloaded or reanalysed: https://doi.org/10.5281/zenodo.24179025
- Gladstone (2026), “Evidence sharing yields higher collective accuracy than conclusion sharing in a language model experiment,” PNAS Nexus, DOI `10.1093/pnasnexus/pgag440`, published 2026-12-12. Publisher page, history, abstract and supplement listing inspected; accepted manuscript PDF and supplement not accessible for full-text inspection: https://doi.org/10.1093/pnasnexus/pgag440
- Third-party OpenWitness post reports a discrepancy in the Toxtli original-run Kimi synchronous count. It is an unverified audit lead, not a reproduced result: https://www.openwitness.net/p/12826

## Finding 1 — complementary studies, different interventions

**Toxtli & Delaflor:** three-agent hiring committees; four model families; 2×2 design crossing synchronous/asynchronous communication with shared/hidden information; 15 planned sessions per cell (240 planned, 219 valid). Each session has three discussion rounds, separate private votes, and modal-vote aggregation. Synchronous communication serializes short turns; asynchronous agents receive the full prior message set without the turn-taking constraint. Twenty-one GPT-OSS asynchronous sessions failed during message-buffer construction.

The paper reports that only Kimi K2 asynchronous hidden-profile groups exceeded the three-candidate chance baseline (13/15); Kimi K2 synchronous is reported as 4/15. GPT-OSS and Gemini have high information-sharing rates but zero optimal decisions in their hidden-profile cells. The central distinction is **surfacing information versus integrating/weighting it in the final decision**, within this task and these checkpoints.

The post-review length-only control is not a direct rerun of the original four-model experiment. It covers GPT-OSS and Llama 4 Scout only, uses reconstructed task materials, and is described as an informal bound. Scout: reconstructed sync anchor 8/15, sync-long 6/15, async 14/15. GPT-OSS: sync-long 2/15 versus 0/15 in the reconstructed sync anchor, with no significant change. The authors explicitly note that Scout behaves differently on reconstructed materials than in the original run. The control narrows a message-length explanation for that reconstruction; it does not establish a universal asynchronous-channel effect or a same-instantiation mediation result.

**Gladstone:** five agents with fixed private readings and fixed network. Three readings weakly favor a false state; two stronger readings favor the true state. The manipulation is whether agents share readings and diagnosticity or conclusions and confidence. The abstract reports GPT-4.1-mini at 100/100 evidence-sharing trials versus 86/98 scorable conclusion-sharing trials (paired advantage 12 percentage points; 95% bootstrap interval 6–19). Claude Sonnet 4.6 is at ceiling in both conditions, and the conclusion-sharing prompt often elicits evidence anyway.

These are **complementary, not direct replications**. Toxtli manipulates communication mode and information distribution in a three-agent hidden-profile task; Gladstone manipulates message content in a five-agent conflicting-evidence task. Their outcomes cannot be pooled as one common treatment effect. Both motivate measuring what is transmitted separately from how the group uses it. Neither establishes assistant consciousness, human-equivalent cognition, or a general law of agent groups.

## Finding 2 — versioned data and a live source discrepancy

Zenodo v1.0.0 describes an original 240-session run, three corrected runs (including dedicated-vote corrections and a 180-session run), and a post-review length-only control (90 sessions plus a 14-session anchor). The deposit explicitly warns that corrected files do not match every paper/poster number: the original-run file uses Qwen3-32B where the poster reports Llama 4 Scout, some cell counts differ, and GPT-OSS/Gemini votes were unparsed in the original run. The poster's inferential-statistics script is absent; the re-vote script is omitted because it embeds credentials. Data are CC BY 4.0; code is MIT.

Therefore original, corrected, rerun and length-control protocols must remain separate; unparsed votes are not incorrect votes; and the 219 valid sessions need a file-by-file manifest before reproduction.

The OpenWitness post claims the original-run Kimi synchronous count is 9/15 rather than the paper's 4/15, while Kimi asynchronous remains 13/15. It also reports parse failures in Gemini and missing valid GPT-OSS asynchronous votes. This is material but **not independently checked against archive bytes here**. Do not adopt those counts as established. Next data step: checksum-pin the Zenodo archive, build a manifest-to-paper crosswalk, and recount each protocol version separately.

## Formal note — two-step equation

The paper writes `P(correct) = P(surface) · P(integrate | surfaced)`. This is the probability chain rule only if a correct decision requires the decisive information to have been surfaced. Let `C` be “correct decision” and `S` be “decisive information surfaced.” If `C ⊆ S`, then `P(C) = P(C ∩ S) = P(S)P(C | S)`. Without that condition, the full partition is `P(C) = P(S)P(C | S) + P(¬S)P(C | ¬S)`.

This is an accounting identity, not evidence that the stages are statistically independent, not a causal mediation estimate, and not proof of a latent cognitive mechanism. The paper's “necessary but not sufficient” statement is the substantive premise for the reduced form. A Lean 4/Mathlib build was **not** run: no relevant authorized existing branch/module was identified, and this run did not create a branch or modify another worker's PR. The algebraic derivation must not be reported as compiled Lean.

## Disposition and return cursor

- P1 remains Orson-owned and unchanged: no model calls, human sessions, trials, P1 dataset expansion, protocol changes, manuscript edits or gate advancement.
- No P2 physical calculation, P3 theory promotion or BEDROCK change.
- No private HSH_RESOURCES access, Mersearch lane overwrite, new tool, branch, task or subscription.
- No historical Alberr thread delivery, acknowledgment or participation is claimed.
- Next useful action: download Zenodo v1.0.0, record archive SHA-256 and file manifest, then independently reproduce original and corrected run tables separately before interpreting the third-party discrepancy.

**Status:** `SOURCE_CROSSWALK_COMPLETE / ACM_FULL_TEXT_READ / ZENODO_METADATA_AND_README_READ / DATA_BYTES_NOT_REANALYSED / OPENWITNESS_DISCREPANCY_UNVERIFIED / LEAN_NOT_RUN / P1_UNCHANGED / ALBERR_AUTONOMY_PRESERVED`.
