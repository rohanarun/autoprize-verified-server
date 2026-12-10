-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1738)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro s hs; simp only [PJwtCekDerive1Run]; omega
  | succ n ih =>
    intro s hs
    simp only [PJwtCekDerive1Run]
    have := ih (PJwtCekDerive1Advance s) (by unfold PJwtCekDerive1Advance; split <;> omega)
    have h2 : s ≤ PJwtCekDerive1Advance s := by unfold PJwtCekDerive1Advance; split <;> omega
    omega
