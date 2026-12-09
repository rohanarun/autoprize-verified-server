-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #452)

import Spec

theorem solution : Autoprize.Statement := by
  intro cap head tail i hcap hhi hit hdiff hmod
  have h1 := Nat.div_add_mod i cap
  have h2 := Nat.div_add_mod tail cap
  rcases Nat.lt_or_ge (i / cap) (tail / cap) with hlt_q | hle_q
  · have hmul : cap * (i / cap + 1) ≤ cap * (tail / cap) := Nat.mul_le_mul_left cap hlt_q
    rw [Nat.mul_add, Nat.mul_one] at hmul
    omega
  · have hmul : cap * (tail / cap) ≤ cap * (i / cap) := Nat.mul_le_mul_left cap hle_q
    omega
