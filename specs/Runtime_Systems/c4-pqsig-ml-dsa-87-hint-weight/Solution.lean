-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1995)

import Spec
open Autoprize

theorem add_le_left_of_le (a b : Nat) (h : a + b ≤ 8) : a ≤ 8 := by omega

theorem add_le_right_of_le (a b : Nat) (h : a + b ≤ 8) : b ≤ 8 := by omega

theorem solution : Statement := by
  intro a b h
  unfold PMlDsa876ValidHints at *
  have h' : a + b ≤ 8 := of_decide_eq_true h
  exact ⟨decide_eq_true (add_le_left_of_le a b h'), decide_eq_true (add_le_right_of_le a b h')⟩
