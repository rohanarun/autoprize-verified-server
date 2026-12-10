-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1410)

import Spec
open Autoprize

theorem send_limit (a : PChacha20Poly13059Acc) :
    (PChacha20Poly13059Send a).limit = a.limit := by
  unfold PChacha20Poly13059Send
  split <;> rfl

theorem send_inv (a : PChacha20Poly13059Acc)
    (h1 : a.total = a.epoch * a.limit + a.sent) (h2 : 0 < a.limit) (h3 : a.sent < a.limit) :
    (PChacha20Poly13059Send a).total = (PChacha20Poly13059Send a).epoch * a.limit + (PChacha20Poly13059Send a).sent
    ∧ (PChacha20Poly13059Send a).sent < a.limit := by
  unfold PChacha20Poly13059Send
  split
  · dsimp only
    generalize a.epoch * a.limit = m at h1 ⊢
    constructor <;> omega
  · dsimp only
    have e : (a.epoch + 1) * a.limit = a.epoch * a.limit + a.limit := by
      rw [Nat.add_mul, Nat.one_mul]
    rw [e]
    generalize a.epoch * a.limit = m at h1 ⊢
    constructor <;> omega

theorem sendN_inv : ∀ (n : Nat) (a : PChacha20Poly13059Acc),
    a.total = a.epoch * a.limit + a.sent → 0 < a.limit → a.sent < a.limit →
    (PChacha20Poly13059SendN n a).limit = a.limit ∧
    (PChacha20Poly13059SendN n a).total = (PChacha20Poly13059SendN n a).epoch * a.limit + (PChacha20Poly13059SendN n a).sent
  | 0, a, h1, _, _ => ⟨rfl, h1⟩
  | n + 1, a, h1, h2, h3 => by
    have hl := send_limit a
    have ⟨i1, i2⟩ := send_inv a h1 h2 h3
    have ih := sendN_inv n (PChacha20Poly13059Send a)
      (by rw [hl]; exact i1) (by rw [hl]; exact h2) (by rw [hl]; exact i2)
    simp only [PChacha20Poly13059SendN]
    rw [hl] at ih
    exact ih

theorem solution : Statement := by
  intro n a h1 h2 h3
  exact (sendN_inv n a h1 h2 h3).2
