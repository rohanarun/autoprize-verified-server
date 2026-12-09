-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #715)

import Spec
open Autoprize

theorem solution : Statement := by
  intro buf off width i h hi
  unfold xdpCheckBounds at h
  obtain ⟨_, h2⟩ := h
  constructor <;> omega
