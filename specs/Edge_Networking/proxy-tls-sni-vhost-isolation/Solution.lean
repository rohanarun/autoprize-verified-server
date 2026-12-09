-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #783)

import Spec
open Autoprize

theorem solution : Statement := by
  intro allowed sni http
  refine ⟨?_, ?_⟩
  · intro target h
    unfold routeVhost at h
    split at h
    · rename_i hc
      simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hc
      cases h
      exact ⟨hc.1.symm, rfl, hc.2⟩
    · cases h
  · intro hne
    unfold routeVhost
    split
    · rename_i hc
      simp only [Bool.and_eq_true, beq_iff_eq, decide_eq_true_eq] at hc
      exact absurd hc.1 hne
    · rfl
