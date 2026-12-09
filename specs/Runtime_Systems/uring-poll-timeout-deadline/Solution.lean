-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #613)

import Spec
open Autoprize

theorem timeout_le_maxWait (now maxWait nextDeadline : Nat) :
    computeTimeout now maxWait nextDeadline ≤ maxWait := by
  unfold computeTimeout
  first
    | exact Nat.min_le_left _ _
    | (unfold Nat.min; split <;> omega)
    | (simp only [Nat.min_def]; split <;> omega)
    | grind [Nat.min_def]

theorem timeout_le_gap (now maxWait nextDeadline : Nat) :
    computeTimeout now maxWait nextDeadline ≤ nextDeadline - now := by
  unfold computeTimeout
  first
    | exact Nat.min_le_right _ _
    | (unfold Nat.min; split <;> omega)
    | (simp only [Nat.min_def]; split <;> omega)
    | grind [Nat.min_def]

theorem solution : Statement := by
  intro now maxWait nextDeadline h
  have h1 := timeout_le_maxWait now maxWait nextDeadline
  have h2 := timeout_le_gap now maxWait nextDeadline
  constructor <;> omega
