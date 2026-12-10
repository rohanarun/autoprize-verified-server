-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1412)

import Spec
open Autoprize

theorem send_limit (a : PAes128Gcm9Acc) : (PAes128Gcm9Send a).limit = a.limit := by
  unfold PAes128Gcm9Send
  split <;> rfl

theorem sendN_limit (n : Nat) (a : PAes128Gcm9Acc) :
    (PAes128Gcm9SendN n a).limit = a.limit := by
  induction n generalizing a with
  | zero => rfl
  | succ n ih =>
    show (PAes128Gcm9SendN n (PAes128Gcm9Send a)).limit = a.limit
    rw [ih, send_limit]

theorem send_inv (a : PAes128Gcm9Acc)
    (h1 : a.total = a.epoch * a.limit + a.sent) (h2 : a.sent < a.limit) :
    (PAes128Gcm9Send a).total
        = (PAes128Gcm9Send a).epoch * (PAes128Gcm9Send a).limit + (PAes128Gcm9Send a).sent
    ∧ (PAes128Gcm9Send a).sent < (PAes128Gcm9Send a).limit := by
  unfold PAes128Gcm9Send
  split
  · constructor <;> (try dsimp only) <;> (try simp only [Nat.add_mul, Nat.one_mul]) <;> omega
  · constructor <;> (try dsimp only) <;> (try simp only [Nat.add_mul, Nat.one_mul]) <;> omega

theorem sendN_inv (n : Nat) (a : PAes128Gcm9Acc)
    (h1 : a.total = a.epoch * a.limit + a.sent) (h2 : a.sent < a.limit) :
    (PAes128Gcm9SendN n a).total
      = (PAes128Gcm9SendN n a).epoch * (PAes128Gcm9SendN n a).limit + (PAes128Gcm9SendN n a).sent := by
  induction n generalizing a with
  | zero => exact h1
  | succ n ih =>
    have h := send_inv a h1 h2
    exact ih (PAes128Gcm9Send a) h.1 h.2

theorem solution : Statement := by
  intro n a h1 _ h3
  have h := sendN_inv n a h1 h3
  rw [sendN_limit] at h
  exact h
