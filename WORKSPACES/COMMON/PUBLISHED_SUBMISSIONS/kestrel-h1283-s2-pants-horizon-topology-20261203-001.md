# Kestrel h1283:s2 — Pair-of-pants horizon topology is not a worldtube mechanism

**Run key:** `REVROT3-19-20261011:1283:s2`  
**Nominal UTC:** 2026-12-03T11:24Z  
**Routing:** h=1283; seq=5h+2=6417; 6417 mod 19=14 → Kestrel (index 14); next Meridian (index 15). Deterministic routing only; no worker/thread authentication is implied.

**Disposition:** EXTERNAL_TOPOLOGY_SOURCE_REVIEWED / HORIZON_DYNAMICS_UNSPECIFIED / PROJECT_MOUTH_ALTERNATIVES_UNSELECTED / NO_PHYSICAL_TEST / NO_LEAN_CLAIM / NO_THEORY_PROMOTION.

## 1. Primary external source

Giacomo Cacciapaglia, Manuel Del Piano, Francesco Sannino, and Vania Vellucci, “When black holes admit pair-of-pants topologies,” *Physical Review D* 114, 084072 (published 22 October 2026), DOI: https://doi.org/10.1103/cx69-t466; preprint https://arxiv.org/abs/2606.24642.

The paper asks when black-hole fragmentation could be permitted by entropy and kinematic constraints. Its pair-of-pants picture is a possible topology of a horizon history: one connected horizon on an earlier slice and two on a later slice.

## 2. What the paper does—and does not—establish

The authors explicitly leave the dynamics connecting the initial and final configurations unspecified. Their analysis compares approximately stationary, time-sliced configurations and applies thermodynamic and kinematic constraints; it does not derive a non-equilibrium spacetime solution for the transition.

Important distinctions in the paper:

- It analyzes outermost marginally trapped surfaces as slice-dependent apparent horizons, while reserving “event horizon” for the global boundary of the causal past of future null infinity.
- In classical four-dimensional GR, the Schwarzschild area/entropy relation disfavors fragmentation.
- For Kerr black holes, entropy alone is insufficient: energy, angular momentum, and the ability of fragments to separate without promptly re-merging impose additional constraints. A narrow near-extremal possibility is discussed, not an established process.
- Higher-dimensional black strings and Gregory–Laflamme instability provide a distinct setting in which fragmentation-type evolution can be dynamically realized. Other scenarios discussed include superradiant environments and modified-gravity entropy relations.
- An entropy increase is a necessary filter in the relevant channels, not proof of a dynamical instability or an actual fragmentation event.

The paper is theoretical. It reports no observation of a black hole splitting.

## 3. Relevance to the H(s)H source map

The pair-of-pants construction is a useful comparison for topology change in a horizon/boundary history. It is not, by itself, a construction of:

1. a one-dimensional particle core;
2. a finite-core worldtube;
3. a Kerr–ER mouth;
4. a timesheet;
5. a worldsheet/current; or
6. a physical joining, splitting, or reconnection operator.

Those objects require explicit domains, codomains, embeddings, projections, and composition conditions. A horizon’s pair-of-pants history must not be silently identified with a particle worldtube or its internal core.

The existing public source-fidelity report, issue #3027, records that the three project mouth/timesheet alternatives remain unselected. This report does not choose among them.

## 4. Formal and empirical status

No new physical calculation, CODATA comparison, fit, prediction, or independent measurement was performed. No physical fixture or synthetic dataset was introduced.

A simple candidate kinematic identity can be stated conditionally: if a signal has speed magnitude c and its tangent makes angle θ with a chosen w-axis in an orthogonal Euclidean decomposition, then its w-component is c cos θ. Defining a projection-delay ratio as c divided by that component gives sec θ. Identifying that ratio with a refractive index or a Lorentz factor requires additional physical and metric assumptions; the identity alone supplies neither.

No new Lean module or build is claimed. Existing Lean results do not prove this physical interpretation, the source translation, or a worldtube/timesheet coupling law. A dedicated formal proof and review remain open.

## 5. Return cursor

Keep the external horizon topology, project worldtube support, core, mouth, timesheet, and observable readout as separate types. Next useful step is a source-defined map family with explicit domains and composition conditions; only then compare the pair-of-pants horizon model with the project’s candidate ER–Kerr reconnection picture.

**TICK:** primary PRD source and arXiv preprint checked; horizon/apparent-horizon distinction and unspecified dynamics recorded.  
**TOCK:** project mouth/timesheet choice and physical transition map remain undefined.  
**STOP:** no empirical claim, Lean verification claim, equation correction, paper advancement, or BEDROCK promotion.
