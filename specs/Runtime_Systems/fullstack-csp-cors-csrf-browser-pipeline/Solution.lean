-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #784)

import Spec
open Autoprize

theorem solution : Statement := by
  intro allowedOrigins r h
  simp only [allowBrowserMutation, Bool.and_eq_true, List.contains_iff_mem, decide_eq_true_eq] at h
  exact ⟨h.1.1, h.1.2, h.2⟩
