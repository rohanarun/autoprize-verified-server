-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #832)

import Spec
open Autoprize

theorem blk_le (a c b : Nat) (h : a + 1 ≤ c) : a * b + b ≤ c * b := by
  have h2 : (a + 1) * b ≤ c * b := Nat.mul_le_mul h (Nat.le_refl b)
  rw [Nat.add_mul, Nat.one_mul] at h2
  exact h2

theorem solution : Statement := by
  constructor
  · intro bp b s1 s2 p _ h1 h2
    unfold inSubBlock at h1 h2
    rw [Nat.add_mul, Nat.one_mul] at h1 h2
    rcases Nat.lt_trichotomy s1 s2 with h | h | h
    · have := blk_le s1 s2 b (Nat.succ_le_of_lt h)
      omega
    · exact h
    · have := blk_le s2 s1 b (Nat.succ_le_of_lt h)
      omega
  · intro bp b n s p hs h1
    unfold inSubBlock at h1
    rw [Nat.add_mul, Nat.one_mul] at h1
    have := blk_le s n b (Nat.succ_le_of_lt hs)
    omega
