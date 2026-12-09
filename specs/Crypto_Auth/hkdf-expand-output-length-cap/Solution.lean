-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #485)

import Spec

theorem solution : Autoprize.Statement := by
  intro hashLen L hpos hL
  unfold Autoprize.hkdfBlocks
  have hdiv := Nat.div_add_mod (L + hashLen - 1) hashLen
  have hmod := Nat.mod_lt (L + hashLen - 1) hpos
  have hmul_comm : hashLen * ((L + hashLen - 1) / hashLen) = ((L + hashLen - 1) / hashLen) * hashLen :=
    Nat.mul_comm _ _
  have hlt256 : (L + hashLen - 1) / hashLen < 256 := by
    apply Nat.div_lt_of_lt_mul
    omega
  omega
