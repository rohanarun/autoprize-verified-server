-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #628)

import Spec
open Autoprize

theorem solution : Statement := by
  intro T tau tat now h
  have h1 : tat ≤ now + tau := by omega
  have h2 : Nat.max now tat = now := by
    simp only [Nat.max_def]; split <;> omega
  unfold stepGcra
  simp only [h1, ite_true, h2]
  refine ⟨?_, ?_⟩ <;> first | trivial | omega
