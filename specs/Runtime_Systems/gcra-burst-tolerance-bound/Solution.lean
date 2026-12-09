-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #645)

import Spec
open Autoprize

theorem solution : Statement := by
  intro T tau tat now h
  unfold stepGcra at *
  by_cases hle : tat ≤ now + tau
  · simp only [hle, ↓reduceIte]
    have h1 : now ≤ Nat.max now tat := Nat.le_max_left now tat
    have h2 : Nat.max now tat ≤ now + tau := by
      unfold Nat.max
      exact Nat.max_le.mpr ⟨by omega, hle⟩
    constructor <;> omega
  · simp [hle] at h
