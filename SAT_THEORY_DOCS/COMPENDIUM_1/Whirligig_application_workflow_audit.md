# Is the Whirligig doing its intended job?

## Application-by-application audit against the clarified design

**Question audited:** does an application actually take two equations, encode their relevant information as hemisphere curves, mechanically combine them into a torus trace, reconstruct a tractable equation of that trace, and use it as a target for conventional derivation—potentially repeating the process recursively?

**Finding:** **none of the supplied applications demonstrates that entire workflow.** This is not because a unique answer, an output-only inverse or a completed physical unification is missing. Those are not the acceptance criteria. The central findings are more practical:

1. The executable Donut genuinely implements much of the geometric composition, but stops before reconstructed-equation search and conventional derivation testing.
2. Several advertised physics applications never document a run through that machinery at all.
3. The exact beam/SU(2) work contains valid mathematical connections, but they were derived directly, not discovered by reconstructing a two-input Donut trace.
4. **New tests in this audit provide positive evidence for the mechanism:** eight independent input-curve coefficients remain locally distinguishable in one controlled composition test; recorded transport compensation can close the discrete pointer; and changing settings substantially changes reconstruction error. These are partial successes, not a completed derivation-search demonstration.

The work below preserves the intended instrument. It does not substitute a generic field-fitting system or require the composite curve to identify its sources without the recorded settings.

---

## 1. The correct acceptance criteria

For an application to count as a completed demonstration, look for these artifacts:

**A. Two actual inputs.** The equations, or their specified relevant-domain representations, must be given. A sample of one solution can be sufficient for a trajectory-level investigation, but should not be silently promoted to a representation of the complete original equation.

**B. Faithful input curves.** State the encoding, domain, normalizations and permissible side information. The point is to carry the intended information into the mechanism, not to forbid metadata.

**C. Actual geometric combination.** The recorded settings and constraints generate a pointer trace dependent on both curves. A diagram or assertion that the inputs “share a substrate” is not a run.

**D. A reconstructed target equation.** Produce an independently evaluable mathematical description of the composite, with error bounds if approximate. Merely writing “the output of the Whirligig” is not the compact target sought.

**E. A useful settings search.** Compare candidates under fixed fidelity criteria: closure, regularity, description size and evaluation/derivation cost. Multiple outputs are expected and useful.

**F. Conventional link testing.** Work algebraically from or toward the proposed target to determine what relationship it establishes between the inputs. This validates the usefulness of that target; it is not replaced by an inverse decoder.

**G. Recursive refinement, when claimed.** Feed the reconstructed equation and one input back into the same defined pipeline, preserving domains and settings, then test the additional proposed links.

No application needs to solve all of physics to pass these criteria. A small worked pair would be enough.

### Two corrections to the previous audit

- A settings/history-conditioned inverse is a possible information-retention diagnostic, **not the main required output and not an output-only decoding requirement**.
- A valid direct operator correspondence is useful mathematics, but **does not itself demonstrate that the Whirligig discovered an intermediate equation**.

The earlier ledger has been updated on these points. Its numerical findings remain applicable; several earlier success criteria were aimed at the wrong deliverable.

## 2. Results by application

Source identifiers S01–S17 refer to the earlier `Whirligig_source_manifest.md`. The machine-readable application matrix accompanies this report.

### 2.1 The executable “Navier–Stokes” Donut — genuine partial implementation

**Sources:** S04/S05, the two byte-identical Python uploads.

**What actually runs:** two analytic velocity fields are sampled on a finite grid. Their retained Fourier coefficients are serialized into periodic latitude curves on opposite hemispheres. The code evaluates both grooves, transforms the followers, builds the crossbar and transported perpendicular frame, rotates the pen direction and intersects its ray with the torus.

That is not an empty visualization: the construction actually combines data-dependent geometry. The input-curve round trips previously reproduced the retained fields to roughly machine precision.

**Where it stops:**

- It does not produce a compact reconstructed equation of the final trace.
- It does not search recorded settings for the most tractable target.
- It does not derive either input expression from or toward a reconstructed target.
- It has no recursive target-input adapter or recursive search.
- Its original inverse diagnostic covers the hemisphere codec, not the entire moving-pointer readout.

**Actual defects that interfere with the intended job:**

- The first-hit function selected a later torus intersection at **28 of 16,000 default samples**. A near-zero wall residual did not detect this.
- The default one-lap output has endpoint gap **0.538261** in the code's geometric units.
- The frozen traversal/pen settings are not a curvature or reconstruction-cost optimization.
- Moving-frame transport is discretized, so candidate comparisons need resolution controls.

