-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1109)

import Spec
open Autoprize

theorem key (H : Nat → Nat → Nat) (hH : ∀ a1 b1 a2 b2, H a1 b1 = H a2 b2 → a1 = a2 ∧ b1 = b2) :
    ∀ (l1 l2 : List Nat) (a b : Nat), l1.length = l2.length →
      chainHash H a l1 = chainHash H b l2 → a = b ∧ l1 = l2 := by
  intro l1
  induction l1 with
  | nil =>
    intro l2 a b hl h
    cases l2 with
    | nil => exact ⟨h, rfl⟩
    | cons _ _ => simp at hl
  | cons x l1 ih =>
    intro l2 a b hl h
    cases l2 with
    | nil => simp at hl
    | cons y l2 =>
      simp only [chainHash] at h
      simp only [List.length_cons] at hl
      obtain ⟨hab, hl12⟩ := ih l2 _ _ (by omega) h
      obtain ⟨e1, e2⟩ := hH _ _ _ _ hab
      subst e1; subst e2; subst hl12
      exact ⟨rfl, rfl⟩

theorem solution : Autoprize.Statement := by
  intro H hH root log1 log2 hl h
  exact (key H hH log1 log2 root root hl h).2
