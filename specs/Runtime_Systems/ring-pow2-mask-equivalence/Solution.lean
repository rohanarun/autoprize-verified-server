-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #449)

import Spec

theorem solution : Autoprize.Statement := by
  intro k n m
  unfold Autoprize.ringSlot
  refine ⟨Nat.mod_lt n (Nat.two_pow_pos k), ?_⟩
  exact Nat.add_mul_mod_self_right n m (2 ^ k)
