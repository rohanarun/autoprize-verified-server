-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1669)

import Spec
open Autoprize

theorem checkSalt_iff (n : Nat) : PSlhDsa128s9CheckSalt n = true ↔ 7 ≤ n := by
  unfold PSlhDsa128s9CheckSalt
  simp only [decide_eq_true_eq]

theorem solution : Statement := by
  intro s1 s2 h1 h2
  rw [checkSalt_iff] at h1
  rw [checkSalt_iff]
  omega
