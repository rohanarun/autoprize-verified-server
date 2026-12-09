-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1158)

import Spec
open Autoprize

def P (jkt : Nat) (s : RsState) : Prop :=
  s.boundJkt = jkt ∧ noDupJti s.usedJtis ∧
  ∀ p, p ∈ s.acceptedProofs → p.jkt = jkt ∧ p.jti ∈ s.usedJtis

theorem step_P (jkt : Nat) (s s' : RsState) (st : DpopStep s s') (h : P jkt s) : P jkt s' := by
  obtain ⟨h0, h1, h2⟩ := h
  cases st with
  | acceptReq m u p hKey hM hU hFresh =>
    refine ⟨h0, ⟨hFresh, h1⟩, ?_⟩
    intro q hq
    rcases List.mem_cons.mp hq with rfl | hq
    · exact ⟨hKey.trans h0, List.mem_cons_self⟩
    · have := h2 q hq
      exact ⟨this.1, List.mem_cons_of_mem _ this.2⟩

theorem reach_P (jkt : Nat) : ∀ s1 s3, DpopReach s1 s3 → P jkt s1 → P jkt s3 := by
  intro s1 s3 h
  induction h with
  | refl => exact id
  | step st _ ih => intro hp; exact ih (step_P jkt _ _ st hp)

theorem solution : Autoprize.Statement := by
  intro jkt s h
  have := reach_P jkt _ s h ⟨rfl, trivial, fun p hp => by simp at hp⟩
  exact ⟨this.2.1, this.2.2⟩
