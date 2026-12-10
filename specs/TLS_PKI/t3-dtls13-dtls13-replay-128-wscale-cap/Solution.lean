-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2192)

import Spec
open Autoprize

theorem safeShift_le_128 (sh : Nat) : PDtls13Replay1289SafeShift sh ≤ 128 := by
  unfold PDtls13Replay1289SafeShift
  exact Nat.min_le_right sh 128

theorem safeShift_le_self (sh : Nat) : PDtls13Replay1289SafeShift sh ≤ sh := by
  unfold PDtls13Replay1289SafeShift
  exact Nat.min_le_left sh 128

theorem solution : Statement := by
  intro sh
  exact ⟨safeShift_le_128 sh, safeShift_le_self sh⟩
