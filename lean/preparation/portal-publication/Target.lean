import Mathlib

open Polynomial

/--
Lehmer's fixed-cutoff question (1933, §13, p. 476, second paragraph).
For a monic integer polynomial, the Mahler measure is the product of the
moduli of the roots outside the unit circle, counted with multiplicity.
The upper endpoint is 1 + 0.176 = 147 / 125.
-/
noncomputable def wishpool_target_prop : Prop :=
  let M : ℤ[X] → ℝ := fun f =>
    let g : ℂ[X] := f.map (algebraMap ℤ ℂ)
    ‖g.leadingCoeff‖ * (g.roots.map (max 1 ‖·‖)).prod
  ∃ f : ℤ[X], f.Monic ∧ 1 < M f ∧ M f < (147 : ℝ) / 125