**Important scope correction:** it is not necessary for these trial fields to be stationary Navier–Stokes solutions for the geometric compositor to be tested on their formulas. The lack of a PDE solve prevents calling the result an NS solution or theorem; it does **not** invalidate their use as two test inputs. The previous ledger did not distinguish those questions clearly enough.

**Verdict:** **the input-encoding and composition stages exist; the central reconstruction-and-derivation-search stages are missing.** This is the nearest supplied implementation to the intended instrument.

### 2.2 GR–QM / Schwarzschild–hydrogen — the proposed application has not been run end to end

**Sources:** S01, S08, S10, S11, S14.

The documents name the intended pair and discuss curvature, eigenmodes and scale–rotation representations. They do not supply a corresponding pair of explicit hemisphere encodings, a recorded Donut run, the resulting reconstructed target equation, and conventional derivations connecting it to those inputs.

The early UI prototypes sample and transform a four-coordinate trajectory. They are not a demonstrated two-input Donut calculation. Likewise, the curvature–Laplacian hinge is asserted as a relation; it is not recovered from an output trace.

**Why this does not meet the design:** the documents jump from a common representation to statements about the desired connection, skipping the target-generation experiment that the Whirligig is meant to perform.

**Verdict:** **unexecuted as a Whirligig derivation-search application in this upload set.** This is an absent workflow, not a failed proof that no suitable configuration exists.

### 2.3 Maxwell electric/magnetic duality — proposed test, not a demonstrated test

**Source:** S02, roughly lines 300–480.

The canon proposes encoding electric and magnetic flux loops, calculating their holonomies, and using the mismatch to perturb torus phase rates. However, the actual field configuration, numerical loop encoding, concrete connection, computed trace and reconstructed equation are not supplied. The input-to-loop relation is written schematically as a proportionality/association rather than an implemented map.

There is also a design problem in the **holonomy-only** substitute: a relative holonomy is a compressed signature, not automatically a carrier of the full two-curve content. If the two holonomies are equal, their relative holonomy is the identity, regardless of which equal pair produced it. An output driven only by that mismatch cannot distinguish all such pairs, even when the connection and readout settings are known. Restricting the input family or retaining additional geometric state could repair that; it is not a criticism of the richer crossbar mechanism.

**Verdict:** **a useful proposed benchmark, but neither executed nor shown content-preserving in the stated reduced form.**

### 2.4 Dirac / Foldy–Wouthuysen — suggested future input pair only

**Source:** S02, near the Maxwell discussion's end.

This pair is suggested as an alternative with an established mathematical relationship. There is no implemented encoding, run or target. It should be listed as a benchmark opportunity, not an application success or a failed trial.

**Verdict:** **not attempted in the supplied record.**

### 2.5 Exact forced orbit / elastic-foundation / SU(2) — valid mathematics, different achievement

**Source:** S12, `whirligig_exact_backhall.pdf`.

The exact forcing construction, beam transfer, SU(2) map and linearized sidebands survive independent recomputation. These are genuine positive results.

But the note selects an explicit four-dimensional orbit, derives its required forcing and compares the resulting operator with beam theory. It does not start with two hemisphere inputs, run the moving-pointer mechanism and reverse-engineer a discovered composite equation.

**Verdict:** **a successful analytical model/translation and an excellent reference case; not a completed test of the intended two-input target finder.** The earlier audit overstated its relevance when presenting it as the strongest answer to whether the instrument was doing its job.

A worthwhile experiment would be to make the Whirligig rediscover a useful connecting target for a pair from this already-understood sector. The conventional mathematics then supplies an independent check rather than an answer inserted into the reconstruction.

### 2.6 Nuclear masses, helium effects and flavour/CP — results asserted downstream of missing machinery

**Sources:** S01, S11, S13–S15.

These sections discuss smoothing, nuclear topology, masses, CP quantities and helium observables, but do not document two encoded equations producing a particular torus trace and a reconstructed derivation target.

The framework conversation's He-3 “test” is explicitly a thought test. It narrates a numerical solve without providing the computation. It cannot establish that the geometric machinery was exercised.

**Verdict:** **not demonstrated as Whirligig applications.** The first missing artifact is not a more accurate mass value: it is a traceable run from two input equations to a target equation. Numerical and physical issues in the proposed downstream formulas are secondary to that workflow gap.

### 2.7 Pulsars, dark matter and rotational thresholds — sector hypotheses, not logged target-finder runs

**Sources:** S09, S10, S13, S14.

The records state predicted thresholds and observational interpretations, but do not connect them to an actual two-input geometric computation with recorded settings and a reconstructed target.

**Verdict:** **no demonstrated use of the complete target-finding workflow.** A stellar model may ultimately test the physics, but it cannot replace the missing record of what the Whirligig actually did.

