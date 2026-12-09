-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #753)

import Spec
open Autoprize

theorem removeAll_cons_eq (n : Nat) (xs : List Nat) :
    removeAll n (n :: xs) = removeAll n xs := by
  simp [removeAll]

theorem removeAll_cons_ne (n x : Nat) (xs : List Nat) (h : x ≠ n) :
    removeAll n (x :: xs) = x :: removeAll n xs := by
  simp [removeAll, h]

theorem removeAll_not_mem (n : Nat) : ∀ (l : List Nat), n ∉ removeAll n l
  | [] => by simp [removeAll]
  | x :: xs => by
    have ih := removeAll_not_mem n xs
    by_cases h : x = n
    · rw [h, removeAll_cons_eq]
      exact ih
    · rw [removeAll_cons_ne n x xs h]
      intro hm
      rcases List.mem_cons.mp hm with e | e
      · exact h e.symm
      · exact ih e

theorem removeAll_length_le (n : Nat) : ∀ (l : List Nat), (removeAll n l).length ≤ l.length
  | [] => by simp [removeAll]
  | x :: xs => by
    have ih := removeAll_length_le n xs
    by_cases h : x = n
    · rw [h, removeAll_cons_eq]
      simp only [List.length_cons]
      omega
    · rw [removeAll_cons_ne n x xs h]
      simp only [List.length_cons]
      omega

theorem removeAll_length_lt (n : Nat) : ∀ (l : List Nat), n ∈ l → (removeAll n l).length < l.length
  | [] => by simp
  | x :: xs => by
    intro hm
    have hle := removeAll_length_le n xs
    by_cases h : x = n
    · rw [h, removeAll_cons_eq]
      simp only [List.length_cons]
      omega
    · have hxs : n ∈ xs := by
        rcases List.mem_cons.mp hm with e | e
        · exact absurd e.symm h
        · exact e
      have ih := removeAll_length_lt n xs hxs
      rw [removeAll_cons_ne n x xs h]
      simp only [List.length_cons]
      omega

theorem contains_of_not_mem (n : Nat) (l : List Nat) (hn : n ∉ l) : l.contains n = false := by
  first
  | simpa using hn
  | grind
  | (cases hc : l.contains n
     · rfl
     · exact absurd (List.elem_iff.mp hc) hn)
  | (cases hc : l.contains n
     · rfl
     · exact absurd (List.contains_iff_mem.mp hc) hn)

theorem mem_of_contains (n : Nat) (l : List Nat) (hc : l.contains n = true) : n ∈ l := by
  first
  | simpa using hc
  | exact List.elem_iff.mp hc
  | exact List.contains_iff_mem.mp hc
  | grind

theorem consume_removeAll_none (n : Nat) (pool : List Nat) :
    consumeNonce (removeAll n pool) n = none := by
  have hm : n ∉ removeAll n pool := removeAll_not_mem n pool
  have hf : (removeAll n pool).contains n = false :=
    contains_of_not_mem n (removeAll n pool) hm
  first
  | (simp [consumeNonce, hm]; done)
  | (unfold consumeNonce
     rw [hf]
     rfl)
  | (unfold consumeNonce
     simp [hf])

theorem solution : Statement := by
  constructor
  · intro pool pool' n hc
    unfold consumeNonce at hc
    by_cases hp : pool.contains n = true
    · rw [if_pos hp] at hc
      cases hc
      exact consume_removeAll_none n pool
    · rw [if_neg hp] at hc
      cases hc
  · intro pool pool' n hc
    unfold consumeNonce at hc
    by_cases hp : pool.contains n = true
    · rw [if_pos hp] at hc
      cases hc
      exact removeAll_length_lt n pool (mem_of_contains n pool hp)
    · rw [if_neg hp] at hc
      cases hc
