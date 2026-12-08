-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #265)

import Spec
open Autoprize

theorem split_bound (m : Nat) (h : 0 < m) : ∀ n (xs : List Nat), xs.length ≤ n →
    (splitRecords m h xs).flatten = xs ∧
    (∀ f ∈ splitRecords m h xs, 0 < f.length ∧ f.length ≤ m) := by
  intro n
  induction n with
  | zero =>
    intro xs hl
    have : xs = [] := List.eq_nil_of_length_eq_zero (by omega)
    subst this
    simp [splitRecords]
  | succ n ih =>
    intro xs hl
    cases xs with
    | nil => simp [splitRecords]
    | cons x xs =>
      have hd : ((x :: xs).drop m).length ≤ n := by
        simp at hl ⊢
        omega
      have ⟨hf, hb⟩ := ih _ hd
      rw [splitRecords]
      refine ⟨?_, ?_⟩
      · simp only [List.flatten_cons, hf, List.take_append_drop]
      · intro f hfm
        simp only [List.mem_cons] at hfm
        rcases hfm with rfl | hfm
        · simp
          omega
        · exact hb f hfm

theorem solution : Autoprize.Statement := by
  intro m h xs
  exact split_bound m h xs.length xs (Nat.le_refl _)
