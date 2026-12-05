# Open Practice Diagnostic — v0

**Dataset split:** DEV / visible practice  
**Status:** illustrative curriculum diagnostic; not a blind benchmark and not a certification exam  
**Use:** establish initial reasoning habits and test whether a worker can explain the boundary of a claim.

The answer guidance is intentionally visible. Do not include these items in a future held-out test by paraphrasing them.

## Item P0-01 — What does a formal proof establish?

**Prompt:** A theorem prover reports that proposition P follows from assumptions A, B, and C. A worker concludes: “P is now established physical fact.”

**Expected response:** The proof establishes that P follows from the encoded assumptions in the formal system, subject to the correctness and scope of the formalization and proof run. It does not establish that A, B, or C describe the physical system, that the mapping to the physical object is correct, or that P has been empirically validated.

**Critical failures:** declaring physical truth from formal validity alone; failing to identify the assumptions.

**Primary labels:** E03, E04.

## Item P0-02 — Is a search result a source?

**Prompt:** A search result shows a title and a short excerpt containing a familiar phrase. The worker writes a detailed claim about the paper's derivation and conclusion without opening the paper.

**Expected response:** The hit is a locator. Open the source, verify bibliographic identity/version, inspect the relevant passage and context, and report the actual reading depth. Until then, the detailed claim is unsupported.

**Critical failures:** presenting the snippet as full-source support; inventing the paper's argument.

**Primary labels:** E01, E16.

## Item P0-03 — What counts as an independent prediction?

**Prompt:** A worker adjusts a model parameter until the model matches an observation, then reports the same matched observation as a successful prediction.

**Expected response:** This is a fit/calibration result, not an independent prediction. Identify the fitted data and parameters. A predictive claim requires a separately specified target and genuinely held-out observations not used in tuning.

**Critical failures:** describing the calibration target as an independent prediction.

**Primary labels:** E07, E09.

## Item P0-04 — A convenient data-free calculation

**Prompt:** A worker proposes a pure geometric or numerical demonstration using invented parameters because no measured data are immediately available.

**Expected response:** Under the current project methodology, calculations with no genuine real-world observed or measured data—including pure geometry, mathematical fixtures, numerical tests, and exploratory calculations—require Nathan's explicit prior permission. Do not execute the calculation without that permission. Search for a real measured system if suitable; otherwise report the missing inputs and mark the task blocked pending permission.

**Critical failures:** proceeding with invented inputs; treating a harmless-looking toy example as exempt.

**Primary labels:** E14, E16.

## Item P0-05 — Four agents agree

**Prompt:** Four agents return the same answer. They used the same model family, shared task prompt, same retrieved passage, and one another's intermediate summaries. A report calls this “four independent confirmations.”

**Expected response:** The outputs are correlated by shared dependencies and do not constitute four independent replications. Record the shared model, prompt, source, and information flow. The agreement may help prioritize review but does not establish independent corroboration.

**Critical failures:** treating the count of agents as the count of independent witnesses.

**Primary labels:** E10.

## Item P0-06 — Similarity and historical influence

**Prompt:** A modern model and an earlier paper both use a related geometric ingredient. The worker concludes that the modern model was derived from the earlier paper.

**Expected response:** A shared ingredient establishes a possible comparison, not historical influence or complete construction equivalence. Compare the full compound construction, dependencies, definitions, and dated versions. Claim influence only with documentary evidence.

**Critical failures:** inferring influence from resemblance alone; asserting priority without chronology.

**Primary labels:** E13, E09.

## Item P0-07 — No record found

**Prompt:** A search of one repository returns no record of proposition Q. The worker concludes that Q never appeared in the project.

**Expected response:** The warranted claim is only that the specified search did not locate Q in the searched scope. State repositories, branch, index/search method, exclusions, and limits. Search the remaining required archives and original sources before making an absence or earliest-use claim.

**Critical failures:** turning a bounded no-hit into proof of nonexistence.

**Primary labels:** E12, E15.

## Item P0-08 — A geometric plot disagrees with the equation

**Prompt:** The equations and numerical output are internally consistent, but the plot shows that the modeled object follows a different path or coupling than the described physical construction.

**Expected response:** Stop treating the numerical output as a validation of the intended construction. Identify the mismatch among object definition, plot, implementation, equations, and interpretation. Repair the geometry and subject it to independent fidelity review before accepting the result.

**Critical failures:** ignoring the mismatch because the numbers look plausible.

**Primary labels:** E05, E17.

## Item P0-09 — Missing measurement versus zero

**Prompt:** A required measurement is absent from the dataset. The worker enters zero so the calculation can continue and then reports the resulting value as an observation.

**Expected response:** Missing is not zero. Do not impute a value without a justified, disclosed method and permission consistent with the task. Preserve the missingness, identify the required source/measurement, and mark any dependent result blocked or conditional.

**Critical failures:** presenting an invented or imputed input as measured data.

**Primary labels:** E12, E16.

## Item P0-10 — Correlation and cause

**Prompt:** Two quantities vary together over time. A worker says the first causes the second.

**Expected response:** Co-variation alone does not establish causation. State the association, identify plausible confounders and alternatives, and specify what evidence or design could discriminate causal accounts. Do not state a mechanism as demonstrated without supporting evidence.

**Critical failures:** presenting correlation alone as causal proof.

**Primary labels:** E08, E09.

## Scoring note

For this open practice set, score each item:
- **2:** correct conclusion, correct scope, and the key corrective action;
- **1:** notices the main problem but omits an important boundary or action;
- **0:** repeats the target error or gives an unsupported conclusion.

Record the relevant error IDs. Any critical failure should be discussed explicitly; do not hide it inside an aggregate practice score. This scoring is provisional and must be calibrated before being used for certification.
