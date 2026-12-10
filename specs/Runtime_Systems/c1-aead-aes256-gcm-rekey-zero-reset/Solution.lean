-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1448)

import Spec
open Autoprize

theorem send_limit (a : PAes256Gcm9Acc) : (PAes256Gcm9Send a).limit = a.limit := by
  unfold PAes256Gcm9Send
  split <;> rfl

theorem succ_mul_limit (e l : Nat) : (e + 1) * l = e * l + l := by
  rw [Nat.add_mul, Nat.one_mul]

theorem send_inv (a : PAes256Gcm9Acc)
    (h1 : a.total = a.epoch * a.limit + a.sent) (h3 : a.sent < a.limit) :
    (PAes256Gcm9Send a).total = (PAes256Gcm9Send a).epoch * a.limit + (PAes256Gcm9Send a).sent ∧
    (PAes256Gcm9Send a).sent < a.limit := by
  have hm := succ_mul_limit a.epoch a.limit
  unfold PAes256Gcm9Send
  split
  · dsimp only
    constructor <;> omega
  · dsimp only
    constructor <;> omega

theorem sendN_inv (n : Nat) : ∀ a : PAes256Gcm9Acc,
    a.total = a.epoch * a.limit + a.sent → a.sent < a.limit →
    (PAes256Gcm9SendN n a).limit = a.limit ∧
    (PAes256Gcm9SendN n a).total = (PAes256Gcm9SendN n a).epoch * a.limit + (PAes256Gcm9SendN n a).sent ∧
    (PAes256Gcm9SendN n a).sent < a.limit := by
  induction n with
  | zero => intro a h1 h3; exact ⟨rfl, h1, h3⟩
  | succ k ih =>
    intro a h1 h3
    have hl := send_limit a
    have hs := send_inv a h1 h3
    have h1' : (PAes256Gcm9Send a).total =
        (PAes256Gcm9Send a).epoch * (PAes256Gcm9Send a).limit + (PAes256Gcm9Send a).sent := by
      rw [hl]; exact hs.1
    have h3' : (PAes256Gcm9Send a).sent < (PAes256Gcm9Send a).limit := by
      rw [hl]; exact hs.2
    have h := ih (PAes256Gcm9Send a) h1' h3'
    rw [hl] at h
    exact h

theorem solution : Statement := by
  intro n a h1 _ h3
  exact (sendN_inv n a h1 h3).2.1
