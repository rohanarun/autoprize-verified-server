-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1944)

import Spec
open Autoprize

theorem solution : Statement := by
  intro kLen ivLen hpLen total h
  unfold PTls13ClientAts9BlockSize at h
  refine ⟨?_, ?_, ?_⟩ <;> omega
