-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1539)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro a h1 h2 h3; simp only [PHpkeBaseAead9SendN]; exact h1
  | succ n ih =>
    intro a h1 h2 h3
    simp only [PHpkeBaseAead9SendN]
    have hl : (PHpkeBaseAead9Send a).limit = a.limit := by unfold PHpkeBaseAead9Send; split <;> rfl
    have key : (PHpkeBaseAead9Send a).total = (PHpkeBaseAead9Send a).epoch * (PHpkeBaseAead9Send a).limit + (PHpkeBaseAead9Send a).sent ∧
        0 < (PHpkeBaseAead9Send a).limit ∧ (PHpkeBaseAead9Send a).sent < (PHpkeBaseAead9Send a).limit := by
      unfold PHpkeBaseAead9Send
      split
      · dsimp only; exact ⟨by omega, h2, by omega⟩
      · dsimp only; exact ⟨by rw [Nat.add_mul]; omega, h2, by omega⟩
    have := ih (PHpkeBaseAead9Send a) key.1 key.2.1 key.2.2
    rw [hl] at this
    exact this
