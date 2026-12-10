-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1554)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro a b
  unfold PKmEnvelopeAead5Mask
  rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
