-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #870)

import Spec
open Autoprize

def CallbackInv (st : Nat) (s : OauthSession) : Prop :=
  (s.completedLogins = 0 ∧ s.expectedState = some st) ∨
  (s.completedLogins = 1 ∧ s.expectedState = none)

theorem callback_step_inv (st : Nat) {s t : OauthSession}
    (h : CallbackStep s t) (hs : CallbackInv st s) : CallbackInv st t := by
  cases h with
  | acceptCallback presented hMatch =>
    unfold CallbackInv at hs ⊢
    rcases hs with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · right
      simp [h1]
    · rw [h2] at hMatch
      cases hMatch

theorem callback_reach_inv (st : Nat) {s t : OauthSession}
    (h : CallbackReach s t) : CallbackInv st s → CallbackInv st t := by
  induction h with
  | refl _ => exact id
  | step hst _ ih => exact fun hs => ih (callback_step_inv st hst hs)

theorem solution : Statement := by
  intro st s h
  have hinv : CallbackInv st s := by
    apply callback_reach_inv st h
    unfold CallbackInv
    exact Or.inl ⟨rfl, rfl⟩
  unfold CallbackInv at hinv
  rcases hinv with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨by omega, fun h' => by omega, fun _ => h2⟩
  · exact ⟨by omega, fun _ => h2, fun h' => by omega⟩
