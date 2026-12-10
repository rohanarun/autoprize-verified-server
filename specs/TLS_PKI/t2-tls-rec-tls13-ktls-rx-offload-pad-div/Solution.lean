-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2039)

import Spec
open Autoprize

theorem padded_mod (n : Nat) : ((n + 64 - 1) / 64) * 64 % 64 = 0 := by
  first
  | exact Nat.mul_mod_left _ _
  | omega
  | simp [Nat.mul_mod_left]

theorem solution : Statement := by
  intro n
  unfold PTls13KtlsRxOffload3Padded
  exact padded_mod n
