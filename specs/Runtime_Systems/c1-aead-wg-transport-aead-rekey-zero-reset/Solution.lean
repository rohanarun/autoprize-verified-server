-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1525)

import Spec
open Autoprize

theorem wg9_send_limit (a : PWgTransportAead9Acc) :
    (PWgTransportAead9Send a).limit = a.limit := by
  unfold PWgTransportAead9Send
  split <;> rfl

theorem wg9_send_inv (a : PWgTransportAead9Acc) (L : Nat) (hL : a.limit = L)
    (h1 : a.total = a.epoch * L + a.sent) (h3 : a.sent < L) :
    (PWgTransportAead9Send a).total = (PWgTransportAead9Send a).epoch * L + (PWgTransportAead9Send a).sent ∧
    (PWgTransportAead9Send a).sent < L := by
  subst hL
  unfold PWgTransportAead9Send
  split
  · constructor <;> (try simp only [Nat.add_mul, Nat.one_mul]) <;> omega
  · constructor <;> (try simp only [Nat.add_mul, Nat.one_mul]) <;> omega

theorem wg9_sendN_inv (n : Nat) (L : Nat) : ∀ a : PWgTransportAead9Acc,
    a.limit = L → a.total = a.epoch * L + a.sent → a.sent < L →
    (PWgTransportAead9SendN n a).total = (PWgTransportAead9SendN n a).epoch * L + (PWgTransportAead9SendN n a).sent := by
  induction n with
  | zero => intro a _ h1 _; exact h1
  | succ n ih =>
    intro a hL h1 h3
    have hs := wg9_send_inv a L hL h1 h3
    exact ih (PWgTransportAead9Send a) ((wg9_send_limit a).trans hL) hs.1 hs.2

theorem solution : Statement := by
  intro n a h1 _ h3
  exact wg9_sendN_inv n a.limit a rfl h1 h3
