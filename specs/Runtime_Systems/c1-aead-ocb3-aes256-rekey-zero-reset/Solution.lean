-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1450)

import Spec
open Autoprize

theorem send_inv (a : POcb3Aes2569Acc) (L : Nat) (h1 : a.limit = L)
    (h2 : a.total = a.epoch * L + a.sent) (h3 : a.sent < L) :
    (POcb3Aes2569Send a).limit = L ∧
    (POcb3Aes2569Send a).total = (POcb3Aes2569Send a).epoch * L + (POcb3Aes2569Send a).sent ∧
    (POcb3Aes2569Send a).sent < L := by
  subst h1
  unfold POcb3Aes2569Send
  by_cases h : a.sent + 1 < a.limit
  · rw [if_pos h]
    refine ⟨rfl, ?_, ?_⟩
    · show a.total + 1 = a.epoch * a.limit + (a.sent + 1)
      omega
    · show a.sent + 1 < a.limit
      exact h
  · rw [if_neg h]
    refine ⟨rfl, ?_, ?_⟩
    · show a.total + 1 = (a.epoch + 1) * a.limit + 0
      rw [Nat.add_mul, Nat.one_mul]
      omega
    · show 0 < a.limit
      omega

theorem sendN_inv (n : Nat) : ∀ (a : POcb3Aes2569Acc) (L : Nat), a.limit = L →
    a.total = a.epoch * L + a.sent → a.sent < L →
    (POcb3Aes2569SendN n a).limit = L ∧
    (POcb3Aes2569SendN n a).total = (POcb3Aes2569SendN n a).epoch * L + (POcb3Aes2569SendN n a).sent ∧
    (POcb3Aes2569SendN n a).sent < L := by
  induction n with
  | zero => intro a L h1 h2 h3; exact ⟨h1, h2, h3⟩
  | succ k ih =>
    intro a L h1 h2 h3
    obtain ⟨g1, g2, g3⟩ := send_inv a L h1 h2 h3
    exact ih (POcb3Aes2569Send a) L g1 g2 g3

theorem solution : Statement := by
  intro n a h1 _ h3
  exact (sendN_inv n a a.limit rfl h1 h3).2.1
