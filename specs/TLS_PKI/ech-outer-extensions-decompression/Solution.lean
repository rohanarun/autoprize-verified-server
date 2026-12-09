-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1024)

import Spec

namespace Autoprize

theorem expand_aux : ∀ (refs : List Nat) (outerExts : List ExtEntry) (expanded : List ExtEntry),
    expandOuterRefs outerExts refs = some expanded →
    echExtType ∉ refs ∧ expanded.length = refs.length ∧ ∀ e ∈ expanded, e ∈ outerExts
  | [], outerExts, expanded, h => by
      simp only [expandOuterRefs] at h
      cases h
      exact ⟨by simp, rfl, by simp⟩
  | t :: ts, outerExts, expanded, h => by
      simp only [expandOuterRefs] at h
      by_cases ht : (t == echExtType) = true
      · simp only [ht, if_true] at h
        exact absurd h (by simp)
      · simp only [ht, if_false] at h
        cases hf : findExt outerExts t with
        | none =>
          simp only [hf] at h
          exact absurd h (by simp)
        | some e =>
          cases hr : expandOuterRefs outerExts ts with
          | none =>
            simp only [hf, hr] at h
            exact absurd h (by simp)
          | some rest =>
            simp only [hf, hr] at h
            cases h
            obtain ⟨i1, i2, i3⟩ := expand_aux ts outerExts rest hr
            have htne : t ≠ echExtType := by
              intro hEq
              rw [hEq] at ht
              simp at ht
            refine ⟨?_, ?_, ?_⟩
            · intro hmem
              rcases List.mem_cons.mp hmem with rfl | htail
              · exact htne rfl
              · exact i1 htail
            · simp only [List.length_cons, i2]
            · intro e2 he2
              rcases List.mem_cons.mp he2 with rfl | htail
              · exact List.mem_of_find?_eq_some hf
              · exact i3 e2 htail

end Autoprize

theorem solution : Autoprize.Statement := by
  intro outerExts refs expanded h
  exact Autoprize.expand_aux refs outerExts expanded h
