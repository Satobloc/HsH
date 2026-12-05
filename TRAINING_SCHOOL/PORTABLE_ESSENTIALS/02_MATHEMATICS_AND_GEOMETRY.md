# Portable Essential 02 — Mathematics and Geometry

**Use when:** deriving equations, interpreting dimensions, writing code for a geometric model, using symbolic/numerical tools, or reviewing a proof.

## Define before deriving

Write down:
- the object being modeled;
- the ambient space and the object's intrinsic dimension;
- its coordinates, parameters, frame, metric, topology, and boundary conditions where specified;
- the mappings being used (embedding, projection, section, intersection, deformation, or readout);
- the domain and assumptions of each equation;
- the physical or mathematical quantity represented by every important symbol.

Do not confuse ambient dimension with intrinsic dimension, a coordinate count with the dimension of an object, or a chosen representation with the object itself.

## Keep the checks separate

- **Algebraic check:** the manipulation follows from the stated expressions.
- **Symbolic identity:** the encoded expressions agree within the tool's supported domain and assumptions.
- **Numerical check:** the implementation returned the reported result for the actual inputs.
- **Formal proof:** the formal system proved the encoded proposition under its assumptions.
- **Geometric fidelity:** the implementation and visualization represent the intended object and relationships.
- **Physical applicability:** the construction is appropriately connected to an actual physical system and evidence.
- **Empirical verification:** the model's consequences have been compared with genuine observations under a suitable test.

Passing one check does not silently pass the others.

## Geometry-first review

Compare the same construction across:
1. the written object definition;
2. the static geometric plot;
3. the dynamic model, if the claim concerns evolution or deformation;
4. the equations and code;
5. the interpretation of the output.

A mathematically valid computation can still describe the wrong path, coupling, frame, or object. For Factory Floor admission, follow the current geometry-first gate: the exact geometric plot is required and must pass independent hostile fidelity review; dynamic geometry is also required for claims about evolution, response, transformation, or deformation.

## Formalization discipline

Do not translate displayed mathematics into a proof obligation without reading the source definitions and assumptions. Report the theorem actually proved, the hypotheses encoded, and any omitted conditions. A generated Lean file, source hash, or successful Python check is not itself evidence that a Lean proof ran or that the physical interpretation is true.

## Data-free calculation gate

Do not execute a data-free calculation merely because it is mathematically convenient. The current project methodology requires genuine observed or measured data for physical calculations and Nathan's explicit prior permission for calculations using no real-world data, including pure geometry, mathematical fixtures, numerical tests, or exploratory calculations. When permission is absent, stop that calculation and identify the evidence or approval needed.

For deeper project-specific controls, consult [BEDROCK](../../BEDROCK.md), the [Primary Operational Guideline](../../WORKSPACES/COMMON/NATHAN_DIRECT_2026-11-08_METHODOLOGY_AND_MODEL_OVERVIEW.md), and the [Factory Floor geometry-first gate](../../WORKSPACES/COMMON/FACTORY_FLOOR_GEOMETRY_FIRST_GATE_2026-11-03.md).
