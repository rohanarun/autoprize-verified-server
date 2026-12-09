-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1172)

import Spec
open Autoprize

theorem last_ge : ∀ (rest : List Nat) (c : Nat), isNonDecr c rest → c ≤ lastOr c rest := by
  intro rest
  induction rest with
  | nil => intro c _; simp [lastOr]
  | cons x xs ih =>
    intro c h
    simp only [isNonDecr] at h
    simp only [lastOr]
    have := ih x h.2
    omega

theorem solution : Autoprize.Statement := by
  intro first rest
  induction rest generalizing first with
  | nil => intro _; simp [promIncreaseAux, lastOr]
  | cons cur rest ih =>
    intro h
    simp only [isNonDecr] at h
    have h2 := ih cur h.2
    have h3 := last_ge rest cur h.2
    simp only [promIncreaseAux, lastOr]
    rw [if_pos h.1]
    omega
