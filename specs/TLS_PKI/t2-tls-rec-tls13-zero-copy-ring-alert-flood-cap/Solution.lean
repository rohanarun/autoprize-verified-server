-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2029)

import Spec
open Autoprize

theorem alert_ok_false_of_ge (w : Nat) (h : 128 ≤ w) : PTls13ZeroCopyRing8AlertOk w = false := by
  unfold PTls13ZeroCopyRing8AlertOk
  first
    | exact decide_eq_false (by omega)
    | (simp; omega)
    | grind

theorem solution : Statement := by
  intro w h
  exact alert_ok_false_of_ge w h
