-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #812)

import Spec
open Autoprize

theorem step_inv {s t : DeadlineState} (h : HopDeadlineStep s t) :
    t.rootBudget = s.rootBudget ∧
    t.totalElapsed + t.remBudget ≤ s.totalElapsed + s.remBudget := by
  cases h with
  | forwardHop lat cap ht =>
    refine ⟨rfl, ?_⟩
    show s.totalElapsed + lat + min (s.remBudget - lat) cap ≤ s.totalElapsed + s.remBudget
    omega

theorem reach_inv {s t : DeadlineState} (h : HopDeadlineReach s t) :
    t.rootBudget = s.rootBudget ∧
    t.totalElapsed + t.remBudget ≤ s.totalElapsed + s.remBudget := by
  induction h with
  | refl s => exact ⟨rfl, Nat.le_refl _⟩
  | step hs _ ih =>
    obtain ⟨a1, a2⟩ := step_inv hs
    obtain ⟨b1, b2⟩ := ih
    exact ⟨by omega, by omega⟩

theorem solution : Statement := by
  intro root s h
  obtain ⟨_, h2⟩ := reach_inv h
  have h2' : s.totalElapsed + s.remBudget ≤ 0 + root := h2
  exact ⟨by omega, by omega⟩
