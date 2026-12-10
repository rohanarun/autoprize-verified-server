-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1905)

import Spec
open Autoprize

theorem foldl_and_single_true (b : Bool) :
    List.foldl (fun a c => a && c) b [true] = b := by
  cases b <;> rfl

theorem foldl_and_append_true (xs : List Bool) :
    List.foldl (fun a b => a && b) true (xs ++ [true]) =
      List.foldl (fun a b => a && b) true xs := by
  rw [List.foldl_append]
  exact foldl_and_single_true _

theorem solution : Statement := by
  intro xs h
  unfold PEd25519Zip2158AllValid at *
  rw [foldl_and_append_true]
  exact h
