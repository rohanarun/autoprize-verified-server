-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #539)

import Spec
open Autoprize

/-! Proof for autoprize challenge `crypto-x25519-clamping-idempotence`.
  Each clamp is checked over all 256 byte values by kernel `decide` (no native code). -/

theorem clampLow_idem : ∀ b : UInt8, clampLow (clampLow b) = clampLow b := by decide
theorem clampHigh_idem : ∀ b : UInt8, clampHigh (clampHigh b) = clampHigh b := by decide

theorem solution : Statement := fun b0 b31 => ⟨clampLow_idem b0, clampHigh_idem b31⟩
