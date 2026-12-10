-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1464)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PAes128Gcm2Run]; omega
  | succ n ih =>
    intro c
    simp only [PAes128Gcm2Run]
    have := ih (PAes128Gcm2Tick c)
    have h2 : c.epoch ≤ (PAes128Gcm2Tick c).epoch := by
      unfold PAes128Gcm2Tick; split <;> (dsimp only; omega)
    omega
