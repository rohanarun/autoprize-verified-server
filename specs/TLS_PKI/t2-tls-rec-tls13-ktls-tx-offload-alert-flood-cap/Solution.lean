-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2121)

import Spec
open Autoprize

theorem alert_not_lt (w : Nat) (h : 64 ≤ w) : ¬ (w < 64) := by
  omega

theorem solution : Statement := by
  intro w h
  unfold PTls13KtlsTxOffload8AlertOk
  exact decide_eq_false (alert_not_lt w h)
