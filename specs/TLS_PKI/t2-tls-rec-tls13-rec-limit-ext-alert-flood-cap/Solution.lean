-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2067)

import Spec
open Autoprize

theorem alert_not_ok (w : Nat) (h : 64 ≤ w) : ¬ (w < 64) := by
  omega

theorem solution : Statement := by
  intro w h
  unfold PTls13RecLimitExt8AlertOk
  exact decide_eq_false (alert_not_ok w h)
