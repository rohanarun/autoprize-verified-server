-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1575)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PQuic1rttAead2Run]; omega
  | succ n ih =>
    intro c
    simp only [PQuic1rttAead2Run]
    have := ih (PQuic1rttAead2Tick c)
    have h2 : c.epoch ≤ (PQuic1rttAead2Tick c).epoch := by
      unfold PQuic1rttAead2Tick; split <;> (dsimp only; omega)
    omega
