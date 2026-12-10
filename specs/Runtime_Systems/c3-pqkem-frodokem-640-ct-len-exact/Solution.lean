-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1854)

import Spec
open Autoprize

theorem ct_len_mono (u1 u2 v : Nat) (h : u1 ≤ u2) :
    PFrodokem6409CtLen u1 v ≤ PFrodokem6409CtLen u2 v := by
  unfold PFrodokem6409CtLen
  omega

theorem solution : Statement := by
  intro u1 u2 v h
  exact ct_len_mono u1 u2 v h
