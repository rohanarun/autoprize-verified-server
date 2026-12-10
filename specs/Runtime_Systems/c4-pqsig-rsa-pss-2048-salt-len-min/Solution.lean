-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1823)

import Spec
open Autoprize

theorem checkSalt_iff (n : Nat) : PRsaPss20489CheckSalt n = true ↔ 32 ≤ n := by
  unfold PRsaPss20489CheckSalt
  simp only [decide_eq_true_eq]

theorem solution : Statement := by
  intro s1 s2 h1 h2
  rw [checkSalt_iff] at h1
  rw [checkSalt_iff]
  omega
