-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1486)

import Spec
open Autoprize

theorem encode_false (k : PSshChachaAead6KeyId) (h : k.isServer = false) :
    PSshChachaAead6Encode k = k.seq * 2 := by
  simp [PSshChachaAead6Encode, h]

theorem encode_true (k : PSshChachaAead6KeyId) (h : k.isServer = true) :
    PSshChachaAead6Encode k = k.seq * 2 + 1 := by
  simp [PSshChachaAead6Encode, h]

theorem solution : Statement := by
  intro k1 k2 h
  cases h1 : k1.isServer <;> cases h2 : k2.isServer
  · exact absurd (h1.trans h2.symm) h
  · rw [encode_false k1 h1, encode_true k2 h2]; omega
  · rw [encode_true k1 h1, encode_false k2 h2]; omega
  · exact absurd (h1.trans h2.symm) h
