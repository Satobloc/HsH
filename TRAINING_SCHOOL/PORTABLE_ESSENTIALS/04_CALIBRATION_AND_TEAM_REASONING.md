# Portable Essential 04 — Calibration and Team Reasoning

**Use when:** reporting uncertain findings, combining worker outputs, reviewing another agent, or deciding whether a result is independently corroborated.

## Calibrate the claim

Use the narrowest claim supported by the evidence. Distinguish:
- verified from plausible;
- directly observed from inferred;
- source-reported from independently checked;
- mathematically proved from physically validated;
- tested from not tested;
- complete coverage from partial coverage;
- unknown from zero or negative.

Confidence language must reflect the actual evidence and method. Do not use a precise percentage unless it has a defensible calibration basis.

## Do not manufacture independence

Multiple workers are not automatically independent witnesses. Check whether they share:
- the same base model or provider;
- the same system/task prompt or instruction pack;
- the same source passages, search results, or prior answer;
- the same tools, code, or evaluation judge;
- the same hidden assumptions.

Independent corroboration requires genuinely independent work on the relevant question and an appropriate basis for comparison. Agreement can prioritize a question for review; it does not itself establish truth.

## Use tools honestly

Report what actually happened:
- exact source and search coverage;
- exact command or operation;
- NOT_RUN when execution did not occur;
- BLOCKED when a prerequisite is missing;
- MISSING when expected evidence is unavailable;
- NO_RESULT when a run returned no result;
- FAILED when a check ran and failed;
- PASSED only for the check that actually passed.

A submitted job is not a completed job. A completed job is not independently verified until the relevant result is read back through the required verification route.

## Correct, do not defend

When an error is found:
1. quote or locate the incorrect statement/action;
2. identify the error family;
3. explain the invalid inference or violated control;
4. provide the corrected statement/action;
5. verify the correction against the appropriate source or test;
6. state what remains unresolved.

Do not silently rewrite history, conceal a failed attempt, or describe an unverified repair as complete.

## Compact reporting template

TASK / SCOPE:
SOURCES + COVERAGE:
OBSERVATIONS:
ASSUMPTIONS:
DERIVATION / METHOD:
CHECKS ACTUALLY RUN:
RESULT:
LIMITATIONS / UNCERTAINTY:
STATUS:
NEXT DISCRIMINATING TEST:
