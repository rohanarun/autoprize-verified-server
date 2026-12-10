-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1702)

import Spec
open Autoprize

theorem valid_hints_iff (n : Nat) : PEcdsaP384Lows6ValidHints n = true ↔ n ≤ 48 := by
  simp [PEcdsaP384Lows6ValidHints]

theorem solution : Statement := by
  intro a b h
  rw [valid_hints_iff] at h
  constructor
  · rw [valid_hints_iff]
    omega
  · rw [valid_hints_iff]
    omega
