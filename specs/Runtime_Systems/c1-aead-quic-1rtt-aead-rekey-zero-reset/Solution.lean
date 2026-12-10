-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1588)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro a h1 h2 h3; simp only [PQuic1rttAead9SendN]; exact h1
  | succ n ih =>
    intro a h1 h2 h3
    simp only [PQuic1rttAead9SendN]
    have hl : (PQuic1rttAead9Send a).limit = a.limit := by unfold PQuic1rttAead9Send; split <;> rfl
    have key : (PQuic1rttAead9Send a).total = (PQuic1rttAead9Send a).epoch * (PQuic1rttAead9Send a).limit + (PQuic1rttAead9Send a).sent ∧
        0 < (PQuic1rttAead9Send a).limit ∧ (PQuic1rttAead9Send a).sent < (PQuic1rttAead9Send a).limit := by
      unfold PQuic1rttAead9Send
      split
      · dsimp only; exact ⟨by omega, h2, by omega⟩
      · dsimp only; exact ⟨by rw [Nat.add_mul]; omega, h2, by omega⟩
    have := ih (PQuic1rttAead9Send a) key.1 key.2.1 key.2.2
    rw [hl] at this
    exact this
