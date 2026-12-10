-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1776)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro s hs; simp only [PNoiseIkpsk2Mix1Run]; omega
  | succ n ih =>
    intro s hs
    simp only [PNoiseIkpsk2Mix1Run]
    have := ih (PNoiseIkpsk2Mix1Advance s) (by unfold PNoiseIkpsk2Mix1Advance; split <;> omega)
    have h2 : s ≤ PNoiseIkpsk2Mix1Advance s := by unfold PNoiseIkpsk2Mix1Advance; split <;> omega
    omega
