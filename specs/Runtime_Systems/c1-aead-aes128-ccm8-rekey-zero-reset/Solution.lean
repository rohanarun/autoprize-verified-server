-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1479)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro n
  induction n with
  | zero => intro a h1 h2 h3; simp only [PAes128Ccm89SendN]; exact h1
  | succ n ih =>
    intro a h1 h2 h3
    simp only [PAes128Ccm89SendN]
    have hl : (PAes128Ccm89Send a).limit = a.limit := by unfold PAes128Ccm89Send; split <;> rfl
    have key : (PAes128Ccm89Send a).total = (PAes128Ccm89Send a).epoch * (PAes128Ccm89Send a).limit + (PAes128Ccm89Send a).sent ∧
        0 < (PAes128Ccm89Send a).limit ∧ (PAes128Ccm89Send a).sent < (PAes128Ccm89Send a).limit := by
      unfold PAes128Ccm89Send
      split
      · dsimp only; exact ⟨by omega, h2, by omega⟩
      · dsimp only; exact ⟨by rw [Nat.add_mul]; omega, h2, by omega⟩
    have := ih (PAes128Ccm89Send a) key.1 key.2.1 key.2.2
    rw [hl] at this
    exact this
