-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2024)

import Spec
open Autoprize

theorem lowS_bound (s order : Nat) (h : s ≤ order) :
    2 * PRsaPss40963LowS s order ≤ order := by
  unfold PRsaPss40963LowS
  split <;> omega

theorem solution : Statement := by
  intro s order h
  exact lowS_bound s order h
