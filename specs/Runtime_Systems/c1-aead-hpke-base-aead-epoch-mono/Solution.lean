-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1536)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PHpkeBaseAead2Run]; omega
  | succ n ih =>
    intro c
    simp only [PHpkeBaseAead2Run]
    have := ih (PHpkeBaseAead2Tick c)
    have h2 : c.epoch ≤ (PHpkeBaseAead2Tick c).epoch := by
      unfold PHpkeBaseAead2Tick; split <;> (dsimp only; omega)
    omega
