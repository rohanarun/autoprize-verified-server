-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2051)

import Spec
open Autoprize

theorem checkSalt_iff (n : Nat) : PRsaPss40969CheckSalt n = true ↔ 64 ≤ n := by
  simp only [PRsaPss40969CheckSalt, decide_eq_true_eq]

theorem solution : Statement := by
  intro s1 s2 h1 h2
  rw [checkSalt_iff] at h1 ⊢
  omega
