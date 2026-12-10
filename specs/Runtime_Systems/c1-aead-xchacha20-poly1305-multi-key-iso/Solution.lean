-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1507)

import Spec
open Autoprize

theorem encode_false (k : PXchacha20Poly13056KeyId) (h : k.isServer = false) :
    PXchacha20Poly13056Encode k = k.seq * 2 := by
  simp [PXchacha20Poly13056Encode, h]

theorem encode_true (k : PXchacha20Poly13056KeyId) (h : k.isServer = true) :
    PXchacha20Poly13056Encode k = k.seq * 2 + 1 := by
  simp [PXchacha20Poly13056Encode, h]

theorem solution : Statement := by
  intro k1 k2 h
  cases h1 : k1.isServer <;> cases h2 : k2.isServer
  · first
      | exact absurd (h1.trans h2.symm) h
      | simp_all
  · rw [encode_false k1 h1, encode_true k2 h2]; omega
  · rw [encode_true k1 h1, encode_false k2 h2]; omega
  · first
      | exact absurd (h1.trans h2.symm) h
      | simp_all
