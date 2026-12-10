-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1743)

import Spec
open Autoprize

theorem ctLen_mono (u1 u2 v : Nat) (h : u1 ≤ u2) :
    PMlKem7689CtLen u1 v ≤ PMlKem7689CtLen u2 v := by
  unfold PMlKem7689CtLen
  omega

theorem solution : Statement := by
  unfold Statement
  intro u1 u2 v h
  exact ctLen_mono u1 u2 v h
