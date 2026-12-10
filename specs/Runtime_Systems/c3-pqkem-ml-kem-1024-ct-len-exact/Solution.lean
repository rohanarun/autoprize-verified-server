-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1842)

import Spec
open Autoprize

theorem ctLen_mono_u (u1 u2 v : Nat) (h : u1 ≤ u2) :
    PMlKem10249CtLen u1 v ≤ PMlKem10249CtLen u2 v := by
  unfold PMlKem10249CtLen
  omega

theorem solution : Statement := by
  intro u1 u2 v h
  exact ctLen_mono_u u1 u2 v h
