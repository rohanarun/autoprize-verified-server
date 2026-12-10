-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1593)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PQuicInitialAead2Run]; omega
  | succ n ih =>
    intro c
    simp only [PQuicInitialAead2Run]
    have := ih (PQuicInitialAead2Tick c)
    have h2 : c.epoch ≤ (PQuicInitialAead2Tick c).epoch := by
      unfold PQuicInitialAead2Tick; split <;> (dsimp only; omega)
    omega
