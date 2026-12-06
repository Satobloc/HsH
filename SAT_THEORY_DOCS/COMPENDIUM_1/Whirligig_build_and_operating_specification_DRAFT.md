# Whirligig: build and operating specification

**Draft 0.1 — for confirmation, not an implemented or finalized mechanism**

This document separates **fixed requirements**, **permitted tuning**, and **construction details still requiring an explicit decision**. A builder must not fill the latter with textbook rolling laws, convenient interpolation, or an alternative mechanism.

## 1. Purpose

The Whirligig is a **continuous geometric instrument for generating candidate equations that may help connect two input equations by conventional derivation**.

Its intended sequence is:

> Two equations on declared domains → faithful continuous curve encodings → the specified sphere/analemma/crossbar mechanism → a composite curve on the torus interior → a tractable equation describing that curve → conventional testing of the proposed links.

Settings are varied to find composites that close after finite circuits and are easier to express and use mathematically. A reconstructed composite can then be paired with either original input to generate further intermediate targets.

The instrument is **not required** to produce a unique answer, a canonical common parent, a standalone inverse decoder, or a completed physical equivalence proof on every run. The settings and construction history belong to the result.

Here, **“derived from both” initially means generated through the declared continuous composition of both inputs**. Whether that equation supplies a useful conventional derivational connection is tested afterward. It does not automatically mean an ordinary differential quotient such as dQ/dR.

## 2. Authority and change control

Use this priority order:

1. The user's explicit current instructions.
2. The user's own construction descriptions, with conflicts exposed rather than blended.
3. A mathematical transcription that preserves those instructions.
4. Numerical implementations, displays and historical assistant explanations.

A program is not the authority for the geometry merely because it runs.

Before changing a component or adding a constraint, state the proposed change and obtain approval. A changed mechanism is a separately identified variant, not an unannounced repair.

**Never silently insert:** no-slip contact, frictional rolling, a convenient moving frame, an independent pen motor, an elliptical torus cross-section, a substitute carrier track, or a lossy input codec.

## 3. Build the fixed geometric assembly

### 3.1 The Donut

Build a torus of revolution with a **circular tube cross-section**. The sphere lies **inside the toroidal tube**, not in the central hole. The torus is not inside the sphere.

For a coordinate description only, let:

- R be the torus major radius;
- a be its tube/minor radius;
- b be the sphere radius;
- O_D be the torus center;
- O_S be the sphere center.

In a fixed coordinate frame, a standard torus surface is

\[
(\sqrt{x^2+y^2}-R)^2+z^2=a^2.
\]

This coordinate formula does not prescribe the sphere's motion.

**Dimension baseline requiring confirmation:** the user's original Donut description specifies **b = a**, with major radius chosen at setup. Other historical summaries give different clearances. This draft retains b = a as the original baseline and flags it for confirmation; it does not resolve the conflict by resizing the assembly.

Once selected, dimensions remain fixed during a tuning comparison. Uniform changes of units are not shape tuning.

### 3.2 The sphere and input curves

Place the two continuously encoded curves on the assigned opposite hemispheres of the sphere. Retain their traversal direction, starting points, parameter conventions and any designated intersections/anchors.

Do not replace an input curve with a finite point cloud as its defining representation.

Use separate symbols for a curve and a moving follower:

\[
r(s),q(u)\in S_b^2,
\]

\[
A(\tau)=O_S(\tau)+U(\tau)r(s(\tau)),\qquad
B(\tau)=O_S(\tau)+U(\tau)q(u(\tau)),
\]

where U is the sphere's orientation and τ is the operating parameter. These equations locate followers; they do **not** authorize independent choices of U, s or u. Their motion must obey the actual attachment and internal constraints.

If an input uses a nonperiodic domain, specify how that domain is represented before claiming a closed encoding. Do not close it by clipping, averaging endpoints, or silently identifying unequal states.

### 3.3 The analemma / Great Annulum attachment

The sphere's rolling is **controlled entirely by the analemma attachment**. No additional no-slip law is imposed.

The original description names a Great Annulum, GrAnn, with a self-intersection and an opposite self-tangent anchor. The current correction uses “analemma.” **This draft provisionally treats these as the same named guiding component, pending confirmation.** It must not be replaced with a great circle merely because that is easier to program.

The original pivot prescription is:

