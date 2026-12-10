-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2063)

import Spec
open Autoprize

theorem lowS_le (s order : Nat) (h : s ≤ order) :
    2 * PXmssMtStateful3LowS s order ≤ order := by
  unfold PXmssMtStateful3LowS
  split <;> omega

theorem solution : Statement := by
  intro s order h
  exact lowS_le s order h
