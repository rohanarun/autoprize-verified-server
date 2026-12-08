-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #277)

import Spec
open Autoprize

theorem acc_skip (d : Nat) : ∀ (p : List Nat) (cur rest : List Nat), d ∉ p →
    splitOnAcc d cur (p ++ rest) = splitOnAcc d (p.reverse ++ cur) rest := by
  intro p
  induction p with
  | nil => intros; rfl
  | cons x p ih =>
    intro cur rest hp
    have hx : x ≠ d := fun h => hp (by simp [h])
    have hp' : d ∉ p := fun h => hp (by simp [h])
    simp only [List.cons_append, splitOnAcc]
    rw [if_neg hx, ih (x :: cur) rest hp']
    simp

theorem join_cc (d : Nat) (p q : List Nat) (ps : List (List Nat)) :
    joinWith d (p :: q :: ps) = p ++ d :: joinWith d (q :: ps) := by
  simp [joinWith]

theorem split_join (d : Nat) : ∀ (parts : List (List Nat)), parts ≠ [] →
    (∀ p ∈ parts, d ∉ p) → splitOnAcc d [] (joinWith d parts) = parts := by
  intro parts
  induction parts with
  | nil => intro h; exact absurd rfl h
  | cons p ps ih =>
    intro _ hall
    have hp : d ∉ p := hall p (by simp)
    cases ps with
    | nil =>
      have e : joinWith d [p] = p ++ [] := by simp [joinWith]
      rw [e, acc_skip d p [] [] hp]
      simp [splitOnAcc]
    | cons q qs =>
      rw [join_cc, acc_skip d p [] _ hp]
      simp only [splitOnAcc, if_pos, List.append_nil, List.reverse_reverse]
      rw [ih (by simp) (fun r hr => hall r (by simp [hr]))]

theorem solution : Autoprize.Statement := by
  intro d parts hne hall
  exact split_join d parts hne hall
