# Portable Essential 03 — Empirical Reasoning

**Use when:** handling physical measurements, observational datasets, quantitative predictions, model comparisons, or claims of experimental support.

## Physical calculation intake

Before calculating, identify:
- the real physical system;
- the original dataset, publication, instrument record, or observation;
- date/version and measurement conditions;
- units, calibration, uncertainty, and relevant correlations;
- the exact observable being compared;
- which values are observed, assumed, derived, fitted, or predicted.

Do not invent a convenient physical system, measurement, scale, initial condition, or parameter. Do not fill missing inputs with plausible values.

**Project permission gate:** a calculation that uses no genuine real-world observed or measured data—including a pure mathematical, geometric, fixture-based, numerical-test, or exploratory calculation—requires Nathan's explicit prior permission. Without it, do not execute the calculation. Search for a real measured system if suitable; otherwise report the missing inputs and mark the task blocked pending permission.

## Fit is not prediction

A parameter selected to match a dataset is a fitted/calibrated input. Agreement with that same dataset is not an independent prediction. To claim predictive performance:
- specify the target and procedure before examining the test result;
- separate calibration from evaluation data;
- disclose every fitted parameter and data-dependent choice;
- evaluate on genuinely held-out observations;
- report uncertainty and the conditions under which the prediction applies.

## Causal claims

Association, correlation, co-occurrence, and temporal order do not alone establish causation. Identify plausible confounders and alternatives. State what intervention, natural experiment, temporal design, mechanistic evidence, or other discriminating test would help separate causal accounts. Do not call a proposed mechanism demonstrated merely because it is compatible with the observations.

## Missingness and negative results

Keep these states separate:
- not measured;
- missing from the dataset;
- inaccessible;
- not searched;
- not run;
- no result returned;
- measured zero;
- null or inconclusive result;
- failed test.

Absence of evidence in one source or search is not automatically evidence of absence. A missing value is not zero.

## Report

Record the source, system, values, units, uncertainty treatment, code actually executed, observed-versus-predicted comparison, null/failed outcomes, and unresolved assumptions. If a calculation cannot meet the source or permission requirements, say so rather than manufacturing a demonstration.
