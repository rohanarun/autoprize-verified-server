-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1256)

import Spec
open Autoprize

theorem apply_of_can (used chunk cap : Nat) (hc : used + chunk ≤ cap) :
    PDeoxysIi2567Apply used chunk cap = used + chunk := by
  unfold PDeoxysIi2567Apply PDeoxysIi2567CanEncrypt
  simp [hc]

theorem apply_of_not_can (used chunk cap : Nat) (hc : ¬ used + chunk ≤ cap) :
    PDeoxysIi2567Apply used chunk cap = used := by
  unfold PDeoxysIi2567Apply PDeoxysIi2567CanEncrypt
  simp [hc]

theorem solution : Statement := by
  intro used chunk cap h
  by_cases hc : used + chunk ≤ cap
  · rw [apply_of_can used chunk cap hc]
    omega
  · rw [apply_of_not_can used chunk cap hc]
    omega
