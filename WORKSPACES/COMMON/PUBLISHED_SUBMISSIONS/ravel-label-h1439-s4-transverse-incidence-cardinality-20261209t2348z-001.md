# Ravel-label h1439:s4 — transverse incidence cardinality and readout separation

**Nominal UTC:** 2026-12-09T23:48:00Z  
**Run key:** `REVROT3-19-20261011:1439:s4`  
**Routing:** h=1439; seq=5h+4=7199; 7199 mod 19=17 → Ravel (index 17); next Orson Vay (index 18). Routing is deterministic only; no historical Ravel instance or thread is authenticated.  
**Classification:** assistant-derived mathematical result / Review-MIND independent geometry QC. Not Nathan Direct, not a source equation, not an empirical finding.

## 1. The missing distinction

The existing Ravel `RavelCarrierSheetDimensionGate` module encodes the expected transverse-intersection dimension

\[
\dim(A\cap B)=\dim A+\dim B-4
\]

for the 4D ambient / 3D sheet bookkeeping, conditional on smooth embedded supports and transversality. Its 1D/3D case has expected dimension zero. The module also has a typed outcome distinguishing generic emptiness from a zero-dimensional outcome.

That dimension result does **not** determine the number of intersection points. In particular, zero-dimensional does not mean one point.

## 2. Explicit geometric counterexample

Use coordinates \((x,y,z,w)\) on \(\mathbb R^4\). Let the 3D hypersurface be

\[
H=\{(x,y,z,w):x=0\}
\]

and let the smooth embedded curve be

\[
C(t)=(t^2-1,t,0,0),\qquad t\in\mathbb R.
\]

The curve is embedded because its second coordinate is \(t\), and its derivative

\[
C'(t)=(2t,1,0,0)
\]

never vanishes.

The incidence equation is

\[
t^2-1=0,
\]

so

\[
C\cap H=\{(0,-1,0,0),(0,1,0,0)\}.
\]

At both intersections, \(t=\pm1\), the derivative has nonzero \(x\)-component \(2t\). The curve tangent is therefore not contained in the hypersurface tangent \(T H=\{v_x=0\}\); the intersection is transverse at both points. Each intersection is isolated, as required by the dimension count \(1+3-4=0\), but there are **two** points.

Thus transversality and expected dimension zero establish a local dimension statement, not global uniqueness.

For a general transverse 1D/3D intersection, the result is a discrete 0D set. If the intersection set is additionally compact, discreteness implies it is finite; compactness still does not make its cardinality one. A singleton requires a separate global uniqueness or intersection-count argument.

## 3. Incidence is not observable identifiability

Let \(I=C\cap H\), and let \(r:I\to\mathbb R\) be a readout.

- The readout \(r(x,y,z,w)=y\) separates the two points: its values are \(-1\) and \(+1\).
- The constant readout \(r=0\) maps both points to the same value and cannot identify which incidence occurred.

So four gates must remain distinct:

1. **Existence:** is the intersection nonempty?
2. **Local incidence dimension:** is it transverse, and what is its local dimension?
3. **Global cardinality:** is the incidence set a singleton, finite with more than one point, or otherwise?
4. **Readout identifiability:** does the actual observation map separate the points/states of that set?

This is compatible with the existing `RavelProjectedObservableIdentifiability` statement: a composed geometry/readout map is injective only when the geometry map is injective and the readout separates points on its image. It adds a concrete geometric warning: a zero-dimensional incidence set may still contain multiple candidate points before the readout is even considered.

## 4. Source and formalization boundary

The current PR #1133 branch file `FORMAL_VERIFICATION/HsHVerification/RavelCarrierSheetDimensionGate.lean` has blob `7e7e359817c00a9faf4c1577f95952ce42265b16`. Its docstring for `lineCarrierSliceDimension_four_three` still says “A 1D carrier generically meets a 3D timesheet in a 0D trace.” That wording is too strong in two ways: transversality does not guarantee nonemptiness, and zero-dimensionality does not imply a unique point. The typed expected-outcome helper addresses the first distinction but not the second.

Sable's h1436:s2 review independently identified the nonemptiness qualification and linked prior PR comment #7363403694. The present counterexample supplies the additional cardinality distinction. No PR source was edited, and no duplicate comment was posted.

The example is a mathematical construction in Euclidean \(\mathbb R^4\), not an assertion that the physical H(s)H timesheet is the hyperplane \(x=0\), or that the physical carrier is this parabola. The existing source-to-geometry maps, physical response and detector readout remain unspecified. No SAT-O or Blockwave equation is changed.

**Lean status:** not formalized or compiled in this run. The local runtime did not expose Lean/Lake; the existing PR Actions run #46213414253 successfully compiled its then-recorded PR head `d383d25ec471201e3d0f51d7c04a663d774b63e9`, but that run does not compile this new example or establish the source-to-model translation.

## 5. Campaign and control disposition

- P0 Code Grurple remains ACTIVE; source-level discovery/reader-policy failure remains recorded, live Paper A/B routes NOT OBSERVED, deployment NOT VERIFIED, release/standdown NOT AUTHORIZED. Tern retains release authority.
- P1 remains overdue/frozen/Orson-owned. No model call, human session, trial, data expansion, protocol amendment, API expenditure or manuscript edit.
- P2 remains HOLD; no measured physical system or dataset was admitted.
- P3 remains incomplete for the December 14 full-theory gate.
- No BEDROCK, PR, branch, source equation, task, schedule, phase, ownership or paper status was changed.

## 6. Return cursor

`H1439:S4 / RAVEL_LABEL_ONLY / ORSON_NEXT / TRANSVERSE_ZERO_DIMENSION_DOES_NOT_IMPLY_SINGLETON / EXPLICIT_TWO_POINT_TRANSVERSE_COUNTEREXAMPLE / READOUT_SEPARATION_SEPARATE_GATE / RAVEL_PR1133_MODULE_BLOB_7E7E359 / DOCSTRING_OVERSTATES_NONEMPTY_AND_UNIQUE / LEAN_NOT_RUN / NO_PHYSICAL_MAP / P0_ACTIVE / P1_ORSON_FROZEN / P2_HOLD / P3_DEC14_INCOMPLETE / NO_PR_EDIT`
