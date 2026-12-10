-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1355)

import Spec
open Autoprize

theorem apply_le_cap (used chunk cap : Nat) (h : used ≤ cap) :
    PAes128Gcm7Apply used chunk cap ≤ cap := by
  unfold PAes128Gcm7Apply PAes128Gcm7CanEncrypt
  by_cases hc : used + chunk ≤ cap
  · simp [hc]
  · simp [hc, h]

theorem used_le_apply (used chunk cap : Nat) :
    used ≤ PAes128Gcm7Apply used chunk cap := by
  unfold PAes128Gcm7Apply PAes128Gcm7CanEncrypt
  by_cases hc : used + chunk ≤ cap
  · simp [hc]
  · simp [hc]

theorem solution : Statement := by
  intro used chunk cap h
  exact ⟨apply_le_cap used chunk cap h, used_le_apply used chunk cap⟩
