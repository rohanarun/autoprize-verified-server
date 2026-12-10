-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2025)

import Spec
open Autoprize

theorem foldl_and_append_true (xs : List Bool) :
    xs.foldl (fun a b => a && b) true = true →
    (xs ++ [true]).foldl (fun a b => a && b) true = true := by
  intro h
  rw [List.foldl_append]
  simp [h]

theorem solution : Statement := by
  intro xs h
  unfold PCtMontgomerySwap8AllValid at *
  exact foldl_and_append_true xs h
