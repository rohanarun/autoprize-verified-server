-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1906)

import Spec
open Autoprize

theorem checkSalt_iff (n : Nat) : PMlDsa659CheckSalt n = true ↔ 6 ≤ n := by
  simp [PMlDsa659CheckSalt]

theorem solution : Statement := by
  intro s1 s2 h1 h2
  rw [checkSalt_iff] at h1
  rw [checkSalt_iff]
  omega
