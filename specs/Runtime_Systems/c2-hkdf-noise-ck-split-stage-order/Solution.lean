-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1770)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro s hs; simp only [PNoiseCkSplit1Run]; omega
  | succ n ih =>
    intro s hs
    simp only [PNoiseCkSplit1Run]
    have := ih (PNoiseCkSplit1Advance s) (by unfold PNoiseCkSplit1Advance; split <;> omega)
    have h2 : s ≤ PNoiseCkSplit1Advance s := by unfold PNoiseCkSplit1Advance; split <;> omega
    omega
