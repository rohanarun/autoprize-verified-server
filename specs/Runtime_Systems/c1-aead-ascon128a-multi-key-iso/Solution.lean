-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1466)

import Spec
open Autoprize

theorem encode_false (e q : Nat) :
    PAscon128a6Encode ⟨false, e, q⟩ = q * 2 := by
  simp [PAscon128a6Encode]

theorem encode_true (e q : Nat) :
    PAscon128a6Encode ⟨true, e, q⟩ = q * 2 + 1 := by
  simp [PAscon128a6Encode]

theorem solution : Statement := by
  intro k1 k2 h heq
  obtain ⟨s1, e1, q1⟩ := k1
  obtain ⟨s2, e2, q2⟩ := k2
  cases s1 <;> cases s2
  · exact h rfl
  · rw [encode_false, encode_true] at heq
    omega
  · rw [encode_true, encode_false] at heq
    omega
  · exact h rfl
