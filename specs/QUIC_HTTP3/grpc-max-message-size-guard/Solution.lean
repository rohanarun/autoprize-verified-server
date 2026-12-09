-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #813)

import Spec
open Autoprize

theorem checkMsgSize_ok_iff (m len : Nat) :
    checkMsgSize m len = Except.ok len ↔ len <= m := by
  unfold checkMsgSize
  by_cases h : len ≤ m <;> simp [h] <;> omega

theorem checkMsgSize_error_iff (m len : Nat) :
    checkMsgSize m len = Except.error 8 ↔ m < len := by
  unfold checkMsgSize resourceExhaustedCode
  by_cases h : len ≤ m <;> simp [h] <;> omega

theorem checkMsgSize_mono (m1 m2 len : Nat) (hm : m1 <= m2)
    (h : checkMsgSize m1 len = Except.ok len) :
    checkMsgSize m2 len = Except.ok len := by
  rw [checkMsgSize_ok_iff] at h ⊢
  omega

theorem solution : Statement :=
  ⟨checkMsgSize_ok_iff, checkMsgSize_error_iff, checkMsgSize_mono⟩
