-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #484)

import Spec

theorem solution : Autoprize.Statement := by
  intro base maxDelay a1 a2 h
  unfold Autoprize.backoffDelay
  have hpow : 2 ^ a1 ≤ 2 ^ a2 := Nat.pow_le_pow_right (by omega : 0 < 2) h
  have hmul : base * (2 ^ a1) ≤ base * (2 ^ a2) := Nat.mul_le_mul_left base hpow
  simp only [Nat.min_def]
  split <;> split <;> omega
