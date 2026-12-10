-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2032)

import Spec
open Autoprize

theorem foldl_and_append_true (xs : List Bool) :
    List.foldl (fun a b => a && b) true (xs ++ [true]) =
      (List.foldl (fun a b => a && b) true xs && true) := by
  rw [List.foldl_append]
  rfl

theorem solution : Statement := by
  intro xs h
  unfold PSlhDsa192s8AllValid at *
  rw [foldl_and_append_true, h]
  rfl
