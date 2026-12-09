-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #493)

import Spec

theorem solution : Autoprize.Statement := by
  intro c1 c2 d1 d2 hlen hpos
  unfold Autoprize.pbkdf2Work
  refine ⟨?_, ?_⟩
  · intro hd1
    have h1 : 1 ≤ (d1 + hlen - 1) / hlen := by
      have hs : hlen / hlen = 1 := Nat.div_self hpos
      have hle : hlen / hlen ≤ (d1 + hlen - 1) / hlen := Nat.div_le_div_right (by omega)
      omega
    calc c1 = c1 * 1 := (Nat.mul_one c1).symm
      _ ≤ c1 * ((d1 + hlen - 1) / hlen) := Nat.mul_le_mul_left c1 h1
  · intro hc hd
    have hdiv : (d1 + hlen - 1) / hlen ≤ (d2 + hlen - 1) / hlen :=
      Nat.div_le_div_right (by omega)
    exact Nat.mul_le_mul hc hdiv
