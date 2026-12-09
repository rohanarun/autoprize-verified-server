-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1123)

import Spec
open Autoprize

theorem filt_lt (o : Nat) : ∀ l : List Nat, o ∈ l → (l.filter (fun x => x != o)).length < l.length := by
  intro l
  induction l with
  | nil => intro h; simp at h
  | cons x xs ih =>
    intro h
    by_cases hx : x = o
    · subst hx
      rw [List.filter_cons_of_neg (by simp)]
      simp only [List.length_cons]
      exact Nat.lt_succ_of_le (List.length_filter_le _ _)
    · have h' : o ∈ xs := by
        rcases List.mem_cons.mp h with e | e
        · exact absurd e.symm hx
        · exact e
      rw [List.filter_cons_of_pos (by simp [hx])]
      simp only [List.length_cons]
      have := ih h'
      omega

theorem solution : Autoprize.Statement := by
  intro m officer approvals hm
  refine ⟨?_, ?_⟩
  · have e : addApproval officer (addApproval officer []) = [officer] := by simp [addApproval]
    rw [e]
    unfold hasQuorum
    simp only [List.length_cons, List.length_nil]
    omega
  · intro hl ho hq
    unfold hasQuorum revokeApproval at hq
    have := filt_lt officer approvals ho
    omega
