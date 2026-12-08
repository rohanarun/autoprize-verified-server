-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: kosters (proof #26)

import Spec

theorem solution : Autoprize.Statement := by
  unfold Autoprize.Statement Autoprize.barrettReduce
    Autoprize.mlkemQ Autoprize.barrettV Autoprize.twoPow25 Autoprize.twoPow26
  intro a hlo hhi
  dsimp only
  omega
