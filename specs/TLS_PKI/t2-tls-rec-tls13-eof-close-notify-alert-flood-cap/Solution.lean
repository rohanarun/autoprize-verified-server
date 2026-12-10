-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1930)

import Spec
open Autoprize

theorem not_lt_one_of_one_le (w : Nat) (hw : 1 ≤ w) : ¬ (w < 1) := by
  omega

theorem solution : Statement := by
  intro w hw
  unfold PTls13EofCloseNotify8AlertOk
  exact decide_eq_false (not_lt_one_of_one_le w hw)
