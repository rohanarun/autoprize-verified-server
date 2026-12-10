-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1918)

import Spec
open Autoprize

theorem checkSalt_iff (n : Nat) : PFalcon10249CheckSalt n = true ↔ 1024 ≤ n := by
  unfold PFalcon10249CheckSalt
  exact ⟨of_decide_eq_true, decide_eq_true⟩

theorem solution : Statement := by
  intro s1 s2 h hle
  rw [checkSalt_iff] at h ⊢
  exact Nat.le_trans h hle
