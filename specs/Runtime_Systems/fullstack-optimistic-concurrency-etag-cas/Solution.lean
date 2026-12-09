-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #778)

import Spec
open Autoprize

theorem solution : Statement := by
  intro s v val1 val2 h
  unfold putIfMatch at *
  by_cases hv : v = s.ver
  · subst hv
    simp
  · simp [hv] at h
