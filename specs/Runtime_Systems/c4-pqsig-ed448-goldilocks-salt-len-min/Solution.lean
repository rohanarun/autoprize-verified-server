-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1705)

import Spec
open Autoprize

theorem checkSalt_iff (n : Nat) : PEd448Goldilocks9CheckSalt n = true ↔ 57 ≤ n := by
  unfold PEd448Goldilocks9CheckSalt
  exact ⟨of_decide_eq_true, decide_eq_true⟩

theorem solution : Statement := by
  intro s1 s2 h1 h2
  have h : 57 ≤ s1 := (checkSalt_iff s1).mp h1
  exact (checkSalt_iff s2).mpr (Nat.le_trans h h2)
