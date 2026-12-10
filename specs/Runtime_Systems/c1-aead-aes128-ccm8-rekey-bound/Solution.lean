-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1270)

import Spec
open Autoprize

theorem step_sent_lt (c : PAes128Ccm81Ctx) (hpos : 0 < c.maxMsgs) :
    (PAes128Ccm81Step c).sent < (PAes128Ccm81Step c).maxMsgs := by
  unfold PAes128Ccm81Step
  by_cases h : c.sent + 1 < c.maxMsgs
  · rw [if_pos h]
    exact h
  · rw [if_neg h]
    exact hpos

theorem step_epoch_mono (c : PAes128Ccm81Ctx) :
    c.epoch ≤ (PAes128Ccm81Step c).epoch := by
  unfold PAes128Ccm81Step
  by_cases h : c.sent + 1 < c.maxMsgs
  · rw [if_pos h]
    exact Nat.le_refl _
  · rw [if_neg h]
    exact Nat.le_succ _

theorem solution : Statement := by
  intro c hpos _hlt
  exact ⟨step_sent_lt c hpos, step_epoch_mono c⟩
