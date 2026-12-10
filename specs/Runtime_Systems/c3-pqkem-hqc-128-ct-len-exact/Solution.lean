-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1585)

import Spec
open Autoprize

theorem ctLen_mono (u1 u2 v : Nat) (h : u1 ≤ u2) :
    PHqc1289CtLen u1 v ≤ PHqc1289CtLen u2 v := by
  unfold PHqc1289CtLen
  omega

theorem solution : Statement := by
  unfold Statement
  intro u1 u2 v h
  exact ctLen_mono u1 u2 v h
