-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #462)

import Spec

theorem solution : Autoprize.Statement := by
  intro t ht
  unfold Autoprize.ValidOccupancy Autoprize.mergedKeyCount
  omega
