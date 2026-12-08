-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #84)

import Spec

open Autoprize

private theorem circular {x y r : Nat} (hx : x < q) (hy : y ≤ q)
    (lo : y ≤ x + r) (hi : x ≤ y + r) :
    circDist x (y % q) ≤ r := by
  unfold circDist
  rw [Nat.mod_mod, Nat.mod_eq_of_lt hx]
  by_cases eq : y = q
  · subst y
    simp only [Nat.mod_self, Nat.zero_add, Nat.sub_zero]
    exact Nat.le_trans (Nat.min_le_right ..) (by unfold q at *; omega)
  · have hy' : y < q := by omega
    rw [Nat.mod_eq_of_lt hy']
    by_cases h : x ≤ y
    · apply Nat.le_trans (Nat.min_le_right ..)
      rw [show y + q - x = (y-x) + q by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
      omega
    · apply Nat.le_trans (Nat.min_le_left ..)
      rw [show x + q - y = (x-y) + q by omega, Nat.add_mod_right, Nat.mod_eq_of_lt (by omega)]
      omega

private theorem roundBound (d x : Nat) (hd : 1 ≤ d) (hu : d ≤ 11) (hx : x < q) :
    let m := 2 ^ d
    let n := (x*m + q/2)/q
    let y := (n*q + 2^(d-1))/m
    y ≤ q ∧ y ≤ x + (q+m)/(2*m) ∧ x ≤ y + (q+m)/(2*m) ∧
    decompress d (compress d x) = y % q := by
  have cases : d=1 ∨ d=2 ∨ d=3 ∨ d=4 ∨ d=5 ∨ d=6 ∨ d=7 ∨ d=8 ∨ d=9 ∨ d=10 ∨ d=11 := by omega
  unfold q at hx
  let n := (x * 2^d + 1664)/3329
  have bound : n ≤ 2^d := by
    rcases cases with h|h|h|h|h|h|h|h|h|h|h <;> subst d <;>
      dsimp [n] <;> omega
  have parts : n = 2^d ∨ n < 2^d := by omega
  change _ ∧ _ ∧ _ ∧ (((n % 2^d)*3329 + 2^(d-1))/2^d) = _
  rcases parts with e|lt
  · rw [e]
    rcases cases with h|h|h|h|h|h|h|h|h|h|h <;> subst d <;>
      simp [n] at e <;> dsimp [q] <;> omega
  · rw [Nat.mod_eq_of_lt lt]
    rcases cases with h|h|h|h|h|h|h|h|h|h|h <;> subst d <;>
      simp [n] at lt ⊢ <;> dsimp [q] <;> omega

theorem solution : Autoprize.Statement := by
  intro d x hd hu hx
  obtain ⟨hq, lo, hi, he⟩ := roundBound d x hd hu hx
  rw [he, Nat.pow_succ, Nat.mul_comm (2^d) 2]
  exact circular hx hq lo hi