- P_ivot lies on the specified outer torus circumference;
- P_ivot simultaneously lies on the sphere's guiding curve;
- the prescribed pivot motion advances through both loci;
- the sphere moves and reorients subject to that attachment;
- the original circuit condition is an **even number of GrAnn circuits for each outer torus circuit**.

For an actual build, specify both loci and their branch continuation exactly. A positional coincidence can be transcribed as

\[
O_S(\tau)+U(\tau)g(\eta(\tau))=P(\theta(\tau)),
\]

where g is the body-fixed analemma and P is the outer pivot locus. This is an attachment equation, **not a complete rolling law by itself**.

**Do not infer an arc-length/radius rolling ratio from no-slip mechanics.** Any circuit ratio comes from the declared attachment/traversal prescription.

At a self-intersection, the guide must retain its branch identity and traversal history. Equal spatial positions do not erase which branch the pivot is following.

### 3.4 Crossbar / cord

Connect the two specified followers with the variable-length cord/crossbar. Its midpoint is

\[
W=\tfrac12(A+B).
\]

Retain the actual endpoint and internal-plane constraints. Do not substitute arbitrary points selected by a nearest-point rule, an averaging operation on the input equations, or a common-frequency oscillator model.

The original description calls for a cord free to vary in length. A rigid fixed-length replacement changes the mechanism.

### 3.5 Perpendicular plane and pointer

At W, form the specified perpendicular plane:

\[
\Pi(\tau)=\{W+v:\ v\cdot(B-A)=0\}.
\]

The pointer originates at W and rotates in this plane according to the specified mechanism. Its intersection with the torus interior traces the composite curve.

Writing

\[
\Gamma(\tau)=W(\tau)+\mu(\tau)v(\tau)
\]

is a useful transcription, but does not finish the specification: the pointer's orientation law, ray/line convention, and chosen intersection must be stated.

A Bishop frame or other transport rule is **not** automatically part of the design. It may be used as coordinate bookkeeping only if it preserves the already-defined physical pointer direction. If the chosen frame changes that direction, it introduces a new mechanism.

## 4. Encode the inputs without silently weakening them

For each input, record:

1. The equation and the particular mathematical object being encoded.
2. The relevant domain and any boundary/initial conditions needed to define that object.
3. The exact continuous equation-to-curve map.
4. The inverse map or other account of what information that representation retains.
5. Any units, normalizations, branch choices and side information required to interpret it.

If a selected solution or finite representation is used, label it as such. Do not call it the entire original equation unless the representation actually carries what is claimed.

Normalizing an amplitude is allowed only with the required amplitude information retained. Truncating an infinite series is an approximation, not a harmless change of coordinates.

**A standalone decoder from the bare output trace is not a requirement.** Preservation is assessed with the recorded construction settings and history available.

## 5. What is allowed to vary?

### 5.1 Tuning already supported by the user's stated purpose

| Control | Permitted use | Must remain unchanged |
|---|---|---|
| Initial rolling/attachment phase | Change where the specified mechanism begins its cycle | Guide shape, attachment type, input content |
| Relative circuit durations | Explore different relative traversal timings compatible with the assembly | No replacement of attachment-controlled motion with freely prescribed rotations |
| Circuit counts | Search finite-circuit reconnection; retain the original even-circuit requirement unless explicitly revised | No assumption that rational timing alone establishes full reconnection |
| Runtime / number of completed circuits | Continue a candidate to its admissible return or search limit | Do not alter the curve to manufacture a return |

A control is admissible only when it is consistent with the full assembly. Conflicting settings are rejected, not accommodated by quietly changing the geometry.

The exact implementation of “relative circuit duration” must identify which named circuits are being compared. Do not create extra independent speeds that the coupling does not actually permit.

### 5.2 Changes requiring approval rather than automatic inclusion

- Changing the analemma's shape, placement or attachment arrangement.
- Rotating/re-encoding the input curves beyond the declared initial-phase freedom.
- Giving either follower an independently driven traversal law.
- Adding an independently tunable pointer speed or pointer phase correction.
- Changing torus or sphere dimensions, clearances or cross-section shape.
- Replacing the literal mechanism with holonomy-only coupling or torus phase flow.
- Adding a variational energy, smoothing force or stiffness that changes the motion.

A proposal can be useful without being part of the current instrument. Keep that distinction explicit.

