-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2130)

import Spec
open Autoprize

theorem safeShift_le_64 (sh : Nat) : PDtls13NatRebinding9SafeShift sh ≤ 64 := by
  unfold PDtls13NatRebinding9SafeShift
  exact Nat.min_le_right sh 64

theorem safeShift_le_self (sh : Nat) : PDtls13NatRebinding9SafeShift sh ≤ sh := by
  unfold PDtls13NatRebinding9SafeShift
  exact Nat.min_le_left sh 64

theorem solution : Statement := by
  intro sh
  exact ⟨safeShift_le_64 sh, safeShift_le_self sh⟩
