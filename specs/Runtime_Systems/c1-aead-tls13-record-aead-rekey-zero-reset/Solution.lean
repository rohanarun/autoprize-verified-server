-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1653)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro a h1 h2 h3; simp only [PTls13RecordAead9SendN]; exact h1
  | succ n ih =>
    intro a h1 h2 h3
    simp only [PTls13RecordAead9SendN]
    have hl : (PTls13RecordAead9Send a).limit = a.limit := by unfold PTls13RecordAead9Send; split <;> rfl
    have key : (PTls13RecordAead9Send a).total = (PTls13RecordAead9Send a).epoch * (PTls13RecordAead9Send a).limit + (PTls13RecordAead9Send a).sent ∧
        0 < (PTls13RecordAead9Send a).limit ∧ (PTls13RecordAead9Send a).sent < (PTls13RecordAead9Send a).limit := by
      unfold PTls13RecordAead9Send
      split
      · dsimp only; exact ⟨by omega, h2, by omega⟩
      · dsimp only; exact ⟨by rw [Nat.add_mul]; omega, h2, by omega⟩
    have := ih (PTls13RecordAead9Send a) key.1 key.2.1 key.2.2
    rw [hl] at this
    exact this
