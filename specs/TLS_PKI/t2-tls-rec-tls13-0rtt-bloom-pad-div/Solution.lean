-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2075)

import Spec
open Autoprize

theorem padded_mod (n : Nat) : ((n + 32 - 1) / 32) * 32 % 32 = 0 := by
  omega

theorem solution : Statement := by
  intro n
  unfold PTls130rttBloom3Padded
  exact padded_mod n
