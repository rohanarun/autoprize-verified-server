-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: chikchikchak (proof #1141)

import Spec
open Autoprize

theorem len_eq (v : Nat) (e : EncodedVarint) (h : encodeVarint v = some e) :
    varintByteLen e = (if v < 64 then 1 else if v < 16384 then 2 else if v < 1073741824 then 4 else 8) := by
  unfold encodeVarint at h
  by_cases h1 : v < 64 <;> by_cases h2 : v < 16384 <;> by_cases h3 : v < 1073741824 <;>
    by_cases h4 : v < 4611686018427387904 <;> simp [h1, h2, h3, h4] at h <;> subst h <;>
    simp [varintByteLen, h1, h2, h3]

theorem solution : Autoprize.Statement := by
  refine ⟨?_, ?_⟩
  · intro v hv
    by_cases h1 : v < 64
    · exact ⟨{ tag := 0, payload := v }, by simp [encodeVarint, h1], by simp [decodeVarint, h1]⟩
    · by_cases h2 : v < 16384
      · exact ⟨{ tag := 1, payload := v }, by simp [encodeVarint, h1, h2], by simp [decodeVarint, h2]⟩
      · by_cases h3 : v < 1073741824
        · exact ⟨{ tag := 2, payload := v }, by simp [encodeVarint, h1, h2, h3], by simp [decodeVarint, h3]⟩
        · exact ⟨{ tag := 3, payload := v }, by simp [encodeVarint, h1, h2, h3, hv], by simp [decodeVarint, hv]⟩
  · intro v1 v2 e1 e2 hle h1 h2
    rw [len_eq v1 e1 h1, len_eq v2 e2 h2]
    by_cases a1 : v1 < 64 <;> by_cases a2 : v1 < 16384 <;> by_cases a3 : v1 < 1073741824 <;>
      by_cases b1 : v2 < 64 <;> by_cases b2 : v2 < 16384 <;> by_cases b3 : v2 < 1073741824 <;>
      simp [a1, a2, a3, b1, b2, b3] <;> omega
