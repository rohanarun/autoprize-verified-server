-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #731)

import Spec
open Autoprize

theorem caa_replicate_none (ca n : Nat) :
    caaIssueAllows ca (List.replicate n none) = false := by
  induction n with
  | zero => rfl
  | succ k ih =>
    unfold caaIssueAllows at *
    simp only [List.replicate_succ, List.any_cons]
    rw [ih]
    rfl

theorem solution : Statement := by
  refine ⟨caa_replicate_none, fun target other n => ⟨?_, fun hne => ?_⟩⟩
  · unfold caaIssueAllows
    simp
  · have h := caa_replicate_none other n
    unfold caaIssueAllows at *
    simp only [List.any_cons, h, Bool.or_false]
    simp [Ne.symm hne]
