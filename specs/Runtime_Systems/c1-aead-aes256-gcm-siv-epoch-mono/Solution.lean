-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1496)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PAes256GcmSiv2Run]; omega
  | succ n ih =>
    intro c
    simp only [PAes256GcmSiv2Run]
    have := ih (PAes256GcmSiv2Tick c)
    have h2 : c.epoch ≤ (PAes256GcmSiv2Tick c).epoch := by
      unfold PAes256GcmSiv2Tick; split <;> (dsimp only; omega)
    omega
