-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1145)

import Spec
open Autoprize

theorem ch_app (H : Nat → Nat → Nat) : ∀ (l1 l2 : List Nat) (acc : Nat),
    chainHash H acc (l1 ++ l2) = chainHash H (chainHash H acc l1) l2 := by
  intro l1
  induction l1 with
  | nil => intros; rfl
  | cons x l ih =>
    intro l2 acc
    simp only [List.cons_append, chainHash]
    exact ih l2 _

theorem ch_inj (H : Nat → Nat → Nat) (hH : ∀ a1 b1 a2 b2, H a1 b1 = H a2 b2 → a1 = a2 ∧ b1 = b2) :
    ∀ (l : List Nat) (a b : Nat), chainHash H a l = chainHash H b l → a = b := by
  intro l
  induction l with
  | nil => intro a b h; exact h
  | cons x l ih =>
    intro a b h
    simp only [chainHash] at h
    exact (hH _ _ _ _ (ih _ _ h)).1

theorem solution : Autoprize.Statement := by
  intro H hH root e1 e2 pre suf hne heq
  rw [ch_app, ch_app] at heq
  simp only [chainHash] at heq
  exact hne (hH _ _ _ _ (ch_inj H hH suf _ _ heq)).2
