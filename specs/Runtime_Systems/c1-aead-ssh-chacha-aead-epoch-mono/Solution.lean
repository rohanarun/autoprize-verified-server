-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1614)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PSshChachaAead2Run]; omega
  | succ n ih =>
    intro c
    simp only [PSshChachaAead2Run]
    have := ih (PSshChachaAead2Tick c)
    have h2 : c.epoch ≤ (PSshChachaAead2Tick c).epoch := by
      unfold PSshChachaAead2Tick; split <;> (dsimp only; omega)
    omega
