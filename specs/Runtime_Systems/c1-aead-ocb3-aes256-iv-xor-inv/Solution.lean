-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1557)

import Spec
open Autoprize

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement
  intro a b
  unfold POcb3Aes2565Mask
  rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
