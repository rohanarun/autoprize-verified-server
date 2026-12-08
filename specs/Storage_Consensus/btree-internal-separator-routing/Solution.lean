-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #173)

import Spec

namespace Autoprize

private theorem childIndex_spec (k : Nat) (seps : List Nat) :
    let idx := childIndex k seps
    idx ≤ seps.length ∧
    (∀ i s, i < idx -> seps[i]? = some s -> s ≤ k) ∧
    (∀ s, seps[idx]? = some s -> k < s) := by
  induction seps with
  | nil =>
    simp [childIndex]
  | cons sep rest ih =>
    simp only [childIndex]
    split
    · rename_i hlt
      refine ⟨Nat.zero_le _, ?_, ?_⟩
      · intro i s hi
        contradiction
      · intro s hs
        simp at hs
        subst hs
        exact hlt
    · rename_i hnot
      have hle : sep ≤ k := Nat.le_of_not_lt hnot
      rcases ih with ⟨ih_len, ih_left, ih_right⟩
      refine ⟨by simp [List.length]; omega, ?_, ?_⟩
      · intro i s hi hs
        cases i with
        | zero =>
          simp at hs
          subst hs
          exact hle
        | succ j =>
          simp at hs
          exact ih_left j s (by omega) hs
      · intro s hs
        simp [Nat.add_comm] at hs
        exact ih_right s hs

end Autoprize

theorem solution : Autoprize.Statement := by
  intro k seps _
  exact Autoprize.childIndex_spec k seps
