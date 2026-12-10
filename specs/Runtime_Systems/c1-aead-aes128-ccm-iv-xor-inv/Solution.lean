-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1242)

import Spec
open Autoprize

theorem mask_inv (iv seq : Nat) : iv ^^^ (iv ^^^ seq) = seq := by
  rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]

theorem solution : Statement := by
  intro iv seq
  unfold PAes128Ccm5Mask
  exact mask_inv iv seq
