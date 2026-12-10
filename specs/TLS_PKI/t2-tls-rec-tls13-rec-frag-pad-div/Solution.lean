-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2065)

import Spec
open Autoprize

theorem padded_mod (n : Nat) : ((n + 256 - 1) / 256) * 256 % 256 = 0 := by
  first
    | exact Nat.mul_mod_left _ _
    | omega
    | simp

theorem solution : Statement := by
  intro n
  unfold PTls13RecFrag3Padded
  exact padded_mod n
