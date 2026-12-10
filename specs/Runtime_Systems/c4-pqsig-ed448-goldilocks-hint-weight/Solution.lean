-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1991)

import Spec
open Autoprize

theorem valid_iff (n : Nat) : PEd448Goldilocks6ValidHints n = true ↔ n ≤ 57 := by
  unfold PEd448Goldilocks6ValidHints
  simp

theorem solution : Statement := by
  unfold Statement
  intro a b h
  rw [valid_iff] at h
  rw [valid_iff, valid_iff]
  omega
