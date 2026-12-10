-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1373)

import Spec
open Autoprize

theorem solution : Statement := by
  intro w p h
  unfold PKmEnvelopeAead4PlainLen at h
  by_cases hw : w ≥ 16
  · simp [hw] at h
    omega
  · simp [hw] at h
