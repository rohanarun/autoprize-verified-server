-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1830)

import Spec
open Autoprize

theorem foldl_and_append_true (xs : List Bool) :
    List.foldl (fun a b => a && b) true (xs ++ [true]) =
      List.foldl (fun a b => a && b) true xs := by
  rw [List.foldl_append]
  simp

theorem solution : Statement := by
  intro xs h
  unfold PSlhDsa128f8AllValid at *
  rw [foldl_and_append_true]
  exact h
