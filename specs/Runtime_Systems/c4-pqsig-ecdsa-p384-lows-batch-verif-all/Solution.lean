-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1809)

import Spec
open Autoprize

theorem allValid_append_true (xs : List Bool)
    (h : PEcdsaP384Lows8AllValid xs = true) :
    PEcdsaP384Lows8AllValid (xs ++ [true]) = true := by
  unfold PEcdsaP384Lows8AllValid at *
  first
    | (rw [List.foldl_append, h]; rfl)
    | (simp [List.foldl_append, h])
    | grind [List.foldl_append]

theorem solution : Statement := by
  intro xs h
  exact allValid_append_true xs h