### 5.3 Changes that are not geometric tuning

Display mesh density, solver step size, interpolation order, fitting basis and numerical tolerances are **implementation settings**, not controls on the continuous Whirligig. Changing them should improve the approximation to the same prescribed curve, not select a different underlying curve.

## 6. Operating procedure

### Step 1 — Declare the experiment

Choose the two input equations, their relevant domains and the relationship being investigated. If this is a benchmark with a known connection, keep the known derivation separate from the target-generation procedure.

### Step 2 — Freeze the assembly

Record dimensions, the exact guiding curve, all attachments, the internal plane constraints, follower rules and pointer law. Resolve the open details in section 10 before claiming a faithful build.

### Step 3 — Load the continuous encodings

Construct both hemisphere curves and retain all required interpretation metadata. Confirm that neither input has been silently simplified or discarded.

### Step 4 — Set an admissible trial

Select initial phase, compatible circuit durations and circuit counts. Record them. Do not add a no-slip constraint or derive a rolling ratio from frictional contact.

### Step 5 — Evolve the specified mechanism

Advance the pivot through its prescribed attachment loci. Obtain sphere orientation, followers, crossbar, plane and pointer from the simultaneous constraints. A free degree of motion must be explicitly specified or solved by an existing constraint; a programmer must not silently assign it.

### Step 6 — Test reconnection

Check whether the trace reconnects after finite circuits. Distinguish:

- return to the same spatial point;
- compatible incoming/outgoing tangents, where a smooth join is required;
- return of the relevant internal state for a repeatable cycle.

Record which type occurred. A spatial intersection is not automatically a smooth periodic continuation. Conversely, do not discard a potentially useful reconnecting segment solely because it does not satisfy an extra periodic-state condition that was not requested for that trial.

### Step 7 — Reconstruct the equation

Extract an independently usable description of Γ: explicit parametric, implicit, differential or another suitable continuous form. An exact result need not be elementary, polynomial or unique.

Prefer exact symbolic transformations, analytic parameterizations and exact elimination where available. Do not make sampled fitting the definition of the curve.

Keep the complete forward construction as provenance. Then distinguish that construction from the shorter or more tractable equation being sought: simply renaming the whole simulation “the target equation” does not establish a tractability gain.

### Step 8 — Compare candidates

Compare compatible trials for:

- finite-circuit reconnection;
- regularity and branch behavior;
- exact equation size or descriptive complexity;
- effort to evaluate, differentiate, integrate or manipulate the target;
- usefulness in an actual derivation.

Visual smoothness alone is not the objective. An exact but complicated target can still be valid; a simple but unfaithful fit is not an equivalent replacement.

### Step 9 — Test the conventional links

Use ordinary derivation to establish what the candidate connects and on which domains. Record successful links, unsuccessful attempts and unresolved links separately.

A failure to find a link for one tuning setting does not invalidate all other settings. A successful geometric composition also does not by itself establish a physical equivalence.

### Step 10 — Recurse when useful

Pair the reconstructed target with either original input, explicitly re-encode it and repeat the procedure. Preserve the full parentage, settings, domains and exact/approximate status of each target.

Do not accumulate numerical approximations and later present the recursive chain as exact.

## 7. Continuous definition versus numerical approximation

There are three distinct objects:

1. **The continuous instrument:** the geometric objects and exact constraints defining Γ.
2. **An implementation:** a symbolic, analog or numerical realization of those constraints.
3. **A display or fit:** an image, sampled rendering or approximate equation produced from the implementation.

Do not use evidence about object 3 as an automatic verdict on object 1.

A numerical run may still generate a useful target. Its approximation error and any lost information belong in the record; they must not be disguised as properties of the intended continuous construction. Adaptive sampling can improve some approximations but is not itself a repair to the geometry.

Do not invent an exact symbolic solution when none has been obtained. Preserve exact defining equations and clearly identify whatever numerical work remains.

## 8. Expected outcomes

