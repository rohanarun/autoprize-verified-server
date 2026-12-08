-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: 1337isnot1337 (proof #116)

import Spec
import Init
import Std

open Autoprize

private theorem acceptedInvariant {s : State} (hr : Reachable s) :
    MonoAccepted s.accepted ∧ ∀ w ∈ s.accepted, w.token ≤ s.maxSeen := by
  induction hr with
  | init => simp [initState, MonoAccepted]
  | @step s _ _ hs ih =>
    cases hs with
    | grantLease => exact ih
    | acceptWrite tok val _ fence =>
      obtain ⟨mono, bound⟩ := ih
      have below : ∀ w ∈ s.accepted, w.token ≤ tok :=
        fun w hw => Nat.le_trans (bound w hw) fence
      refine ⟨⟨below, mono⟩, ?_⟩
      intro w hw
      rcases List.mem_cons.mp hw with rfl | hold
      · exact Nat.le_refl tok
      · exact below w hold

private theorem oldWrite {a b : State} (path : MultiStep a b) (w : WriteOp) :
    w ∈ b.accepted → w.token < a.maxSeen → w ∈ a.accepted := by
  induction path with
  | refl => exact fun hw _ => hw
  | step hs _ ih =>
    intro hw hlt
    cases hs with
    | grantLease => exact ih hw hlt
    | acceptWrite tok val _ fence =>
      have ht : w.token < tok := Nat.lt_of_lt_of_le hlt fence
      rcases List.mem_cons.mp (ih hw ht) with rfl | hold
      · exact (Nat.lt_irrefl tok ht).elim
      · exact hold

theorem solution : Autoprize.Statement := by
  refine ⟨fun _ hr => acceptedInvariant hr, ?_⟩
  intro s s' w₂ hr path hw₂ w₁ hw₁ hlt
  exact oldWrite path w₁ hw₁ (Nat.lt_of_lt_of_le hlt ((acceptedInvariant hr).2 w₂ hw₂))
