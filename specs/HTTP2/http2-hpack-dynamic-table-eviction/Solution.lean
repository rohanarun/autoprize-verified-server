-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #326)

import Spec
open Autoprize

namespace Autoprize

theorem tableSize_nil_eq : tableSize ([] : List HpackEntry) = 0 := by
  simp [tableSize]

theorem tableSize_cons_eq (e : HpackEntry) (t : List HpackEntry) :
    tableSize (e :: t) = entrySize e + tableSize t := by
  simp [tableSize]

theorem evict_nil_eq (limit : Nat) : evictToFit limit [] = [] := by
  first
    | (rw [evictToFit]; done)
    | (unfold evictToFit; rfl)
    | simp [evictToFit]

theorem evict_cons_eq (limit : Nat) (x : HpackEntry) (xs : List HpackEntry) :
    evictToFit limit (x :: xs) =
      (if tableSize (x :: xs) ≤ limit then x :: xs
       else evictToFit limit (x :: xs).dropLast) := by
  first
    | (rw [evictToFit]; done)
    | (unfold evictToFit; rfl)
    | (conv => lhs; unfold evictToFit)

theorem evict_le_aux (limit : Nat) :
    ∀ n (t : List HpackEntry), t.length ≤ n → tableSize (evictToFit limit t) ≤ limit := by
  intro n
  induction n with
  | zero =>
    intro t h
    cases t with
    | nil =>
      rw [evict_nil_eq, tableSize_nil_eq]
      exact Nat.zero_le _
    | cons x xs =>
      have h2 : (x :: xs).length = xs.length + 1 := rfl
      omega
  | succ n ih =>
    intro t h
    cases t with
    | nil =>
      rw [evict_nil_eq, tableSize_nil_eq]
      exact Nat.zero_le _
    | cons x xs =>
      rw [evict_cons_eq]
      by_cases hc : tableSize (x :: xs) ≤ limit
      · rw [if_pos hc]
        exact hc
      · rw [if_neg hc]
        apply ih
        have h1 : ((x :: xs).dropLast).length = xs.length := by simp
        have h2 : (x :: xs).length = xs.length + 1 := rfl
        omega

theorem evict_le (limit : Nat) (t : List HpackEntry) :
    tableSize (evictToFit limit t) ≤ limit :=
  evict_le_aux limit t.length t (Nat.le_refl _)

theorem insert_le (maxSize : Nat) (t : List HpackEntry) (e : HpackEntry) :
    tableSize (hpackInsert maxSize t e) ≤ maxSize := by
  unfold hpackInsert
  by_cases h : entrySize e > maxSize
  · rw [if_pos h, tableSize_nil_eq]
    exact Nat.zero_le _
  · rw [if_neg h, tableSize_cons_eq]
    have h3 := evict_le (maxSize - entrySize e) t
    omega

theorem insert_big (maxSize : Nat) (t : List HpackEntry) (e : HpackEntry)
    (h : entrySize e > maxSize) : hpackInsert maxSize t e = [] := by
  unfold hpackInsert
  rw [if_pos h]

end Autoprize

theorem solution : Statement :=
  ⟨fun limit t => Autoprize.evict_le limit t,
   fun maxSize t e => Autoprize.insert_le maxSize t e,
   fun maxSize t e h => Autoprize.insert_big maxSize t e h⟩
