-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1478)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro a h1 h2 h3; simp only [PAegis2569SendN]; exact h1
  | succ n ih =>
    intro a h1 h2 h3
    simp only [PAegis2569SendN]
    have hl : (PAegis2569Send a).limit = a.limit := by unfold PAegis2569Send; split <;> rfl
    have key : (PAegis2569Send a).total = (PAegis2569Send a).epoch * (PAegis2569Send a).limit + (PAegis2569Send a).sent ∧
        0 < (PAegis2569Send a).limit ∧ (PAegis2569Send a).sent < (PAegis2569Send a).limit := by
      unfold PAegis2569Send
      split
      · dsimp only; exact ⟨by omega, h2, by omega⟩
      · dsimp only; exact ⟨by rw [Nat.add_mul]; omega, h2, by omega⟩
    have := ih (PAegis2569Send a) key.1 key.2.1 key.2.2
    rw [hl] at this
    exact this
