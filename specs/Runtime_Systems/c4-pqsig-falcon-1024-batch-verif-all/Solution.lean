-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1726)

import Spec
open Autoprize

theorem allValid_append_true (xs : List Bool) :
    PFalcon10248AllValid (xs ++ [true]) = PFalcon10248AllValid xs := by
  unfold PFalcon10248AllValid
  rw [List.foldl_append]
  simp

theorem solution : Statement := by
  intro xs h
  rw [allValid_append_true]
  exact h
