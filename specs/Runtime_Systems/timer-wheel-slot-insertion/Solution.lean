-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #479)

import Spec

theorem solution : Autoprize.Statement := by
  intro w now d hw
  unfold Autoprize.wheelSlot Autoprize.advanceTick
  refine ⟨Nat.mod_lt (now + d) hw, ?_⟩
  exact Nat.add_mod now d w
