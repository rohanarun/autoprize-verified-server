-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #440)

import Spec

theorem solution : Autoprize.Statement := by
  intro cur a b ha hb hca hcb hmod
  omega
