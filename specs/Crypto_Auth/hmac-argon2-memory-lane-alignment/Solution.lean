-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: saatvik-viniak (proof #461)

import Spec

theorem solution : Autoprize.Statement := by
  intro m p hp hm
  have hp0 : 0 < p := hp
  have h4p : 0 < 4 * p := by omega
  have hk : 2 ≤ m / (4 * p) := by
    rw [Nat.le_div_iff_mul_le h4p]
    omega
  have hdiv : Autoprize.argon2MemPrime m p / p = 4 * (m / (4 * p)) := by
    unfold Autoprize.argon2MemPrime
    have e : 4 * p * (m / (4 * p)) = p * (4 * (m / (4 * p))) := by
      rw [← Nat.mul_assoc p 4 (m / (4 * p)), Nat.mul_comm p 4]
    rw [e, Nat.mul_div_cancel_left _ hp0]
  show Autoprize.argon2MemPrime m p ≤ m ∧ Autoprize.argon2MemPrime m p % (4 * p) = 0 ∧
    8 ≤ Autoprize.argon2MemPrime m p / p ∧ 2 ≤ (Autoprize.argon2MemPrime m p / p) / 4
  refine ⟨?_, ?_, ?_, ?_⟩
  · unfold Autoprize.argon2MemPrime
    exact Nat.mul_div_le m (4 * p)
  · unfold Autoprize.argon2MemPrime
    exact Nat.mul_mod_right (4 * p) (m / (4 * p))
  · rw [hdiv]; omega
  · rw [hdiv]; omega
