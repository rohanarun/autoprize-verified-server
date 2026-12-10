-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1311)

import Spec
open Autoprize

theorem step_props (c : PAes128Gcm1Ctx) (hpos : 0 < c.maxMsgs) (_hlt : c.sent < c.maxMsgs) :
    (PAes128Gcm1Step c).sent < (PAes128Gcm1Step c).maxMsgs ∧ c.epoch ≤ (PAes128Gcm1Step c).epoch := by
  unfold PAes128Gcm1Step
  by_cases h : c.sent + 1 < c.maxMsgs
  · rw [if_pos h]
    exact ⟨h, Nat.le_refl _⟩
  · rw [if_neg h]
    exact ⟨hpos, Nat.le_succ _⟩

theorem solution : Statement := by
  intro c hpos hlt
  exact step_props c hpos hlt
