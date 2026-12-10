-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1921)

import Spec
open Autoprize

theorem allValid_append_true (xs : List Bool) (h : PMlDsa878AllValid xs = true) :
    PMlDsa878AllValid (xs ++ [true]) = true := by
  unfold PMlDsa878AllValid at *
  rw [List.foldl_append, h] <;> rfl

theorem solution : Statement := by
  intro xs h
  exact allValid_append_true xs h
