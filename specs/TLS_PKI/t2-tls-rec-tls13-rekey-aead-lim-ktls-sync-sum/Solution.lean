-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2020)

import Spec
open Autoprize

theorem take_le (p : PTls13RekeyAeadLim9Pipe) (k : Nat) : min p.pending k ≤ p.pending :=
  Nat.min_le_left _ _

theorem solution : Statement := by
  intro p k
  have h : min p.pending k ≤ p.pending := take_le p k
  show p.sent + min p.pending k + (p.pending - min p.pending k) = p.sent + p.pending
  omega
