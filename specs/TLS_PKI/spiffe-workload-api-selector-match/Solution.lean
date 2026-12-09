-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #760)

import Spec
open Autoprize

theorem solution : Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro s entry wl h
    simp only [entryMatches, List.all_cons, Bool.and_eq_true] at h ⊢
    exact h.2
  · intro s entry wl h
    simp only [entryMatches, List.all_eq_true, List.contains_cons, Bool.or_eq_true] at h ⊢
    intro x hx
    exact Or.inr (h x hx)
  · intro wl
    simp only [entryMatches, List.all_eq_true]
    intro x hx
    simpa using hx
