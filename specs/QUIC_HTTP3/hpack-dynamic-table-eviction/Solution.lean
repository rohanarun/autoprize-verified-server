-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1142)

import Spec
open Autoprize

theorem ts_app : ∀ l1 l2 : List Nat, tableSize (l1 ++ l2) = tableSize l1 + tableSize l2 := by
  intro l1 l2
  induction l1 with
  | nil => simp [tableSize]
  | cons x xs ih => simp only [List.cons_append, tableSize, ih]; omega

theorem ts_rev : ∀ l : List Nat, tableSize l.reverse = tableSize l := by
  intro l
  induction l with
  | nil => rfl
  | cons x xs ih => rw [List.reverse_cons, ts_app, ih]; simp only [tableSize]; omega

theorem drop_le (limit : Nat) : ∀ l, tableSize (evictToFit.dropOldest limit l) ≤ limit := by
  intro l
  induction l with
  | nil => simp [evictToFit.dropOldest, tableSize]
  | cons y ys ih =>
    unfold evictToFit.dropOldest
    split
    · assumption
    · exact ih

theorem evict_le (limit : Nat) (t : List Nat) : tableSize (evictToFit limit t) ≤ limit := by
  cases t with
  | nil => simp [evictToFit, tableSize]
  | cons x xs =>
    have e : evictToFit limit (x :: xs) = (evictToFit.dropOldest limit (x :: xs).reverse).reverse := rfl
    rw [e, ts_rev]
    exact drop_le limit _

theorem solution : Autoprize.Statement := by
  intro maxSize tbl sz
  unfold insertDyn
  split
  · simp [tableSize]
  · have := evict_le (maxSize - sz) tbl
    simp only [tableSize]
    omega
