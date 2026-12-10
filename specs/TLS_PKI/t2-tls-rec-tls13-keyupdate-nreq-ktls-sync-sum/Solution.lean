-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1942)

import Spec
open Autoprize

theorem flush_take_le (a b : Nat) : min a b ≤ a := Nat.min_le_left a b

theorem flush_conserve (s a b : Nat) : s + min a b + (a - min a b) = s + a := by
  have h := flush_take_le a b
  omega

theorem solution : Statement := by
  intro p k
  show p.sent + min p.pending k + (p.pending - min p.pending k) = p.sent + p.pending
  exact flush_conserve p.sent p.pending k
