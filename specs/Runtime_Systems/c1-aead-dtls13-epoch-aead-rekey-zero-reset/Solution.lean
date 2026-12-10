-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1465)

import Spec
open Autoprize

theorem send_inv (a : PDtls13EpochAead9Acc) (L : Nat) (hl : a.limit = L)
    (ht : a.total = a.epoch * L + a.sent) (hs : a.sent < L) (hL : 0 < L) :
    (PDtls13EpochAead9Send a).limit = L ∧
    (PDtls13EpochAead9Send a).total = (PDtls13EpochAead9Send a).epoch * L + (PDtls13EpochAead9Send a).sent ∧
    (PDtls13EpochAead9Send a).sent < L := by
  by_cases h : a.sent + 1 < a.limit
  · have e : PDtls13EpochAead9Send a = { a with sent := a.sent + 1, total := a.total + 1 } := by
      unfold PDtls13EpochAead9Send
      rw [if_pos h]
    rw [e]
    refine ⟨hl, ?_, ?_⟩
    · show a.total + 1 = a.epoch * L + (a.sent + 1)
      omega
    · show a.sent + 1 < L
      omega
  · have e : PDtls13EpochAead9Send a =
        { epoch := a.epoch + 1, sent := 0, total := a.total + 1, limit := a.limit } := by
      unfold PDtls13EpochAead9Send
      rw [if_neg h]
    rw [e]
    have hs1 : a.sent + 1 = L := by omega
    refine ⟨hl, ?_, ?_⟩
    · show a.total + 1 = (a.epoch + 1) * L + 0
      rw [Nat.add_mul, Nat.one_mul, ht]
      omega
    · show 0 < L
      exact hL

theorem sendN_inv (L : Nat) : ∀ (n : Nat) (a : PDtls13EpochAead9Acc),
    a.limit = L → a.total = a.epoch * L + a.sent → a.sent < L → 0 < L →
    (PDtls13EpochAead9SendN n a).limit = L ∧
    (PDtls13EpochAead9SendN n a).total = (PDtls13EpochAead9SendN n a).epoch * L + (PDtls13EpochAead9SendN n a).sent ∧
    (PDtls13EpochAead9SendN n a).sent < L
  | 0, a, h1, h2, h3, _ => ⟨h1, h2, h3⟩
  | n + 1, a, h1, h2, h3, h4 => by
    obtain ⟨b1, b2, b3⟩ := send_inv a L h1 h2 h3 h4
    have ih := sendN_inv L n (PDtls13EpochAead9Send a) b1 b2 b3 h4
    simp only [PDtls13EpochAead9SendN]
    exact ih

theorem solution : Statement := by
  intro n a ht hl hs
  exact (sendN_inv a.limit n a rfl ht hs hl).2.1
