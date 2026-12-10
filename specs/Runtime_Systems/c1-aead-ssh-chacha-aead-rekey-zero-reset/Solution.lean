-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1602)

import Spec
open Autoprize

theorem send_limit (a : PSshChachaAead9Acc) :
    (PSshChachaAead9Send a).limit = a.limit := by
  unfold PSshChachaAead9Send
  by_cases h : a.sent + 1 < a.limit
  · rw [if_pos h]
  · rw [if_neg h]

theorem send_inv (a : PSshChachaAead9Acc)
    (h1 : a.total = a.epoch * a.limit + a.sent) (h3 : a.sent < a.limit) :
    (PSshChachaAead9Send a).total = (PSshChachaAead9Send a).epoch * a.limit + (PSshChachaAead9Send a).sent ∧
    (PSshChachaAead9Send a).sent < a.limit := by
  unfold PSshChachaAead9Send
  by_cases h : a.sent + 1 < a.limit
  · rw [if_pos h]
    show a.total + 1 = a.epoch * a.limit + (a.sent + 1) ∧ a.sent + 1 < a.limit
    generalize a.epoch * a.limit = m at h1 ⊢
    omega
  · rw [if_neg h]
    show a.total + 1 = (a.epoch + 1) * a.limit + 0 ∧ 0 < a.limit
    rw [Nat.add_mul, Nat.one_mul]
    generalize a.epoch * a.limit = m at h1 ⊢
    omega

theorem sendN_inv (n : Nat) : ∀ a : PSshChachaAead9Acc,
    a.total = a.epoch * a.limit + a.sent → a.sent < a.limit →
    (PSshChachaAead9SendN n a).total = (PSshChachaAead9SendN n a).epoch * a.limit + (PSshChachaAead9SendN n a).sent := by
  induction n with
  | zero =>
    intro a h1 _
    exact h1
  | succ k ih =>
    intro a h1 h3
    have hs := send_inv a h1 h3
    have hl := send_limit a
    have e1 : (PSshChachaAead9Send a).total = (PSshChachaAead9Send a).epoch * (PSshChachaAead9Send a).limit + (PSshChachaAead9Send a).sent := by
      rw [hl]; exact hs.1
    have e3 : (PSshChachaAead9Send a).sent < (PSshChachaAead9Send a).limit := by
      rw [hl]; exact hs.2
    have key := ih (PSshChachaAead9Send a) e1 e3
    rw [hl] at key
    show (PSshChachaAead9SendN k (PSshChachaAead9Send a)).total = (PSshChachaAead9SendN k (PSshChachaAead9Send a)).epoch * a.limit + (PSshChachaAead9SendN k (PSshChachaAead9Send a)).sent
    exact key

theorem solution : Statement := by
  intro n a h1 _ h3
  exact sendN_inv n a h1 h3
