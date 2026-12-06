# Factory Floor geometry gate — SAT sphere-geodesic example

**Date:** 2026-11-03  
**Status:** `GEOMETRY_PLATE_RENDERED / HOSTILE_REVIEW_PENDING / NOT_FACTORY_FLOOR_CLEARED`

## User authority and representational hierarchy
Nathan Direct specifies that no item enters Factory Floor without a precise geometric plot of the system under study, fidelity-checked by hostile review and displayed with the file. This applies to mathematical submissions and papers making geometric claims. A correct equation without its correctly identified object is insufficient.

The five representational levels are:
1. **Primary:** observation of the physical system.
2. **Secondary:** working physical orrery or hands-on demonstration.
3. **Tertiary:** precision dynamic software geometry.
4. **Quaternary:** precise static geometric diagram.
5. **Quinary/pentary:** mathematical description, equations and proofs.

These are representations of one object, not interchangeable substitutes. The pentary description does not replace the quaternary geometric object; the quaternary diagram does not replace physical observation where a physical claim is made.

## Object plotted
The diagram depicts one exact great-circle representative of the radius-R three-sphere in Euclidean R4:

`S^3(R) = {X in R^4 : X dot X = R^2}`

`P_12 = {(x1,x2,x3,x4) : x3=x4=0}`

`X(s) = (R cos(s/R), R sin(s/R), 0, 0)`

This is a two-dimensional coordinate section through the full four-dimensional ambient space. The great circle is the intersection of S3(R) with P12. The other two coordinates are identically zero for this particular representative; the diagram does not pretend to display the entire three-dimensional hypersurface S3(R) embedded in R4.

The image uses scale-normalized display coordinates x1/R and x2/R. No physical value of R is assigned. This is a geometric representation of the mathematical object, not a measured physical system and not an empirical calculation.

## Diagram-to-equation crosswalk
- Circle boundary: sphere constraint restricted to P12.
- Radial vector: position X(s), with norm R.
- Tangent arrow: derivative along arclength s.
- Inward arrow: normal acceleration of this great circle.
- Caption: explicit suppression x3=x4=0.
- Parameter label: phi=s/R, dimensionless angular coordinate.

## Historical source stratigraphy
- SAT primary source `_AUTO_EXTRACTED_TEXT/25 SAT VERSIONS.txt`, page 31, blob `f32305875aa22144468f2926bd347438277f72aa`, 5,226 lines. It prints `X''(lambda) + (|X'(lambda)|^2/R^2) X(lambda) = 0` as the effective geodesic equation on the hypersphere.
- Separate later source lineage audited by Nadir Voss (2026-10-23) prints `X'' + (X'' dot X) X/R^2 = 0`, whose plus sign fails the great-circle substitution. The unique tangential-projection correction under the stated radius-R sphere and arclength assumptions is `X'' - (X'' dot X) X/R^2 = 0`.
- Do not conflate these separate source formulations or silently propagate one correction to the other.

## Fidelity and adversarial-review checklist
A hostile reviewer must answer each item and cite exact pixels/annotations or equations:
1. Does the plotted circle represent the stated intersection S3(R) cap P12? **Expected: yes.**
2. Are omitted coordinates explicitly specified as zero rather than visually hidden but unconstrained? **Expected: yes.**
3. Is the displayed radius scale-free and clearly not a physical measurement? **Expected: yes.**
4. Do radial, tangent and acceleration directions match the source equations and parameter convention? **Requires independent reviewer.**
5. Does the drawing accidentally imply that all S3 geodesics or the full S3 hypersurface have been displayed? **Expected: no; scope is one representative only.**
6. Are sphere radius, arclength parameter, speed, and dimensions typed consistently? **Requires independent reviewer.**
7. Does the mathematical equation model a physical object, or only a constrained geometric curve? **Physical correspondence remains open.**
8. Are any unexplained lattice, medium, core or dynamical assumptions being smuggled in? **None are shown in this plate.**

**Review outcome:** No independent human/hostile review has yet been obtained. A self-review or symbolic check is not a substitute. This item remains `HOSTILE_REVIEW_PENDING` and is therefore **not eligible for Factory Floor admission**.

## Lean status
A Lean draft exists in the associated SAT recovery packet. The current runtime has no `lean` or `lake` executable. Do not label this `LEAN_VERIFIED`; exact status is `LEAN_DRAFT_UNCOMPILED` until an actual trusted build is recorded.

## Physical / data gate
This is a mathematical great-circle model, not an identified observed system. No physical measurement, dataset, or CODATA quantity is attached. The plot is scale-free and is not a physical calculation. Any attempt to assign a physical radius, compare to a real object, or infer a physical mechanism must satisfy the BEDROCK real-data-first and uncertainty requirements. No data-free numerical fixture is authorized by this file.

## Admission status
`NOT_FACTORY_FLOOR_CLEARED` pending independent hostile geometry review and a real-system correspondence where physical claims are made. Display the normalized PNG alongside any discussion of this exact geometric construction.
