-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2058)

import Spec
open Autoprize

theorem valid_iff (n : Nat) : PXmssMtStateful6ValidHints n = true ↔ n ≤ 12 := by
  unfold PXmssMtStateful6ValidHints
  simp

theorem solution : Statement := by
  unfold Statement
  intro a b h
  rw [valid_iff] at h
  rw [valid_iff, valid_iff]
  constructor <;> omega
