-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1485)

import Spec
open Autoprize

theorem encode_parity (k : PKmEnvelopeAead6KeyId) :
    PKmEnvelopeAead6Encode k % 2 = (if k.isServer then 1 else 0) := by
  obtain ⟨s, e, q⟩ := k
  unfold PKmEnvelopeAead6Encode
  cases s <;> first | (simp <;> omega) | omega | grind

theorem solution : Statement := by
  intro k1 k2 h heq
  have p1 := encode_parity k1
  have p2 := encode_parity k2
  rw [heq] at p1
  obtain ⟨s1, e1, q1⟩ := k1
  obtain ⟨s2, e2, q2⟩ := k2
  cases s1 <;> cases s2 <;> first | exact absurd rfl h | (simp_all <;> omega) | omega | grind
