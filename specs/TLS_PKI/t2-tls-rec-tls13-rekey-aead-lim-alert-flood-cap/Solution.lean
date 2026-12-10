-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2147)

import Spec
open Autoprize

theorem alert_not_ok (w : Nat) (h : 256 ≤ w) : PTls13RekeyAeadLim8AlertOk w = false := by
  simp only [PTls13RekeyAeadLim8AlertOk, decide_eq_false_iff_not]
  omega

theorem solution : Statement := by
  intro w h
  exact alert_not_ok w h
