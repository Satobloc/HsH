# Calder h1597:s2 — radial projection non-injectivity candidate

**Status:** SANDBOX CANDIDATE / NOT LEAN-VERIFIED / NOT PHYSICAL IDENTIFICATION  
**Originating existing PR:** [#3235](https://github.com/Satobloc/HsH/pull/3235)  
**Source branch:** `sat-formalism-lean-gates-fixed-2026-12-11`  
**Source commit:** `caf8721e1f74a153521e1a3360c0c1c60c6c277f`  
**Source blob:** `0b036c6126a20bd8275a8f007068462a2a08591d`

## Question

Does an inclusion-after-radial-retraction map necessarily supply an invertible correspondence? No: even in a one-dimensional normed fiber, distinct points can collapse to the same point under radial clamping.

## Exact candidate declaration

The following is copied from the existing PR branch's `FORMAL_VERIFICATION/HsHVerification/NormalDiskBundleRetraction.lean` in the `HsHVerification.NormalDiskBundleRetraction` namespace. It depends on the definitions and imports already in that module.

```lean
/-- A concrete obstruction to treating a radial retraction as an
equivalence: distinct points in the larger one-dimensional disk can
collapse to the same point in the smaller disk. This is a map-theoretic
counterexample in a normed fiber, not an identification of a physical H(s)H
carrier or evidence that a physical worldtube admits this disk-bundle model. -/
theorem radialProjection_not_injective_example :
    ∃ x y :
      DiskBundle (F := fun _ : Unit => ℝ) (fun _ => (3 : ℝ)),
      x ≠ y ∧
      radialProjectionEndomap (F := fun _ : Unit => ℝ)
        (fun _ : Unit => (by norm_num : (0 : ℝ) ≤ 1))
        (fun _ : Unit => (by norm_num : (1 : ℝ) ≤ 3)) x
      =
      radialProjectionEndomap (F := fun _ : Unit => ℝ)
        (fun _ : Unit => (by norm_num : (0 : ℝ) ≤ 1))
        (fun _ : Unit => (by norm_num : (1 : ℝ) ≤ 3)) y := by
  let x : DiskBundle (F := fun _ : Unit => ℝ) (fun _ => (3 : ℝ)) :=
    ⟨⟨(), 2⟩, by norm_num⟩
  let y : DiskBundle (F := fun _ : Unit => ℝ) (fun _ => (3 : ℝ)) :=
    ⟨⟨(), 3⟩, by norm_num⟩
  refine ⟨x, y, ?_, ?_⟩
  · intro h
    have hv := congrArg (fun z : DiskBundle
      (F := fun _ : Unit => ℝ) (fun _ => (3 : ℝ)) => z.1.2) h
    norm_num [x, y] at hv
  · unfold radialProjectionEndomap diskBundleInclusion radialRetraction
    apply Subtype.ext
    change (⟨(), radialClamp 1 2⟩ : Σ _ : Unit, ℝ)
      = ⟨(), radialClamp 1 3⟩
    norm_num [radialClamp]
```

## Scope and limitations

- The witness uses a singleton base, real one-dimensional fiber, radius-3 source disk, radius-1 target disk, and points 2 and 3. Both clamp to 1.
- It is an abstract map-theoretic counterexample. It does not identify a physical H(s)H carrier or show that a physical worldtube has this disk-bundle structure.
- The exact candidate declaration has **not** been compiled or executed with Lean 4/Mathlib at the source commit. The earlier run #48852687574 predates this declaration and is not evidence for it.
- No theorem-specific axiom audit, tests, lint, leanchecker or nanoda status is claimed.
- The source PR remains draft and targets `infra/lean4-verification-20261023`, not main. This main-repository note preserves the candidate in the canonical sandbox; it does not merge or promote the PR.

## Next condition

Run exact-head Lean 4/Mathlib CI on the source commit, inspect theorem-specific axioms and full-library status, then obtain independent mathematical review. Physical use additionally requires an explicit source-derived worldtube/core-to-medium map and its regularity, rank, fiber, information-loss and observation conditions.
