-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1116)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  intro K hK
  refine ⟨?_, ?_⟩
  · intro c1 q1 t1 c2 q2 t2 hor heq
    unfold combineKey at heq
    obtain ⟨h1, h2, h3⟩ := hK _ _ _ _ _ _ heq
    rcases hor with h | h | h
    · exact h h1
    · exact h h2
    · exact h h3
  · intro c1 q1 t1 c2 q2 t2 heq
    unfold combineKey at heq
    exact hK _ _ _ _ _ _ heq
