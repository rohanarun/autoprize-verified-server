-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: saatvik-viniak (proof #437)

import Spec

theorem solution : Autoprize.Statement := by
  intro M a b hM hmod h1 h2
  have ha := Nat.mod_add_div a M
  have hb := Nat.mod_add_div b M
  rcases Nat.lt_trichotomy (a / M) (b / M) with h | h | h
  · have : M * (a / M) + M ≤ M * (b / M) := by
      rw [← Nat.mul_succ]; exact Nat.mul_le_mul_left _ h
    omega
  · rw [h] at ha; omega
  · have : M * (b / M) + M ≤ M * (a / M) := by
      rw [← Nat.mul_succ]; exact Nat.mul_le_mul_left _ h
    omega
