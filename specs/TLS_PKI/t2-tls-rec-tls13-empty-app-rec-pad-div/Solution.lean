-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2105)

import Spec
open Autoprize

theorem padded_mod_one (n : Nat) : PTls13EmptyAppRec3Padded n % 1 = 0 :=
  Nat.mod_one _

theorem solution : Statement := by
  intro n
  exact padded_mod_one n
