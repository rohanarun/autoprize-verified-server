-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #555)

import Spec
open Autoprize

theorem auth_mem (c : Nat) : c ∈ authCounters ↔ c = 0 ∨ c = 1 := by
  simp [authCounters]

theorem enc128_mem (c : Nat) : c ∈ encCounters .bits128 ↔ c = 2 ∨ c = 3 := by
  simp [encCounters]

theorem enc256_mem (c : Nat) :
    c ∈ encCounters .bits256 ↔ c = 2 ∨ c = 3 ∨ c = 4 ∨ c = 5 := by
  simp [encCounters]

theorem auth_len : authCounters.length = 2 := by
  simp [authCounters]

theorem enc_len (ks : GcmSivKeySize) : (encCounters ks).length ≥ 2 := by
  cases ks <;> simp [encCounters]

theorem solution : Statement := by
  intro ks c
  cases ks with
  | bits128 =>
    refine ⟨?_, ?_, auth_len, enc_len _⟩
    · intro h1 h2
      rw [auth_mem] at h1
      rw [enc128_mem] at h2
      omega
    · intro h1 h2
      rw [enc128_mem] at h1
      rw [auth_mem] at h2
      omega
  | bits256 =>
    refine ⟨?_, ?_, auth_len, enc_len _⟩
    · intro h1 h2
      rw [auth_mem] at h1
      rw [enc256_mem] at h2
      omega
    · intro h1 h2
      rw [enc256_mem] at h1
      rw [auth_mem] at h2
      omega
