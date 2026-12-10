-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1716)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro s hs; simp only [PHpkeKeySchedule1Run]; omega
  | succ n ih =>
    intro s hs
    simp only [PHpkeKeySchedule1Run]
    have := ih (PHpkeKeySchedule1Advance s) (by unfold PHpkeKeySchedule1Advance; split <;> omega)
    have h2 : s ≤ PHpkeKeySchedule1Advance s := by unfold PHpkeKeySchedule1Advance; split <;> omega
    omega
