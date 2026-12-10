-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1635)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PTls13RecordAead2Run]; omega
  | succ n ih =>
    intro c
    simp only [PTls13RecordAead2Run]
    have := ih (PTls13RecordAead2Tick c)
    have h2 : c.epoch ≤ (PTls13RecordAead2Tick c).epoch := by
      unfold PTls13RecordAead2Tick; split <;> (dsimp only; omega)
    omega
