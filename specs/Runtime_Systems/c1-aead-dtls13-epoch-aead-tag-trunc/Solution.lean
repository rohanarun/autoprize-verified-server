-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1294)

import Spec
open Autoprize

theorem plainLen_some_le (w p : Nat) (h : PDtls13EpochAead4PlainLen w = some p) : 16 ≤ w := by
  unfold PDtls13EpochAead4PlainLen at h
  by_cases hw : w ≥ 16
  · exact hw
  · simp [hw] at h

theorem plainLen_some_eq (w p : Nat) (h : PDtls13EpochAead4PlainLen w = some p) : p = w - 16 := by
  unfold PDtls13EpochAead4PlainLen at h
  by_cases hw : w ≥ 16
  · simp [hw] at h
    omega
  · simp [hw] at h

theorem solution : Statement := by
  intro w p h
  have h1 := plainLen_some_le w p h
  have h2 := plainLen_some_eq w p h
  constructor
  · omega
  · exact h1
