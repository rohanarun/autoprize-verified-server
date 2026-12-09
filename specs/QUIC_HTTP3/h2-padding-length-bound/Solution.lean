-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #763)

import Spec
open Autoprize

theorem solution : Statement := by
  constructor
  · intro payloadLen padLen d h
    unfold unpaddedLen at h
    by_cases hc : padLen + 1 ≤ payloadLen
    · simp only [hc] at h
      simp at h
      omega
    · simp [hc] at h
  · intro payloadLen padLen hle
    unfold unpaddedLen
    have hc : ¬ (padLen + 1 ≤ payloadLen) := by omega
    simp [hc]
