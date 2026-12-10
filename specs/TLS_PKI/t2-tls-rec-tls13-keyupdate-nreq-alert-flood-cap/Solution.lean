-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2109)

import Spec
open Autoprize

theorem alert_not_lt (w : Nat) (hw : 1 ≤ w) : ¬ (w < 1) := by
  omega

theorem solution : Statement := by
  intro w hw
  unfold PTls13KeyupdateNreq8AlertOk
  exact decide_eq_false (alert_not_lt w hw)
