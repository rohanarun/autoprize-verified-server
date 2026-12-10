-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1254)

import Spec
open Autoprize

theorem solution : Statement := by
  intro c h1 h2
  unfold PAes128Ccm1Step
  by_cases h : c.sent + 1 < c.maxMsgs
  · rw [if_pos h]
    exact ⟨h, Nat.le_refl _⟩
  · rw [if_neg h]
    exact ⟨h1, Nat.le_succ _⟩
