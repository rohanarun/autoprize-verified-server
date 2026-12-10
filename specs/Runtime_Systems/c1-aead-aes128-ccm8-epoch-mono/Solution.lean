-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1315)

import Spec
open Autoprize

theorem tick_epoch_mono (c : PAes128Ccm82Ctx) :
    c.epoch ≤ (PAes128Ccm82Tick c).epoch := by
  unfold PAes128Ccm82Tick
  split <;> (try simp) <;> omega

theorem run_epoch_mono (n : Nat) :
    ∀ c : PAes128Ccm82Ctx, c.epoch ≤ (PAes128Ccm82Run n c).epoch := by
  induction n with
  | zero =>
    intro c
    simp [PAes128Ccm82Run]
  | succ k ih =>
    intro c
    show c.epoch ≤ (PAes128Ccm82Run k (PAes128Ccm82Tick c)).epoch
    exact Nat.le_trans (tick_epoch_mono c) (ih (PAes128Ccm82Tick c))

theorem solution : Statement := by
  intro n c
  exact run_epoch_mono n c
