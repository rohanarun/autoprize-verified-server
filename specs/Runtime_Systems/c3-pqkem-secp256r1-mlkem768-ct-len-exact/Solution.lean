-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2071)

import Spec
open Autoprize

theorem ctLen_mono (u1 u2 v : Nat) (h : u1 ≤ u2) :
    PSecp256r1Mlkem7689CtLen u1 v ≤ PSecp256r1Mlkem7689CtLen u2 v := by
  unfold PSecp256r1Mlkem7689CtLen
  omega

theorem solution : Statement := by
  intro u1 u2 v h
  exact ctLen_mono u1 u2 v h
