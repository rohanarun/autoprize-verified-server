-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #551)

import Spec
open Autoprize

theorem max_bytes_val : maxPlaintextBytes = 274877906816 := by
  first | rfl | decide

theorem pow32_val : (2 : Nat) ^ 32 = 4294967296 := by
  first | rfl | decide

theorem block_index_bound (n i : Nat) (hn : n ≤ 274877906816) (hi : i < (n + 63) / 64) :
    i + 1 < 4294967296 := by
  omega

theorem solution : Statement := by
  intro n i hn hi
  have hn' : n ≤ 274877906816 := by
    rw [max_bytes_val] at hn
    exact hn
  have hi' : i < (n + 63) / 64 := hi
  have hb : i + 1 < 4294967296 := block_index_bound n i hn' hi'
  simp only [blockCounter, pow32_val]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> omega
