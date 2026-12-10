-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1458)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PAegis128l2Run]; omega
  | succ n ih =>
    intro c
    simp only [PAegis128l2Run]
    have := ih (PAegis128l2Tick c)
    have h2 : c.epoch ≤ (PAegis128l2Tick c).epoch := by
      unfold PAegis128l2Tick; split <;> (dsimp only; omega)
    omega
