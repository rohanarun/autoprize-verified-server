-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1461)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PAegis2562Run]; omega
  | succ n ih =>
    intro c
    simp only [PAegis2562Run]
    have := ih (PAegis2562Tick c)
    have h2 : c.epoch ≤ (PAegis2562Tick c).epoch := by
      unfold PAegis2562Tick; split <;> (dsimp only; omega)
    omega
