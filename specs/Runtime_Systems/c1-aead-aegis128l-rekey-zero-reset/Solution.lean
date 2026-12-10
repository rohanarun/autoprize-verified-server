-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1477)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro a h1 h2 h3; simp only [PAegis128l9SendN]; exact h1
  | succ n ih =>
    intro a h1 h2 h3
    simp only [PAegis128l9SendN]
    have hl : (PAegis128l9Send a).limit = a.limit := by unfold PAegis128l9Send; split <;> rfl
    have key : (PAegis128l9Send a).total = (PAegis128l9Send a).epoch * (PAegis128l9Send a).limit + (PAegis128l9Send a).sent ∧
        0 < (PAegis128l9Send a).limit ∧ (PAegis128l9Send a).sent < (PAegis128l9Send a).limit := by
      unfold PAegis128l9Send
      split
      · dsimp only; exact ⟨by omega, h2, by omega⟩
      · dsimp only; exact ⟨by rw [Nat.add_mul]; omega, h2, by omega⟩
    have := ih (PAegis128l9Send a) key.1 key.2.1 key.2.2
    rw [hl] at this
    exact this
