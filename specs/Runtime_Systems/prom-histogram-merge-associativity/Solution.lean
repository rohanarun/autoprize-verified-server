-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #762)

import Spec
open Autoprize

theorem phm_comm : ∀ a b : List Nat, mergeCounts a b = mergeCounts b a
  | [], [] => rfl
  | [], _ :: _ => rfl
  | _ :: _, [] => rfl
  | x :: xs, y :: ys => by
    simp only [mergeCounts, phm_comm xs ys, Nat.add_comm x y]

theorem phm_assoc : ∀ a b c : List Nat,
    mergeCounts (mergeCounts a b) c = mergeCounts a (mergeCounts b c)
  | [], _, _ => by simp [mergeCounts]
  | _ :: _, [], _ => by simp [mergeCounts]
  | _ :: _, _ :: _, [] => by simp [mergeCounts]
  | x :: xs, y :: ys, z :: zs => by
    simp only [mergeCounts, phm_assoc xs ys zs, Nat.add_assoc]

theorem phm_mono : ∀ a b : List Nat, nonDecr a → nonDecr b → nonDecr (mergeCounts a b)
  | [], _, _, _ => by simp [mergeCounts, nonDecr]
  | _ :: _, [], _, _ => by simp [mergeCounts, nonDecr]
  | [_], _ :: _, _, _ => by simp [mergeCounts, nonDecr]
  | _ :: _ :: _, [_], _, _ => by simp [mergeCounts, nonDecr]
  | x :: x' :: xs, y :: y' :: ys, ha, hb => by
    have ih := phm_mono (x' :: xs) (y' :: ys) ha.2 hb.2
    simp only [mergeCounts] at ih ⊢
    exact ⟨Nat.add_le_add ha.1 hb.1, ih⟩

theorem solution : Statement := ⟨phm_comm, phm_assoc, phm_mono⟩
