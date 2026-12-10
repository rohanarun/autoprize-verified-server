-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1556)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [POcb3Aes2562Run]; omega
  | succ n ih =>
    intro c
    simp only [POcb3Aes2562Run]
    have := ih (POcb3Aes2562Tick c)
    have h2 : c.epoch ≤ (POcb3Aes2562Tick c).epoch := by
      unfold POcb3Aes2562Tick; split <;> (dsimp only; omega)
    omega
