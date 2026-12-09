-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #837)

import Spec
open Autoprize

theorem step_inv {s t : RolloutState} (h : RolloutStep s t)
    (hs : s.canaryPct ≤ 100 ∧ (s.rolledBack = true → s.canaryPct = 0)) :
    t.canaryPct ≤ 100 ∧ (t.rolledBack = true → t.canaryPct = 0) := by
  cases h with
  | promoteStep hNotRb =>
    refine ⟨Nat.min_le_left _ _, ?_⟩
    intro hrb
    have h1 : s.rolledBack = true := hrb
    rw [hNotRb] at h1
    cases h1
  | abortRollback =>
    exact ⟨Nat.zero_le _, fun _ => rfl⟩

theorem reach_inv {s t : RolloutState} (h : RolloutReach s t) :
    (s.canaryPct ≤ 100 ∧ (s.rolledBack = true → s.canaryPct = 0)) →
    (t.canaryPct ≤ 100 ∧ (t.rolledBack = true → t.canaryPct = 0)) := by
  induction h with
  | refl s => exact id
  | step hst _ ih => exact fun h0 => ih (step_inv hst h0)

theorem solution : Statement := by
  intro stepSize s h
  apply reach_inv h
  refine ⟨Nat.zero_le _, ?_⟩
  intro hrb
  have h1 : false = true := hrb
  cases h1
