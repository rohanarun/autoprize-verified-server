-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1291)

import Spec
open Autoprize

theorem mask_involution (iv seq : Nat) : iv ^^^ (iv ^^^ seq) = seq := by
  first
  | rw [← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
  | (apply Nat.eq_of_testBit_eq; intro i; simp [Nat.testBit_xor])
  | grind

theorem solution : Statement := by
  intro iv seq
  unfold PDtls13EpochAead5Mask
  exact mask_involution iv seq
