-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2077)

import Spec
open Autoprize

theorem valid_hints_iff (n : Nat) :
    PEd25519Zip2156ValidHints n = true ↔ n ≤ 32 := by
  simp [PEd25519Zip2156ValidHints]

theorem solution : Statement := by
  intro a b h
  rw [valid_hints_iff] at h
  refine ⟨?_, ?_⟩
  · rw [valid_hints_iff]
    omega
  · rw [valid_hints_iff]
    omega
