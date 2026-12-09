-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1121)

import Spec
open Autoprize

theorem min_le (a b : Nat) : Nat.min a b ≤ a := by
  first | exact Nat.min_le_left a b | (unfold Nat.min; split <;> omega) | (simp only [Nat.min_def]; split <;> omega)

theorem chain : ∀ (steps : List (List Nat × Nat)) (t : Token),
    (steps.foldl (fun t step => attenuate t step.1 step.2) t).exp ≤ t.exp ∧
    ∀ s, s ∈ (steps.foldl (fun t step => attenuate t step.1 step.2) t).scopes → s ∈ t.scopes := by
  intro steps
  induction steps with
  | nil => intro t; exact ⟨Nat.le_refl _, fun s h => h⟩
  | cons st sts ih =>
    intro t
    simp only [List.foldl_cons]
    obtain ⟨h1, h2⟩ := ih (attenuate t st.1 st.2)
    refine ⟨Nat.le_trans h1 (min_le t.exp st.2), fun s hs => ?_⟩
    have := h2 s hs
    simp only [attenuate, List.mem_filter] at this
    exact this.1

theorem solution : Autoprize.Statement := by
  intro root steps
  exact chain steps root
