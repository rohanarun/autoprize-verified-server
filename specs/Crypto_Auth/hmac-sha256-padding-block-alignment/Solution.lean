-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #467)

import Spec

theorem solution : Autoprize.Statement := by
  intro len
  unfold Autoprize.sha256PaddedLen Autoprize.sha256ZeroBytes
  omega
