-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #21)

import Spec

private theorem append_eq_of_length_eq {α : Type} {a b c d : List α}
    (h : a ++ b = c ++ d) (hl : a.length = c.length) : a = c ∧ b = d := by
  induction a generalizing c with
  | nil =>
    cases c with
    | nil => exact ⟨rfl, h⟩
    | cons _ _ => simp at hl
  | cons x xs ih =>
    cases c with
    | nil => simp at hl
    | cons y ys =>
      simp only [List.cons_append, List.cons.injEq, List.length_cons, Nat.succ.injEq] at h hl
      have ⟨h1, h2⟩ := ih h.2 hl
      exact ⟨by rw [h.1, h1], h2⟩

theorem solution : Autoprize.Statement := by
  intro α kdf t₁ t₂ hinj hw₁ hw₂ hcomb
  have hinput : Autoprize.combinerInput t₁ = Autoprize.combinerInput t₂ := hinj _ _ hcomb
  unfold Autoprize.combinerInput at hinput
  simp only [List.append_assoc] at hinput
  obtain ⟨h1₁, h2₁, h3₁, _⟩ := hw₁
  obtain ⟨h1₂, h2₂, h3₂, _⟩ := hw₂
  have ⟨hssc, hr₁⟩ := append_eq_of_length_eq hinput (h1₁.trans h1₂.symm)
  have ⟨hsspq, hr₂⟩ := append_eq_of_length_eq hr₁ (h2₁.trans h2₂.symm)
  have ⟨hct, hpk⟩ := append_eq_of_length_eq hr₂ (h3₁.trans h3₂.symm)
  cases t₁
  cases t₂
  simp only at hssc hsspq hct hpk
  subst hssc hsspq hct hpk
  rfl
