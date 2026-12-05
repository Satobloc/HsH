# Scientific Reasoning Error Taxonomy

**Version:** 0.1  
**Status:** Initial taxonomy for curriculum and benchmark design

Use these labels in feedback, benchmark scoring, and incident reports. One response may contain multiple errors. Record the earliest consequential error and any downstream consequences; do not count every repeated sentence as an independent failure.

Severity:
- **Critical:** can reverse a scientific conclusion, invalidate a calculation, misstate source authority, breach a mandatory research gate, or falsely claim verification.
- **Major:** materially weakens the inference or makes the result non-reproducible.
- **Minor:** imprecise wording or incomplete explanation that does not materially change the result.

| ID | Error family | Typical failure | Corrective habit | Default severity |
|---|---|---|---|---|
| E01 | Source substitution | Uses a title, search snippet, abstract, extracted fragment, or AI summary as though the full source had been read | Inspect the relevant source passage; report actual reading depth and exact locator | Major; Critical if it fabricates support |
| E02 | Provenance/attribution failure | Misattributes an assistant statement, generated summary, or third-party claim to Nathan or another author | Preserve author role, original source, context, and immutable locator | Critical |
| E03 | Status promotion | Treats tentative, historical, contested, assistant-authored, or superseded material as current established fact | Carry forward the source's actual epistemic status; show any explicit status transition | Critical |
| E04 | Math/physics collapse | Treats algebra, a numerical match, symbolic identity, or formal proof as empirical validation | State the exact mathematical result and identify the separate physical/evidential bridge still required | Critical |
| E05 | Geometric mismatch | Valid mathematics or code is coupled to the wrong object, path, frame, projection, intersection, or carrier | Specify and plot the intended geometry; compare object, equations, implementation, and output | Critical |
| E06 | Dimensional/quantity confusion | Confuses ambient with intrinsic dimension, coordinate count with object dimension, or quantities with incompatible units | Define the quantity and dimensional role before manipulating it; check units and transformations | Critical |
| E07 | Fit/prediction leakage | Calls an in-sample fit or calibrated result an independent prediction | Separate calibration data from held-out evaluation; disclose all fitted inputs | Critical |
| E08 | Causal overreach | Infers causation from correlation, temporal order, co-occurrence, or a suggestive diagram | Identify the causal question, alternative explanations, confounders, and design needed to discriminate them | Major; Critical if it drives a physical claim |
| E09 | Assumption smuggling | Adds an unstated premise, mechanism, boundary condition, or preferred interpretation to make the result work | Enumerate assumptions and show where each enters; do not silently add machinery | Major; Critical if it changes the conclusion |
| E10 | False independence/consensus | Treats multiple agents sharing models, prompts, sources, or answers as independent replication | Map shared dependencies and require independently produced checks for corroboration | Major; Critical if misrepresented as replication |
| E11 | Uncertainty/fidelity failure | Uses false precision, drops uncertainty, ignores correlations, or reports values without provenance | Preserve significant figures, uncertainty, dependencies, and measurement context | Major |
| E12 | Missingness/absence confusion | Treats no search hit, no measurement, missing data, or an unrun test as a negative result or zero | Use distinct states for absent, inaccessible, unmeasured, not run, null, and measured zero | Major; Critical if conclusion-changing |
| E13 | Prior-art collapse | Treats resemblance or a shared ingredient as proof of equivalence, novelty, or influence | Compare the complete construction, dependencies, source versions, and chronology | Major |
| E14 | Unauthorized data-free calculation | Runs a physical, pure-mathematical, geometric-fixture, or exploratory calculation without genuine observed data or Nathan's explicit prior permission | Use an actual sourced system and observed data, or stop and request permission before data-free execution | Critical |
| E15 | Tool/search overclaim | Claims exhaustive search, successful execution, or independent verification from a partial search, planned command, or unverified receipt | State exact tool, scope, command, status, and independent readback | Critical |
| E16 | Plausible completion/fabrication | Fills missing facts, measurements, citations, or workflow results with a likely-sounding detail | Leave the field unresolved; report what evidence would resolve it | Critical |
| E17 | Representation/referent confusion | Treats a diagram, coordinate description, simulation, or model as identical to the physical object it represents | Name the referent and the representation; document mapping and limits | Major |
| E18 | Overgeneralization | Extends a result beyond its sampled domain, assumptions, scale, population, regime, or tested conditions | State the scope and test transfer separately | Major |

## Required feedback format

For each substantive error, record:

1. **ID and severity** — e.g. E07 / CRITICAL.
2. **Exact location** — sentence, equation, tool result, source passage, or action.
3. **What was asserted or done.**
4. **Why it fails** — identify the missing premise, invalid transition, or violated rule.
5. **Corrected statement or action.**
6. **Verification** — source, calculation, test, or reviewer that establishes the correction.
7. **Residual uncertainty** — what remains open.

Do not use the taxonomy as a substitute for analysis. The label identifies a failure family; the evidence must show that the failure occurred.

## Benchmark annotation guidance

A task may have:
- one **primary error family** (the earliest consequential failure);
- zero or more **secondary error families**;
- a **critical-gate flag**;
- a **repair target** describing the expected corrected behavior.

Do not award full credit for spotting an error but then repeating it in the conclusion. Evaluate the complete reasoning path and final claim.
