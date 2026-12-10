-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2093)

import Spec
open Autoprize

theorem time_window_rejects_expired (now nbf exp : Nat) (h : exp + 1 < now) :
    ¬ (nbf ≤ now + 1 ∧ now ≤ exp + 1) := by
  intro hc
  omega

theorem solution : Statement := by
  intro now nbf exp h
  unfold PX509CritExtUnknown8TimeOk
  exact decide_eq_false (time_window_rejects_expired now nbf exp h)
