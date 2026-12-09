-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #691)

import Spec
open Autoprize

theorem solution : Statement := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro k
    simp only [clientStreamId, serverStreamId]
    omega
  · intro a b
    simp only [clientStreamId, serverStreamId]
    omega
  · intro a b h
    simp only [clientStreamId]
    omega
  · intro a b h
    simp only [serverStreamId]
    omega
