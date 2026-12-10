-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2107)

import Spec
open Autoprize

theorem not_lt_one_of_ge (w : Nat) (hw : 4 ≤ w) : ¬ (w < 4) := by
  omega

theorem solution : Statement := by
  intro w hw
  unfold PTls13AlertFlood8AlertOk
  exact decide_eq_false (not_lt_one_of_ge w hw)
