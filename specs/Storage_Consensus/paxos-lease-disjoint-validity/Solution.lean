-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: saatvik-viniak (proof #468)

import Spec

theorem solution : Autoprize.Statement := by
  intro delta l1 l2 t h hact
  obtain ⟨-, h1⟩ := hact.1
  obtain ⟨h2, -⟩ := hact.2
  omega
