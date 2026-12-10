-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1666)

import Spec
open Autoprize

theorem lowS_bound (s order : Nat) (h : s ≤ order) : 2 * PMlDsa873LowS s order ≤ order := by
  unfold PMlDsa873LowS
  by_cases h2 : 2 * s ≤ order
  · rw [if_pos h2]
    exact h2
  · rw [if_neg h2]
    omega

theorem solution : Statement := by
  intro s order h
  exact lowS_bound s order h
