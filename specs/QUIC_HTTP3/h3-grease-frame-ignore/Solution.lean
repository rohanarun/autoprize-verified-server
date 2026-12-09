-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #559)

import Spec
open Autoprize

theorem solution : Statement := by
  refine ⟨fun n => ⟨?_, ?_, ?_⟩, fun n1 n2 h => ?_⟩
  · simp only [greaseType]; omega
  · simp only [greaseType]; omega
  · simp only [isDefinedH3Frame, greaseType]; exact decide_eq_false (by omega)
  · simp only [greaseType] at h; omega
