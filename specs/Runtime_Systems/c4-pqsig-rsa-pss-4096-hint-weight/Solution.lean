-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2019)

import Spec
open Autoprize

theorem valid_hints_iff (n : Nat) : PRsaPss40966ValidHints n = true ↔ n ≤ 64 := by
  unfold PRsaPss40966ValidHints
  simp

theorem solution : Statement := by
  intro a b h
  rw [valid_hints_iff] at h
  constructor
  · rw [valid_hints_iff]
    omega
  · rw [valid_hints_iff]
    omega
