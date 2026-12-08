-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #268)

import Spec
open Autoprize

theorem cons_ne_self' {α : Type} (a : α) (l : List α) : l ≠ a :: l := by
  intro h
  have := congrArg List.length h
  simp at this

theorem solution : Autoprize.Statement := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro ls; simp [sanMatches]
  · intro parent
    cases parent with
    | nil => simp [sanMatches]
    | cons a rest => simp [sanMatches, cons_ne_self' a rest]
  · intro parent a b
    have : b :: parent ≠ parent := fun h => cons_ne_self' b parent h.symm
    simp [sanMatches, this]
  · intro parent h hm
    cases h with
    | nil => simp [sanMatches] at hm
    | cons x rest =>
      simp [sanMatches] at hm
      obtain ⟨rfl, hne⟩ := hm
      refine ⟨by simp, ?_⟩
      intro hnil; subst hnil; simp at hne
