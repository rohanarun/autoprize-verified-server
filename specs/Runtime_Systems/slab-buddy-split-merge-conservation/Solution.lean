-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #456)

import Spec
open Autoprize

namespace BuddyProof

theorem totalMem_append (a b : List Nat) :
    totalMem (a ++ b) = totalMem a + totalMem b := by
  induction a with
  | nil => simp [totalMem]
  | cons x xs ih =>
    simp only [List.cons_append, totalMem, ih]
    omega

theorem pow_succ_eq (k : Nat) : 2 ^ (k + 1) = 2 ^ k + 2 ^ k := by
  rw [Nat.pow_succ]
  omega

theorem split_conserves (pre post : List Nat) (k : Nat) :
    totalMem (pre ++ k :: k :: post) = totalMem (pre ++ (k + 1) :: post) := by
  rw [totalMem_append, totalMem_append]
  simp only [totalMem]
  rw [pow_succ_eq k]
  omega

theorem step_conserves (b1 b2 : List Nat) (h : BuddyStep b1 b2) :
    totalMem b2 = totalMem b1 := by
  cases h with
  | splitBlock pre post k => exact split_conserves pre post k
  | coalescePair pre post k => exact (split_conserves pre post k).symm

theorem reach_conserves (b0 b : List Nat) (h : BuddyReach b0 b) :
    totalMem b = totalMem b0 := by
  induction h with
  | refl => rfl
  | step _ hs ih => exact (step_conserves _ _ hs).trans ih

end BuddyProof

theorem solution : Statement := by
  intro b0 b h
  exact BuddyProof.reach_conserves b0 b h
