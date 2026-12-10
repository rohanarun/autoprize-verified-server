-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1332)

import Spec
open Autoprize

theorem plainLen_some_ge (w p : Nat) (h : PDeoxysIi2564PlainLen w = some p) : 16 ≤ w := by
  unfold PDeoxysIi2564PlainLen at h
  by_cases hw : w ≥ 16
  · omega
  · simp [hw] at h

theorem plainLen_some_eq (w p : Nat) (h : PDeoxysIi2564PlainLen w = some p) : w - 16 = p := by
  unfold PDeoxysIi2564PlainLen at h
  by_cases hw : w ≥ 16
  · simp [hw] at h
    omega
  · simp [hw] at h

theorem solution : Statement := by
  intro w p h
  have h1 := plainLen_some_ge w p h
  have h2 := plainLen_some_eq w p h
  constructor
  · omega
  · exact h1
