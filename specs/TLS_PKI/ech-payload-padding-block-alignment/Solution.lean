-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #464)

import Spec

theorem solution : Autoprize.Statement := by
  intro n m
  unfold Autoprize.echPaddedLen
  refine ⟨by omega, by omega, by omega, ?_⟩
  intro h
  rw [h]
