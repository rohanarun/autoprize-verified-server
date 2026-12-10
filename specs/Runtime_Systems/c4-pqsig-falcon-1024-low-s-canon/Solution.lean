-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1996)

import Spec
open Autoprize

theorem lowS_le (s order : Nat) (h : s ≤ order) :
    2 * PFalcon10243LowS s order ≤ order := by
  unfold PFalcon10243LowS
  split <;> omega

theorem solution : Statement := by
  intro s order h
  exact lowS_le s order h
