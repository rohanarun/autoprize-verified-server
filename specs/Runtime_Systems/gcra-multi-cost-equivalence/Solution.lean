-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1108)

import Spec

namespace Autoprize

theorem rep_eq (T tau now : Nat) : ∀ (k j : Nat), j * T + k * T ≤ tau + T →
    repeatStep T tau now k (now + j * T) = now + (j + k) * T
  | 0, j, _ => by
      show now + j * T = now + (j + 0) * T
      rw [Nat.add_zero]
  | k + 1, j, h => by
      have e2 : j * T + (k * T + T) = j * T + (k + 1) * T := by
        simp only [Nat.add_mul, Nat.one_mul]
      have h' : j * T + (k * T + T) ≤ tau + T := by
        rw [e2]
        exact h
      have hguard : now + j * T ≤ now + tau := by
        have h1 : j * T ≤ tau := by omega
        exact Nat.add_le_add_left h1 now
      have hstep : stepGcra T tau (now + j * T) now = now + (j + 1) * T := by
        simp only [stepGcra, if_pos hguard, Nat.max_eq_right (Nat.le_add_right now (j * T)),
          Nat.add_mul, Nat.one_mul]
        omega
      show repeatStep T tau now k (stepGcra T tau (now + j * T) now) = now + (j + (k + 1)) * T
      rw [hstep]
      have h2 : (j + 1) * T + k * T ≤ tau + T := by
        have e3 : (j + 1) * T + k * T = j * T + (k * T + T) := by
          simp only [Nat.add_mul, Nat.one_mul]
          omega
        rw [e3]
        exact h'
      rw [rep_eq T tau now k (j + 1) h2]
      have e4 : ((j + 1) + k) * T = j * T + k * T + T := by
        simp only [Nat.add_mul, Nat.one_mul]
        omega
      have e5 : (j + (k + 1)) * T = j * T + k * T + T := by
        simp only [Nat.add_mul, Nat.one_mul]
        omega
      simp only [e4, e5]

end Autoprize

theorem solution : Autoprize.Statement := by
  intro T tau tat now c hle hc hc1
  have hstep : Autoprize.stepGcra T tau tat now = now + 1 * T := by
    simp only [Autoprize.stepGcra, if_pos (Nat.le_trans hle (Nat.le_add_right now tau)),
      Nat.max_eq_left hle, Nat.one_mul]
  obtain ⟨d, rfl⟩ : ∃ d, c = d + 1 := ⟨c - 1, by omega⟩
  show Autoprize.repeatStep T tau now (d + 1) tat = now + (d + 1) * T
  show Autoprize.repeatStep T tau now d (Autoprize.stepGcra T tau tat now) = now + (d + 1) * T
  rw [hstep]
  have h2 : 1 * T + d * T ≤ tau + T := by
    have e : 1 * T + d * T = (d + 1) * T := by
      simp only [Nat.add_mul, Nat.one_mul]
      omega
    rw [e]
    exact hc
  rw [Autoprize.rep_eq T tau now d 1 h2]
  have e6 : (1 + d) * T = (d + 1) * T := by
    simp only [Nat.add_mul, Nat.one_mul]
    omega
  simp only [e6]