| Outcome | What it establishes | What it does not establish |
|---|---|---|
| Faithful continuous forward construction | The declared mechanism combines the encoded inputs | An inexpensive reconstructed target |
| Finite-circuit reconnecting trace | A candidate segment/cycle meeting the stated join condition exists | Automatic simplicity, global uniqueness or physical equivalence |
| Reconstructed equation of the composite | A mathematical target is available for manipulation | A useful conventional connection without testing |
| More tractable candidate under tuning | The search selected a cheaper target by the declared criterion | Global optimality or guaranteed derivation speedup |
| Conventionally verified link(s) | The target supplies the specifically derived connection(s) | Claims outside those domains |
| Verified recursive intermediate | One additional step in a target-generated derivation route | Guaranteed progress for every recursion |
| Approximate numerical candidate | Potentially useful search evidence at declared fidelity | An exact information-preservation result |
| No acceptable candidate in the searched settings | That search has not succeeded | Impossibility of the continuous design |

**Practical goal:** find at least one target that makes the conventional route between the chosen inputs easier to identify or execute. Multiple successful targets are welcome.

## 9. Required run record

Every run should retain:

- original equations, domains and representation maps;
- dimensions and mechanism version;
- exact analemma definition, anchors and branch rules;
- all admitted tuning settings;
- initial state and any linking/transport history needed to interpret the run;
- continuous output definition;
- reconnection condition and result;
- reconstructed equation and exact/approximate status;
- computational-cost criterion and measured result, if used;
- conventional derivation attempts and verified links;
- recursive parentage, if any;
- a separate numerical approximation/error record, if applicable.

This record accompanies the target. The bare curve is not expected to explain its construction unaided.

## 10. Details to resolve before this is a literal build manual

These are decisions to recover from the intended mechanism, **not invitations for a builder to invent convenient substitutes**.

### A. The exact analemma and its attachment

Confirm that “analemma” is the original GrAnn; specify its equation or exact construction, its self-intersection/self-tangent anchors and branch continuation.

Specify what the attachment constrains besides coincidence of the pivot points. In particular: **is rotation about the sphere-center-to-pivot line allowed, or is that twist already fixed by the attachment/internal planes?** A point-coincidence equation alone does not specify that remaining orientation. The answer must come from the intended assembly, not a no-slip assumption.

### B. Dimensions and follower-plane geometry

Confirm b = a and identify exactly which planes/axes select the two moving input-curve intersections. Retain their original named couplings rather than assuming independently motorized followers.

### C. Pointer orientation and marked intersection

Specify how V rotates relative to the attachment/crossbar, whether that rate is an independent tuning control, and whether the pointer is a directed ray or a line. If it meets the torus more than once, specify which intersection carries the mark and how branch continuation works. “First positive intersection” is one possible choice, not a rule this draft attributes to the user without confirmation.

### D. Scope of timing freedom and desired reconnection

Identify the circuits whose duration ratio can vary, while preserving all attachment constraints and the original even-circuit rule. State whether the desired output is a reconnecting segment, a smooth closed curve or a repeatable full cycle for the initial benchmark.

## 11. Copyable instructions for a builder

> Build the continuous Whirligig specified here, not a familiar substitute. Place the sphere inside the circular tube of the torus. Preserve the agreed dimensions, analemma, anchors and internal planes. The analemma attachment controls the sphere's rolling; do not add no-slip contact or an independent carrier motion. Encode the two input objects faithfully as continuous curves on the assigned hemispheres. Use the actual follower/crossbar/perpendicular-pointer constraints to trace the torus interior. Treat phase, compatible circuit durations and circuit counts as tuning variables only to the extent the assembly permits them. Do not independently drive the pointer or compensate its phase unless explicitly approved. Preserve the settings and construction history. Reconstruct a tractable equation of the composite, conventionally test the proposed links and recursively generate further targets when useful. Distinguish the continuous construction from every numerical approximation or display. Flag missing constraints for clarification; do not invent them.

## Source basis

- Current user corrections: rolling controlled entirely by the analemma attachment; no specified no-slip condition; continuous geometry distinguished from sampling.
- User construction in `uploads/FINDING THE DONUT (nolat).pdf`, pp. 25–27, especially p. 26: GrAnn, pivot, variable cord, midpoint, perpendicular pointer, tube/sphere dimensions and even circuits.
- User statements in `uploads/WHIRLIGIG -- REDEFINING SUCCESS.txt`, opening description and rolling-path clarification around line 2208.
- Clarified target-generation and recursive-search goal recorded in this conversation.

The assistant-generated `Donut canon` and `ReDonut` texts were consulted as examples of where substitutions entered; their extra no-slip, uniqueness, phase-flow and framing assumptions are **not** adopted as authoritative instructions.
