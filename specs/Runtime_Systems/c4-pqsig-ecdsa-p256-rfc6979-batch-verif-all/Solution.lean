-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2030)

import Spec
open Autoprize

theorem allValid_append_true (xs : List Bool) :
    PEcdsaP256Rfc69798AllValid (xs ++ [true]) = (PEcdsaP256Rfc69798AllValid xs && true) := by
  unfold PEcdsaP256Rfc69798AllValid
  rw [List.foldl_append]
  rfl

theorem solution : Statement := by
  intro xs h
  rw [allValid_append_true, h]
  rfl
