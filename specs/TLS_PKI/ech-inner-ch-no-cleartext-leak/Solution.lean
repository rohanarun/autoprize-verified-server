-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1022)

import Spec

namespace Autoprize

theorem no_leak (innerExts : List TaggedExt) (pubSni : TaggedExt)
    (h : pubSni.sensitive = false) :
    (∀ e ∈ buildOuterExts innerExts pubSni, e.sensitive = false) ∧
    (∀ e ∈ innerExts, e.sensitive = false → e ∈ buildOuterExts innerExts pubSni) := by
  constructor
  · intro e he
    simp only [buildOuterExts, List.mem_cons] at he
    rcases he with rfl | he
    · exact h
    · have hf := (List.mem_filter.mp he).2
      simp only [Bool.not_eq_true'] at hf
      exact hf
  · intro e he hs
    simp only [buildOuterExts, List.mem_cons]
    refine Or.inr ?_
    simp only [List.mem_filter]
    exact ⟨he, by rw [hs]; rfl⟩

end Autoprize

theorem solution : Autoprize.Statement := Autoprize.no_leak
