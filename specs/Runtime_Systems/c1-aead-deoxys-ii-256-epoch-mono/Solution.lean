-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1282)

import Spec
open Autoprize

theorem tick_epoch_le (c : PDeoxysIi2562Ctx) :
    c.epoch ≤ (PDeoxysIi2562Tick c).epoch := by
  unfold PDeoxysIi2562Tick
  split <;> simp

theorem run_epoch_le (n : Nat) :
    ∀ c : PDeoxysIi2562Ctx, c.epoch ≤ (PDeoxysIi2562Run n c).epoch := by
  induction n with
  | zero =>
    intro c
    exact Nat.le_refl _
  | succ k ih =>
    intro c
    exact Nat.le_trans (tick_epoch_le c) (ih (PDeoxysIi2562Tick c))

theorem solution : Statement := by
  intro n c
  exact run_epoch_le n c
