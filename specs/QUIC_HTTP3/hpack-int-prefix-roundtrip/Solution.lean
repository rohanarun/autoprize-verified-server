-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1143)

import Spec
open Autoprize

theorem dec_enc : ∀ fuel q mult, q ≤ fuel →
    decodeVar128Aux mult (encodeVar128Aux fuel q) = some (q * mult) := by
  intro fuel
  induction fuel with
  | zero =>
    intro q mult h
    have : q = 0 := by omega
    subst this
    simp [encodeVar128Aux, decodeVar128Aux]
  | succ f ih =>
    intro q mult h
    simp only [encodeVar128Aux]
    by_cases hq : q < 128
    · rw [if_pos hq]; simp [decodeVar128Aux, hq]
    · rw [if_neg hq]
      simp only [decodeVar128Aux]
      rw [if_neg (by omega), ih (q / 128) (mult * 128) (by omega)]
      simp only [Option.some.injEq]
      have e := Nat.div_add_mod q 128
      generalize q / 128 = a at e ⊢
      generalize q % 128 = r at e ⊢
      subst e
      rw [show r + 128 - 128 = r by omega, Nat.add_mul, Nat.mul_comm 128 a, Nat.mul_assoc,
        Nat.mul_comm 128 mult]
      omega

theorem solution : Autoprize.Statement := by
  intro maxP v hp
  unfold encodeHpackInt
  by_cases hv : v < maxP
  · rw [if_pos hv]; simp [decodeHpackInt, hv]
  · rw [if_neg hv]
    simp only [decodeHpackInt]
    rw [if_neg (Nat.lt_irrefl _), if_pos trivial]
    unfold encodeVar128
    rw [dec_enc _ _ _ (Nat.le_refl _)]
    simp only [Nat.mul_one, Option.some.injEq]
    omega
