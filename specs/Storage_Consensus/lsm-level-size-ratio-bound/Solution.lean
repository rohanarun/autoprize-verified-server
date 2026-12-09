-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #433)

import Spec
open Autoprize

theorem step_eq (base s i : Nat) :
    base * (s + 1) ^ (i + 1) = base * (s + 1) ^ i * s + base * (s + 1) ^ i := by
  first
    | rw [Nat.pow_succ, ← Nat.mul_assoc, Nat.mul_add, Nat.mul_one]
    | grind [Nat.pow_succ]
    | simp [Nat.pow_succ, Nat.mul_add, Nat.mul_assoc]

theorem shift_eq (base s i n : Nat) :
    base * (s + 1) ^ (i + 1) * (s + 1) ^ n =
      base * (s + 1) ^ i * (s + 1) ^ (n + 1) := by
  first
    | (rw [Nat.pow_succ, Nat.pow_succ]; ac_rfl)
    | grind [Nat.pow_succ]
    | simp [Nat.pow_succ, Nat.mul_assoc, Nat.mul_comm, Nat.mul_left_comm]

theorem key_bound (base s : Nat) (levels : List Nat) :
    ∀ i : Nat, LevelsWithinCap base (s + 1) i levels →
      totalBytes levels * s + base * (s + 1) ^ i ≤
        base * (s + 1) ^ i * (s + 1) ^ levels.length := by
  induction levels with
  | nil =>
    intro i _
    simp [totalBytes]
  | cons sz rest ih =>
    intro i h
    simp only [LevelsWithinCap, levelCap] at h
    obtain ⟨h1, h2⟩ := h
    have h3 := ih (i + 1) h2
    have hs : sz * s ≤ base * (s + 1) ^ i * s := Nat.mul_le_mul_right _ h1
    have eA := step_eq base s i
    have eB := shift_eq base s i rest.length
    simp only [totalBytes, List.length_cons]
    rw [← eB, Nat.add_mul]
    omega

theorem solution : Statement := by
  intro base ratio levels hr h
  obtain ⟨s, rfl⟩ : ∃ s, ratio = s + 1 := ⟨ratio - 1, by omega⟩
  have k := key_bound base s levels 0 h
  simp only [Nat.pow_zero, Nat.mul_one] at k
  have hp : 0 < (s + 1) ^ levels.length := by
    first
      | exact Nat.pow_pos (by omega)
      | exact Nat.pos_pow_of_pos _ (by omega)
      | simp
  obtain ⟨m, hm⟩ : ∃ m, (s + 1) ^ levels.length = m + 1 :=
    ⟨(s + 1) ^ levels.length - 1, by omega⟩
  rw [hm] at k
  have e1 : s + 1 - 1 = s := by omega
  have e2 : m + 1 - 1 = m := by omega
  rw [hm, e1, e2]
  rw [Nat.mul_add, Nat.mul_one] at k
  omega
