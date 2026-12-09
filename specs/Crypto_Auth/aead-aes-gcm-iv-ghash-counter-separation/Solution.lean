-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #595)

import Spec
open Autoprize

theorem pow32_eq : (2 : Nat) ^ 32 = 4294967296 := by decide

theorem blocks_bound (n i : Nat) (hn : n ≤ maxGcmBytes) (hi : i < gcmBlocks n) :
    i < 4294967294 := by
  unfold maxGcmBytes at hn
  unfold gcmBlocks at hi
  rw [pow32_eq] at hn
  omega

theorem counter_eq (i : Nat) (h : i < 4294967294) : gctrCounter i = 2 + i := by
  unfold gctrCounter
  rw [pow32_eq]
  exact Nat.mod_eq_of_lt (by omega)

theorem counter_ne_one (i : Nat) (h : i < 4294967294) : gctrCounter i ≠ 1 := by
  rw [counter_eq i h]
  omega

theorem counter_ne_zero (i : Nat) (h : i < 4294967294) : gctrCounter i ≠ 0 := by
  rw [counter_eq i h]
  omega

theorem solution : Statement := by
  intro n i hn hi
  have h1 : i < 4294967294 := blocks_bound n i hn hi
  exact ⟨counter_eq i h1, counter_ne_one i h1, counter_ne_zero i h1⟩
