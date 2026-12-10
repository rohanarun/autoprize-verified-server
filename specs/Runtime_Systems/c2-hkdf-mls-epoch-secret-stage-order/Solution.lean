-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1758)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro s hs; simp only [PMlsEpochSecret1Run]; omega
  | succ n ih =>
    intro s hs
    simp only [PMlsEpochSecret1Run]
    have := ih (PMlsEpochSecret1Advance s) (by unfold PMlsEpochSecret1Advance; split <;> omega)
    have h2 : s ≤ PMlsEpochSecret1Advance s := by unfold PMlsEpochSecret1Advance; split <;> omega
    omega
