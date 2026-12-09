-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1184)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro H hH sk rs cp cs hs ha
  simp only [authKey, Bool.and_eq_true, decide_eq_true_eq] at ha
  exact ⟨ha.1.symm, hH _ _ (ha.2.trans hs)⟩
