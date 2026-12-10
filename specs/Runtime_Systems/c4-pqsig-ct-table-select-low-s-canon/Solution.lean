-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1799)

import Spec
open Autoprize

theorem lowS_bound (s order : Nat) (h : s ≤ order) :
    2 * PCtTableSelect3LowS s order ≤ order := by
  unfold PCtTableSelect3LowS
  split <;> omega

theorem solution : Statement := by
  intro s order h
  exact lowS_bound s order h