### 2.8 Electrogravity / rotational history — experiment idea without a computed composite target

**Source:** S13.

The battery/centrifuge and old/new turbine discussions propose a possible use. The generated magnitude estimates are not accompanied by the input-curve pair, run, output equation or derivation linking it to a force/mass observable.

**Verdict:** **not an executed Whirligig calculation.** Before arguing about apparatus sensitivity, the proposed force law would have to emerge from a documented target-generation and derivation sequence.

### 2.9 Neutrino/photon and “simplification” claims — descriptions without the required computation

**Sources:** S10, S17.

These passages call the geometric process a successful translator or refer to a neutrino-to-photon example. They do not provide the corresponding worked two-input construction and target reconstruction.

**Verdict:** **narrative applications, not demonstrated runs.**

## 3. New experiments focused on the actual design

The following tests were performed for this audit. They were **not** present in the historical application records and must not be counted as their accomplishments. The uploaded solver and mini-app remain unchanged.

### 3.1 Is the mechanical composition obviously destroying all input distinctions? No.

I isolated the composition stage using the uploaded hemisphere evaluator, frames and crossbar construction, with an externally corrected first-positive-root readout. The two input latitude signals each had two cosine and two sine coefficients: **eight independent coefficients in total**.

With settings fixed and known, I independently perturbed each coefficient and computed the sensitivity of the sampled torus output. The resulting numerical Jacobian had:

- **rank 8 out of 8**;
- condition number **32.73**;
- relative change **4.57 × 10⁻⁹** when the finite-difference step was halved.

**Interpretation:** at this tested point, all eight coefficient directions left independently distinguishable first-order signatures in the composite. This is positive evidence that the actual mechanical mapping can retain both inputs' distinctions locally; it is not intrinsically doomed to collapse everything into a single undifferentiated signal.

**Limits:** this is a small, finite-dimensional, discrete, local test. It is not global information preservation for arbitrary equations. It does not ask the curve to identify its inputs without settings, and it does not establish a derivational connection between those equations.

### 3.2 Can tunable settings produce a self-reconnecting output? Yes, in the discrete model.

Using the actual trial-field encodings, I changed the torus major radius from 1.60 to **1.65**, leaving the ball/tube radius at .55. The code's annulus/carrier ratio then becomes **4**, an even integer. Integer input traversal rates return the groove positions and the sphere orientation after one carrier lap.

The transported pen frame still acquires a phase. I measured that recorded phase and adjusted the pen angular rate to compensate. This is a scalar transport-history correction, not a copy of the input coefficients.

Across nine settings, the **4,097-point discrete outputs closed to approximately 10⁻¹⁴**.

This matters: the default failure to close is not evidence that the mechanism cannot be closed. A concrete configuration/phase correction closes its discrete forward model.

It is not yet an exact continuous closure certificate. At finer resolution with the same recorded setting, closure errors returned at the few-thousandths level, because the transported frame itself is resolution-dependent. That identifies a numerical task: converge the transport and closure solve together.

The trial retained the existing **prescribed annulus-and-pin kinematics**. It did not repair or validate literal no-slip rolling.

### 3.3 Does tuning affect how easily the output can be reconstructed? Yes.

I varied the lower-groove phase over **0, .7 and 1.4 radians**, and the pen winding over **1, 5 and 17**, with the closure correction described above. Each output was approximated using the same 128-harmonic real Fourier representation.

The sampled RMS reconstruction errors ranged from **0.02838 to 0.13343** in code units—a factor of about **4.70** at the same equation size.

Thus settings change the tractability of reconstructing the resulting equation, exactly as the design anticipates. This test ranked **approximation error at fixed representation size**, not total symbolic derivation time and not a global optimum. A smoother-looking curve was not simply assumed to be cheaper.

### 3.4 Did reconstruction produce a dependable compact target? Not yet.

The best coarse setting had lower-groove phase **1.4** and nominal pen winding **1**. I exported its actual 128-harmonic equation coefficients. In the convention

\[
C_K(t)=c_0+2\Re\sum_{j=1}^{K}c_j e^{2\pi ijt/T},
\]

the coefficient vectors describe all three spatial coordinates. The settings and conventions are recorded with the equation.

This is a genuine reconstructed **approximate target**, not merely the instruction “rerun the entire Whirligig.” It is also not yet accurate enough to treat as an exact input-preserving substitute.

Independent midpoint checks on a twice-finer transported trace gave RMS error **0.02936**, maximum **0.19097**, for the initial 128-harmonic fit. A better-resolved 16,385-point reconstruction, checked against 32,769 points, gave:

| Harmonics per coordinate | Held-out vector RMS error | Held-out maximum error |
|---:|---:|---:|
| 128 | 0.02854 | 0.24075 |
| 512 | 0.02483 | 0.24340 |
| 1,024 | 0.02479 | 0.24639 |

