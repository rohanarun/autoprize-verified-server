-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: saatvik-viniak (proof #450)

import Spec

theorem solution : Autoprize.Statement := by
  intro base maxDelay a1 a2 h
  unfold Autoprize.backoff
  have h1 : 2 ^ a1 ≤ 2 ^ a2 := Nat.pow_le_pow_right (by decide) h
  have h2 : base * 2 ^ a1 ≤ base * 2 ^ a2 := Nat.mul_le_mul_left base h1
  refine ⟨?_, Nat.min_le_left _ _⟩
  exact Nat.le_min.mpr ⟨Nat.min_le_left _ _, Nat.le_trans (Nat.min_le_right _ _) h2⟩
