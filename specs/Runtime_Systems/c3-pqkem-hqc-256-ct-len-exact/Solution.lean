-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1802)

import Spec
open Autoprize

theorem ctLen_mono (u1 u2 v : Nat) (h : u1 ≤ u2) :
    PHqc2569CtLen u1 v ≤ PHqc2569CtLen u2 v := by
  unfold PHqc2569CtLen
  omega

theorem solution : Statement := by
  unfold Statement
  intro u1 u2 v h
  exact ctLen_mono u1 u2 v h
