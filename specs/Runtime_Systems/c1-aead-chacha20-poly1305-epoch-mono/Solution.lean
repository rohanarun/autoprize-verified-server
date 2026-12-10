-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1515)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro c; simp only [PChacha20Poly13052Run]; omega
  | succ n ih =>
    intro c
    simp only [PChacha20Poly13052Run]
    have := ih (PChacha20Poly13052Tick c)
    have h2 : c.epoch ≤ (PChacha20Poly13052Tick c).epoch := by
      unfold PChacha20Poly13052Tick; split <;> (dsimp only; omega)
    omega
