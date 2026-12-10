-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1677)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PXchacha20Poly13052Run]; omega
  | succ n ih =>
    intro c
    simp only [PXchacha20Poly13052Run]
    have := ih (PXchacha20Poly13052Tick c)
    have h2 : c.epoch ≤ (PXchacha20Poly13052Tick c).epoch := by
      unfold PXchacha20Poly13052Tick; split <;> (dsimp only; omega)
    omega
