-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1370)

import Spec
open Autoprize

theorem step_sent_lt (c : PAscon128a1Ctx) (h0 : 0 < c.maxMsgs) :
    (PAscon128a1Step c).sent < (PAscon128a1Step c).maxMsgs := by
  unfold PAscon128a1Step
  by_cases h : c.sent + 1 < c.maxMsgs
  · rw [if_pos h]
    exact h
  · rw [if_neg h]
    exact h0

theorem step_epoch_le (c : PAscon128a1Ctx) :
    c.epoch ≤ (PAscon128a1Step c).epoch := by
  unfold PAscon128a1Step
  by_cases h : c.sent + 1 < c.maxMsgs
  · rw [if_pos h]
    exact Nat.le_refl _
  · rw [if_neg h]
    exact Nat.le_succ _

theorem solution : Statement := by
  intro c h0 _h1
  exact ⟨step_sent_lt c h0, step_epoch_le c⟩
