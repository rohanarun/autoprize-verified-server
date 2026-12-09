-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1201)

import Spec
open Autoprize

theorem inv (cap : Nat) : ∀ s1 s, LeakyReach s1 s → s1 = ⟨cap, 0, 0, 0⟩ →
    s.cap = cap ∧ s.level ≤ cap ∧ s.admitted = s.level + s.drained := by
  intro s1 s h
  induction h with
  | refl => intro e; subst e; simp
  | step _ st ih =>
    intro e
    obtain ⟨h0, h1, h2⟩ := ih e
    cases st with
    | admit a hFit => dsimp only; exact ⟨h0, by omega, by omega⟩
    | drain d hAvail => dsimp only; exact ⟨h0, by omega, by omega⟩

theorem solution : Autoprize.Statement := by
  intro cap s h
  have ⟨_, h1, h2⟩ := inv cap _ s h rfl
  exact ⟨h1, h2⟩
