-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1695)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro a h1 h2 h3; simp only [PXchacha20Poly13059SendN]; exact h1
  | succ n ih =>
    intro a h1 h2 h3
    simp only [PXchacha20Poly13059SendN]
    have hl : (PXchacha20Poly13059Send a).limit = a.limit := by unfold PXchacha20Poly13059Send; split <;> rfl
    have key : (PXchacha20Poly13059Send a).total = (PXchacha20Poly13059Send a).epoch * (PXchacha20Poly13059Send a).limit + (PXchacha20Poly13059Send a).sent ∧
        0 < (PXchacha20Poly13059Send a).limit ∧ (PXchacha20Poly13059Send a).sent < (PXchacha20Poly13059Send a).limit := by
      unfold PXchacha20Poly13059Send
      split
      · dsimp only; exact ⟨by omega, h2, by omega⟩
      · dsimp only; exact ⟨by rw [Nat.add_mul]; omega, h2, by omega⟩
    have := ih (PXchacha20Poly13059Send a) key.1 key.2.1 key.2.2
    rw [hl] at this
    exact this
