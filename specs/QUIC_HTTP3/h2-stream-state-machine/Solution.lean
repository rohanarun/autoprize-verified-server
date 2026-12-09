-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #745)

import Spec
open Autoprize

theorem closed_reach_aux : ∀ a b : H2StreamState, H2StreamReach a b →
    a = H2StreamState.closed → b = H2StreamState.closed := by
  intro a b hr
  induction hr with
  | refl s => intro h; exact h
  | step hs _ _ => intro ha; subst ha; cases hs

theorem hcl_aux : ∀ a b : H2StreamState, H2StreamReach a b →
    (a = H2StreamState.halfClosedLocal ∨ a = H2StreamState.closed) →
    b ≠ H2StreamState.openSt := by
  intro a b hr
  induction hr with
  | refl s =>
    intro h
    rcases h with h | h <;> subst h <;> intro h' <;> cases h'
  | step hs _ ih =>
    intro h
    rcases h with h | h <;> subst h <;> cases hs
    exact ih (Or.inr rfl)

theorem hcr_aux : ∀ a b : H2StreamState, H2StreamReach a b →
    (a = H2StreamState.halfClosedRemote ∨ a = H2StreamState.closed) →
    b ≠ H2StreamState.openSt := by
  intro a b hr
  induction hr with
  | refl s =>
    intro h
    rcases h with h | h <;> subst h <;> intro h' <;> cases h'
  | step hs _ ih =>
    intro h
    rcases h with h | h <;> subst h <;> cases hs
    exact ih (Or.inr rfl)

theorem solution : Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro s h
    exact closed_reach_aux _ _ h rfl
  · intro h
    exact hcl_aux _ _ h (Or.inl rfl) rfl
  · intro h
    exact hcr_aux _ _ h (Or.inl rfl) rfl
