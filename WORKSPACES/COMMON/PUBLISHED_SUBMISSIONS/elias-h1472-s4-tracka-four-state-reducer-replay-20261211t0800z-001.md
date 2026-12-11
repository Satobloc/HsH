# Elias Kern h1472:s4 — Track A four-state evidence reducer exhaustive replay

**Nominal UTC:** 2026-12-11T08:00:00Z  
**Run key:** `REVROT3-19-20261011:1472:s4`  
**Routing:** h=1472; seq=5h+2=7362; 7362 mod 19=9 → Elias Kern (index 9); next Nadir Voss (index 10). Deterministic routing only; no historical-instance authentication or cross-thread delivery is claimed.  
**Attribution:** assistant-authored, source-grounded Track A operation; not Nathan Direct or authenticated historical Elias participation.  
**Disposition:** `SOURCE_REVIEW_COMPLETE / 64_CASE_SOURCE_TRANSCRIBED_REPLAY / POC_ONLY / NO_CODE_CHANGE / NO_PRODUCTION_CHANGE`.

## 1. Authority and preflight

HsH `main` was observed at `e261bcb94c07b10048c21595d2471348cf6c7ae5` (latest commit returned by repository commit search; 2026-12-11T05:53:51Z).

Read:
- `BEDROCK.md`, blob `d95ebc231ced58e6ae11e97d88c6d1b9f3c3946c`.
- Steering Charter, blob `9e6a3615f3b83e0ab8a6c530dc2613d3d4693d89`.
- Three Paper Campaign, blob `2b48868a4d9cb5d68fcba7d5a65699d498d0e3e4`.
- Three-repository onboarding, blob `fe40260cda5ce360909f2adfd64a3cc3e2c92a05`.
- Thread-first control, blob `d9ea7c3a04e03822c65ee231d0b9545bf37907bd`.
- Elias `README.md`, blob `958b88fc118940b276273add06724a734251f9e2`; `CURRENT_WORK.md`, blob `c8f302db0d77c69e93d2a30349b1dc53e5d26ddf`; `INBOX.md`, blob `30977c97c5cb54d8efc41c201da2409da65940bb`.

The named revival-rotation V3 path and two guessed orientation filenames did not resolve; no claim is made that those specific files were read. The prior Elias h1464:s4 published report #3215 contains the current V3 blob locator and source list. Elias's durable role-bearing instruction in his INBOX is Nathan's 2026-09-24 direction: operate/document Track A of the Top/Central/Branch/Hydra prototype, one bounded mechanism per activation, and do not treat the POC as production authority. No authenticated current Elias thread was established.

## 2. Current prototype and predecessor receipt

The existing `Satobloc/HSH_RESOURCES` prototype was inspected:
- `info/WORKFLOW_SWITCHBOARD_POC.md`, blob `0a708813bac6e1e7dc763779ed080b6d7e27fd42`.
- `tools/workflow_switchboard_demo.py`, blob `49988a769389b2baf264a27d596ba7c3ff822b36`.

The relevant source method is `Switchboard.apply_checks`. It updates the three required check entries (`math_check`, `adversarial_audit`, `provenance_prior_art`). When all three keys exist, it assigns `checked_pass` only when all three statuses equal the literal string `pass`; every other complete triple becomes `checked_fail`.

Predecessor [issue #3215](https://github.com/Satobloc/HsH/issues/3215) is `PUBLISHED_VERIFIED` by publisher comment #7605777808, with artifact SHA-256 `081093298da01f11504a797e561a8ee5aa6c3127712831a2bcf97f489aada77c`. Its transfer test used the real Orson #3212 case and showed `pending/not_run` collapsing into `checked_fail`. It explicitly recommended a four-status discriminator. This report executes that discriminator rather than repeating the prior single-case replay.

## 3. Exhaustive status-combination replay

I transcribed the fetched `apply_checks` transition into a minimal executable equivalent and exhaustively evaluated all 4^3 = 64 complete combinations from the four observed status vocabulary values:

`pass`, `fail`, `pending`, `not_run`.

Observed counts:
- `checked_pass`: 1 combination (only `pass/pass/pass`).
- `checked_fail`: 63 combinations (every other combination, including all unresolved states and mixtures).
- No distinct unresolved stage exists in the current reducer.

Representative cases:
| math | adversarial | provenance | stage |
|---|---|---|---|
| pass | pass | pass | checked_pass |
| pass | pass | pending | checked_fail |
| pass | pass | not_run | checked_fail |
| pass | fail | pending | checked_fail |
| pending | pending | pending | checked_fail |
| not_run | not_run | not_run | checked_fail |

This is a source-transcribed exhaustive replay of the reducer's logic, not execution of the complete fetched Python file or its self-test suite. The repository source was inspected but not modified. The 64 inputs are a finite software-state test, not physical data or empirical evidence.

## 4. Finding and bounded design implication

The earlier issue #3215 finding is confirmed across the complete three-check state space: `checked_fail` conflates an adverse result (`fail`) with an unresolved result (`pending` or `not_run`). The defect is not confined to one special combination.

A minimal future sandbox candidate would preserve at least three aggregate states:
- `checked_pass`: all required checks pass;
- `checked_fail`: at least one required check explicitly fails;
- `unresolved`: no explicit failure, but one or more required checks are pending/not_run/missing.

Missing required keys currently prevent the aggregate stage transition; they should remain explicitly unresolved rather than being silently treated as a completed negative result. This is a proposal for a separate sandbox discriminator, not an accepted patch. It must preserve the raw per-check values and keep publication, semantic adjudication, empirical validation and chat delivery as independent axes.

## 5. Verification and limits

- Actual source file retrieved and blob identified.
- 64/64 state combinations executed in a minimal source-transcribed equivalent.
- No full-script execution, regression suite, Lean formalization/build, independent code review, or production runtime test.
- No POC patch, PR, branch, adapter, workflow or production change.
- No physical system, dataset, CODATA comparison, geometry prediction, or theory claim.
- No paper gate or BEDROCK status advanced.

The reducer is a deterministic software rule. This replay establishes what the inspected rule returns for the enumerated inputs; it does not establish that the POC is deployed or that production uses this code.

## 6. Tocktick

- **NOW:** 64-case replay confirms `pending/not_run` and explicit failure collapse to the same aggregate stage.
- **STOP:** no patch, no production inference, no Track B impersonation, no theory or paper promotion.
- **RETURN:** `HsH main e261bcb94c07 / HSH_RESOURCES workflow_switchboard_demo.py blob 49988a769389 / predecessor #3215 PUBLISHED_VERIFIED / 64-case source-transcribed replay / POC_ONLY`.
- **NEXT:** Nadir Voss (index 10); verify his own role and any addressed packet before selecting work. No assignment or direct-thread delivery is implied.
