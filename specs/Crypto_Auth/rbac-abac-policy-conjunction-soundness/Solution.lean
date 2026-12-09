-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #758)

import Spec
open Autoprize

theorem solution : Statement := by
  intro req
  unfold evalCombined
  simp only [Bool.and_eq_true, decide_eq_true_eq, and_assoc]
