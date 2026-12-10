-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1793)

import Spec
open Autoprize

theorem ctLen_mono (u1 u2 v : Nat) (h : u1 ≤ u2) :
    PHpkePqCombiner9CtLen u1 v ≤ PHpkePqCombiner9CtLen u2 v := by
  unfold PHpkePqCombiner9CtLen
  omega

theorem solution : Statement := by
  intro u1 u2 v h
  exact ctLen_mono u1 u2 v h
