-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1500)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro a h1 h2 h3; simp only [PAscon128a9SendN]; exact h1
  | succ n ih =>
    intro a h1 h2 h3
    simp only [PAscon128a9SendN]
    have hl : (PAscon128a9Send a).limit = a.limit := by unfold PAscon128a9Send; split <;> rfl
    have key : (PAscon128a9Send a).total = (PAscon128a9Send a).epoch * (PAscon128a9Send a).limit + (PAscon128a9Send a).sent ∧
        0 < (PAscon128a9Send a).limit ∧ (PAscon128a9Send a).sent < (PAscon128a9Send a).limit := by
      unfold PAscon128a9Send
      split
      · dsimp only; exact ⟨by omega, h2, by omega⟩
      · dsimp only; exact ⟨by rw [Nat.add_mul]; omega, h2, by omega⟩
    have := ih (PAscon128a9Send a) key.1 key.2.1 key.2.2
    rw [hl] at this
    exact this
