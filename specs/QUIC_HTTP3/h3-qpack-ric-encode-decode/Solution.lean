-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1133)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro M T ric hM h1 h2
  by_cases hr0 : ric = 0
  · subst hr0; simp [encodeRIC, decodeRIC]
  · have F0 : 0 < 2 * M := by omega
    have hs := Nat.mod_lt ric F0
    have hdr := Nat.div_add_mod ric (2 * M)
    have hdv := Nat.div_add_mod (T + M) (2 * M)
    have hrv := Nat.mod_lt (T + M) F0
    unfold encodeRIC decodeRIC
    rw [if_neg hr0]
    dsimp only
    rw [Nat.mul_comm ((T + M) / (2 * M)) (2 * M)]
    generalize ric % (2 * M) = s at hs hdr ⊢
    generalize ric / (2 * M) = q' at hdr
    generalize (T + M) / (2 * M) = q at hdv ⊢
    generalize (T + M) % (2 * M) = r at hdv hrv
    have up : q' ≤ q := by
      have : 2 * M * q' < 2 * M * (q + 1) := by rw [Nat.mul_succ]; omega
      exact Nat.le_of_lt_succ (Nat.lt_of_mul_lt_mul_left this)
    have lo : q ≤ q' + 1 := by
      have : 2 * M * q < 2 * M * (q' + 1 + 1) := by rw [Nat.mul_succ, Nat.mul_succ]; omega
      have := Nat.lt_of_mul_lt_mul_left this
      omega
    have hm : 2 * M * (q' + 1) = 2 * M * q' + 2 * M := Nat.mul_succ _ _
    rcases (show q = q' ∨ q = q' + 1 by omega) with e | e
    · subst e
      repeat' split
      all_goals (try simp only [Bool.or_eq_true, decide_eq_true_eq, Option.some.injEq] at *)
      all_goals omega
    · subst e
      rw [hm] at hdv ⊢
      repeat' split
      all_goals (try simp only [Bool.or_eq_true, decide_eq_true_eq, Option.some.injEq] at *)
      all_goals omega
