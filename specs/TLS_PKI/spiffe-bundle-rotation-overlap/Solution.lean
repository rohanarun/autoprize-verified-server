-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #702)

import Spec
open Autoprize

theorem solution : Statement := by
  intro kOld kNew
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [bundleVerifies]
  · simp [bundleVerifies]
  · simp [bundleVerifies]
  · intro h
    simp [bundleVerifies]
    exact h
