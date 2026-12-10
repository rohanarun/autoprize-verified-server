-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1392)

import Spec
open Autoprize

theorem send_inv (L : Nat) (hL : 0 < L) (a : PAes128Ccm9Acc)
    (h1 : a.limit = L) (h2 : a.total = a.epoch * L + a.sent) (h3 : a.sent < L) :
    (PAes128Ccm9Send a).limit = L ∧
    (PAes128Ccm9Send a).total = (PAes128Ccm9Send a).epoch * L + (PAes128Ccm9Send a).sent ∧
    (PAes128Ccm9Send a).sent < L := by
  unfold PAes128Ccm9Send
  split
  · rename_i h
    show a.limit = L ∧ a.total + 1 = a.epoch * L + (a.sent + 1) ∧ a.sent + 1 < L
    omega
  · rename_i h
    show a.limit = L ∧ a.total + 1 = (a.epoch + 1) * L + 0 ∧ 0 < L
    rw [Nat.add_mul, Nat.one_mul]
    omega

theorem sendN_inv (L : Nat) (hL : 0 < L) : ∀ n : Nat, ∀ a : PAes128Ccm9Acc,
    a.limit = L → a.total = a.epoch * L + a.sent → a.sent < L →
    (PAes128Ccm9SendN n a).limit = L ∧
    (PAes128Ccm9SendN n a).total = (PAes128Ccm9SendN n a).epoch * L + (PAes128Ccm9SendN n a).sent ∧
    (PAes128Ccm9SendN n a).sent < L := by
  intro n
  induction n with
  | zero =>
    intro a h1 h2 h3
    simp only [PAes128Ccm9SendN]
    exact ⟨h1, h2, h3⟩
  | succ k ih =>
    intro a h1 h2 h3
    obtain ⟨s1, s2, s3⟩ := send_inv L hL a h1 h2 h3
    simp only [PAes128Ccm9SendN]
    exact ih _ s1 s2 s3

theorem solution : Statement := by
  intro n a h1 h2 h3
  exact (sendN_inv a.limit h2 n a rfl h1 h3).2.1
