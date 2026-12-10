-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1819)

import Spec
open Autoprize

theorem checkSalt_iff (n : Nat) : PLmsHssOts9CheckSalt n = true ↔ 8 ≤ n := by
  unfold PLmsHssOts9CheckSalt
  simp

theorem solution : Statement := by
  intro s1 s2 h1 h2
  rw [checkSalt_iff] at h1 ⊢
  omega
