-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #474)

import Spec
open Autoprize

theorem solution : Statement := by
  intro base e freshTag h1 h2
  refine ⟨freshTag, ?_, ?_⟩
  · simp [orMerge, orAdd]
  · simp [orMerge, orAdd, orRemove, h1, h2]
