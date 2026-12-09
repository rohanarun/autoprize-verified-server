-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1117)

import Spec
open Autoprize

theorem comp_lt (d x : Nat) : compressD d x < 2 ^ d :=
  Nat.mod_lt _ (Nat.two_pow_pos d)

theorem dec_lt (d y : Nat) (hd : validD d) (hy : y < 2 ^ d) : decompressD d y < qVal := by
  rcases hd with rfl | rfl | rfl | rfl | rfl <;>
    simp only [decompressD, qVal, Nat.reducePow, Nat.reduceMul] at hy ⊢ <;> omega

theorem solution : Autoprize.Statement := by
  intro d x hd
  exact ⟨comp_lt d x, dec_lt d _ hd (comp_lt d x)⟩
