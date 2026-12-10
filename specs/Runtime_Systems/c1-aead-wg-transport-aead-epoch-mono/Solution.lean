-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1656)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PWgTransportAead2Run]; omega
  | succ n ih =>
    intro c
    simp only [PWgTransportAead2Run]
    have := ih (PWgTransportAead2Tick c)
    have h2 : c.epoch ≤ (PWgTransportAead2Tick c).epoch := by
      unfold PWgTransportAead2Tick; split <;> (dsimp only; omega)
    omega
