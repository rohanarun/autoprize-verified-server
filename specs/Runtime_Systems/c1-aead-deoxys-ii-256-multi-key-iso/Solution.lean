-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1408)

import Spec
open Autoprize

theorem encode_false (k : PDeoxysIi2566KeyId) (h : k.isServer = false) :
    PDeoxysIi2566Encode k = k.seq * 2 := by
  simp [PDeoxysIi2566Encode, h]

theorem encode_true (k : PDeoxysIi2566KeyId) (h : k.isServer = true) :
    PDeoxysIi2566Encode k = k.seq * 2 + 1 := by
  simp [PDeoxysIi2566Encode, h]

theorem solution : Statement := by
  intro k1 k2 h heq
  cases h1 : k1.isServer <;> cases h2 : k2.isServer
  · simp_all
  · rw [encode_false k1 h1, encode_true k2 h2] at heq
    omega
  · rw [encode_true k1 h1, encode_false k2 h2] at heq
    omega
  · simp_all
