-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #989)

import Spec

namespace Autoprize

theorem followPtrs_props : ∀ pos, ∀ nextPtr : Nat -> Option Nat,
    (followPtrs nextPtr pos).length ≤ pos + 1 ∧
    (∀ x ∈ followPtrs nextPtr pos, x ≤ pos) ∧
    (followPtrs nextPtr pos).Nodup := by
  intro pos
  induction pos using Nat.strongRecOn with
  | ind pos ih =>
    intro nextPtr
    cases hp : nextPtr pos with
    | none =>
        rw [Autoprize.followPtrs, hp]
        refine ⟨by simp, ?_, by simp⟩
        intro x hx
        simp only [List.mem_singleton] at hx
        omega
    | some target =>
        by_cases ht : target < pos
        · rw [Autoprize.followPtrs, hp]
          dsimp only
          rw [dif_pos ht]
          obtain ⟨h1, h2, h3⟩ := ih target ht nextPtr
          refine ⟨?_, ?_, ?_⟩
          · simp only [List.length_cons]
            omega
          · intro x hx
            simp only [List.mem_cons] at hx
            cases hx with
            | inl hx => rw [hx]; omega
            | inr hx => exact Nat.le_trans (h2 x hx) (Nat.le_of_lt ht)
          · simp only [List.nodup_cons]
            exact ⟨fun hmem => absurd (h2 pos hmem) (Nat.not_le.mpr ht), h3⟩
        · rw [Autoprize.followPtrs, hp]
          dsimp only
          rw [dif_neg ht]
          refine ⟨by simp, ?_, by simp⟩
          intro x hx
          simp only [List.mem_singleton] at hx
          omega

end Autoprize

theorem solution : Autoprize.Statement := by
  intro nextPtr pos
  exact Autoprize.followPtrs_props pos nextPtr
