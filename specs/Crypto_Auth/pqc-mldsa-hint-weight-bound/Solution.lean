-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #732)

import Spec
open Autoprize

theorem hintWeight_le_total : ∀ (polys : List (List Bool)) (p : List Bool),
    p ∈ polys → polyWeight p ≤ totalHintWeight polys
  | [], _, h => by cases h
  | q :: qs, p, h => by
    simp only [totalHintWeight]
    cases h with
    | head => omega
    | tail _ h' =>
      have := hintWeight_le_total qs p h'
      omega

theorem solution : Statement := by
  intro omega polys h
  refine ⟨?_, ?_⟩
  · intro p hp
    have := hintWeight_le_total polys p hp
    omega
  · omega
