-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1560)

import Spec
open Autoprize

theorem send_inv (a : PQuicInitialAead9Acc) (L : Nat) (hl : a.limit = L)
    (h : a.total = a.epoch * L + a.sent) (hs : a.sent < L) :
    (PQuicInitialAead9Send a).limit = L ∧
    (PQuicInitialAead9Send a).total =
      (PQuicInitialAead9Send a).epoch * L + (PQuicInitialAead9Send a).sent ∧
    (PQuicInitialAead9Send a).sent < L := by
  unfold PQuicInitialAead9Send
  by_cases hc : a.sent + 1 < a.limit
  · rw [if_pos hc]
    refine ⟨hl, ?_, ?_⟩
    · show a.total + 1 = a.epoch * L + (a.sent + 1)
      rw [h]
      omega
    · show a.sent + 1 < L
      omega
  · rw [if_neg hc]
    refine ⟨hl, ?_, ?_⟩
    · show a.total + 1 = (a.epoch + 1) * L + 0
      have hk : a.sent + 1 = L := by omega
      rw [h, Nat.add_mul, Nat.one_mul]
      omega
    · show 0 < L
      omega

theorem sendN_inv (L : Nat) : ∀ (n : Nat) (a : PQuicInitialAead9Acc),
    a.limit = L → a.total = a.epoch * L + a.sent → a.sent < L →
    (PQuicInitialAead9SendN n a).total =
      (PQuicInitialAead9SendN n a).epoch * L + (PQuicInitialAead9SendN n a).sent
  | 0, a, _, h, _ => by
      show a.total = a.epoch * L + a.sent
      exact h
  | n + 1, a, hl, h, hs => by
      obtain ⟨h1, h2, h3⟩ := send_inv a L hl h hs
      show (PQuicInitialAead9SendN n (PQuicInitialAead9Send a)).total =
        (PQuicInitialAead9SendN n (PQuicInitialAead9Send a)).epoch * L +
          (PQuicInitialAead9SendN n (PQuicInitialAead9Send a)).sent
      exact sendN_inv L n (PQuicInitialAead9Send a) h1 h2 h3

theorem solution : Statement := by
  intro n a h _ hs
  exact sendN_inv a.limit n a rfl h hs
