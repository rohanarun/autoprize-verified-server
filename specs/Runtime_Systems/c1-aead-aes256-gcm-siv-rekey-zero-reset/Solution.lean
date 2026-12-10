-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1430)

import Spec
open Autoprize

theorem send_limit (a : PAes256GcmSiv9Acc) :
    (PAes256GcmSiv9Send a).limit = a.limit := by
  unfold PAes256GcmSiv9Send
  split <;> rfl

theorem send_inv (a : PAes256GcmSiv9Acc)
    (h1 : a.total = a.epoch * a.limit + a.sent) (h2 : a.sent < a.limit) :
    (PAes256GcmSiv9Send a).total = (PAes256GcmSiv9Send a).epoch * a.limit + (PAes256GcmSiv9Send a).sent
      ∧ (PAes256GcmSiv9Send a).sent < a.limit := by
  unfold PAes256GcmSiv9Send
  split
  · dsimp only
    generalize a.epoch * a.limit = m at *
    omega
  · dsimp only
    simp only [Nat.add_mul, Nat.one_mul]
    generalize a.epoch * a.limit = m at *
    omega

theorem sendN_inv (n : Nat) : ∀ a : PAes256GcmSiv9Acc,
    a.total = a.epoch * a.limit + a.sent → a.sent < a.limit →
    (PAes256GcmSiv9SendN n a).total = (PAes256GcmSiv9SendN n a).epoch * a.limit + (PAes256GcmSiv9SendN n a).sent := by
  induction n with
  | zero => intro a h1 _; exact h1
  | succ k ih =>
    intro a h1 h2
    have hs := send_inv a h1 h2
    have hl := send_limit a
    have h := ih (PAes256GcmSiv9Send a) (by rw [hl]; exact hs.1) (by rw [hl]; exact hs.2)
    rw [hl] at h
    exact h

theorem solution : Statement := by
  intro n a h1 _ h3
  exact sendN_inv n a h1 h3