The torus tube radius is .55, so these errors are not negligible relative to the cross-sectional geometry. More Fourier terms did not remove the problem. Shared-node differences between the two resolutions had RMS **0.00595**, showing that geometric transport error also contributes. The maximum adjacent step decreased from **0.2259** to **0.1271** under refinement; those numbers do **not** by themselves prove a true discontinuity.

**Why reconstruction is difficult here:**

- the original B encoding contains 240 serialized harmonics and is traversed at approximately 13 turns per carrier lap;
- the coarse 4,096 periodic samples are below twice the nominal fastest base harmonic, even before tanh and moving-frame nonlinearities;
- the moving frame adds accumulated numerical error;
- first-positive intersections with a nonconvex torus can develop grazing/branch complications;
- a fixed global Fourier basis may be inefficient for sharply varying portions of the curve.

The evidence does not yet isolate one cause. Adaptive geometric sampling, converged transport, branch-event diagnostics and piecewise/alternative reconstruction should precede any claim that a compact exact equation has been found.

The JSON therefore labels both exported reconstructions as **approximate diagnostic targets, not verified derivation links**.

## 4. Why none of the supplied applications completes the job

The main failure is **workflow omission**, not proof that the geometric proposal is impossible.

### Omission 1: replacing the mechanism with an assertion

Several documents name a pair of theories, mention a common sphere and announce the desired correspondence. The intended machine was supposed to generate an intermediate equation that could be checked. That intermediate is not shown.

### Omission 2: stopping at a drawing

The executable reaches the output trace, but has no dedicated target-reconstruction stage, no error-controlled compact-equation export and no cost-ranking loop. A mathematically defined forward trace is useful, but does not automatically supply an inexpensive algebraic target.

### Omission 3: changing to a compressed signature without checking fidelity

The canon sometimes replaces the full moving-pointer construction with a relative holonomy or fixed torus phase flow. Those can compare selected features, but a mismatch-only object can discard common content. They should not be called interchangeable with the full-content mechanical construction without showing the equivalence.

For example, if torus phases are defined simply as the two traversal parameters, then the bare phase embedding contains the rates but not the input groove shapes. Additional geometric coupling must actually carry those shapes into the observable.

### Omission 4: no conventional test of a discovered target

No supplied record demonstrates: “these two inputs produced this previously unknown composite equation; here is the conventional derivation validating it as a useful intermediate.” That is the essential missing application-level evidence.

### Omission 5: no recursive implementation

There is no completed adapter that takes an output spatial equation, re-encodes it consistently as a hemisphere input and executes the next search step, while tracking reconstruction error and derivation provenance. Recursion is a promising design feature, not an existing demonstrated result.

## 5. The narrowest next task that would establish a real success

Use **one small pair with a known nontrivial conventional relationship** as a reference, without feeding that relationship into the target reconstruction. The initial goal is not GR–QM unification.

1. Declare the exact input representation and relevant domain.
2. Use the literal crossbar/pen mechanism, not only relative holonomy.
3. Correct first-hit selection and converge transport.
4. Search rolling/phase/circuit settings under explicit closure and fidelity tolerances.
5. Reconstruct one target equation at a declared cost and error.
6. Conventionally establish whether it helps connect the inputs.
7. Re-encode that target with one original input and demonstrate one further useful intermediate.

A successful instance of steps 1–6 would establish that the instrument performs its intended job for that case. Step 7 would test the recursive extension. The eight-coefficient sensitivity result and closure/settings tests justify continuing this investigation; they do not substitute for it.

## Conclusion

**The supplied material contains a functioning partial geometric compositor, several unexecuted application claims, and a separate successful analytical model. It does not yet contain a completed Whirligig-derived equation pathway.**

The new evidence is nevertheless more encouraging than a blanket “not demonstrated”: the mechanical stage retained eight independent input directions in a controlled test, recorded settings closed the discrete output, and tuning changed reconstruction difficulty substantially. The present bottleneck is turning that composite geometry into a **stable, sufficiently faithful and inexpensive target equation**, then actually testing the algebraic links and recursion.

### Scope and provenance

This audit uses the 17-file source register from the earlier synthesis, with focused rereading of the executable, Donut canon, ReDonut, framework/equation summaries and simplification sketch. The large F1 compilation remains targeted coverage as documented in the earlier manifest; the negative application verdicts refer to the supplied demonstrated record, not to unknown work elsewhere. Earlier exact-model calculations were not rerun here; new tests are fully executed in `Whirligig_workflow_tests.ipynb`. Neither the user's uploads nor the mini-app were modified.
