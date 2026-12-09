-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #816)

import Spec
open Autoprize

theorem buildGreaseEch_isOuter (m e : Nat) : (buildGreaseEch m e).isOuter = true := rfl

theorem buildGreaseEch_encLen (m e : Nat) : (buildGreaseEch m e).encLen = 32 := rfl

theorem buildGreaseEch_payloadLen (m e : Nat) : (buildGreaseEch m e).payloadLen = m + e := rfl

theorem buildGreaseEch_payload_ge (m e : Nat) : m ≤ (buildGreaseEch m e).payloadLen := by
  rw [buildGreaseEch_payloadLen]
  omega

theorem buildGreaseEch_valid (m e : Nat) : isValidOuterEchFrame m (buildGreaseEch m e) := by
  unfold isValidOuterEchFrame
  exact ⟨buildGreaseEch_isOuter m e, buildGreaseEch_encLen m e, buildGreaseEch_payload_ge m e⟩

theorem solution : Statement := by
  unfold Statement
  intro minPayloadLen extraPad
  exact ⟨buildGreaseEch_valid minPayloadLen extraPad, buildGreaseEch_payload_ge minPayloadLen extraPad⟩
