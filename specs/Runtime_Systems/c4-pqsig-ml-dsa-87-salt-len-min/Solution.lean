-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1933)

import Spec
open Autoprize

theorem checkSalt_iff (n : Nat) : PMlDsa879CheckSalt n = true ↔ 8 ≤ n := by
  unfold PMlDsa879CheckSalt
  exact decide_eq_true_iff

theorem solution : Statement := by
  intro s1 s2 h1 h2
  exact (checkSalt_iff s2).mpr (Nat.le_trans ((checkSalt_iff s1).mp h1) h2)
