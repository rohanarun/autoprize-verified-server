-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1269)

import Spec
open Autoprize

theorem plainLen_some_le (w p : Nat) (h : PAes256GcmSiv4PlainLen w = some p) : 16 ≤ w ∧ w - 16 = p := by
  unfold PAes256GcmSiv4PlainLen at h
  by_cases hw : w ≥ 16
  · rw [if_pos hw] at h
    injection h with h
    exact ⟨hw, h⟩
  · rw [if_neg hw] at h
    exact absurd h (by simp)

theorem solution : Statement := by
  intro w p h
  have ⟨h1, h2⟩ := plainLen_some_le w p h
  constructor
  · omega
  · exact h1
