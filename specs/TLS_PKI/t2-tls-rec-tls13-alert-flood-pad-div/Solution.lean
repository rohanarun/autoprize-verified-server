-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2111)

import Spec
open Autoprize

theorem padded_mod_four (n : Nat) : ((n + 4 - 1) / 4) * 4 % 4 = 0 := by
  first
  | exact Nat.mul_mod_left _ _
  | omega
  | simp

theorem solution : Statement := by
  intro n
  unfold PTls13AlertFlood3Padded
  exact padded_mod_four n
