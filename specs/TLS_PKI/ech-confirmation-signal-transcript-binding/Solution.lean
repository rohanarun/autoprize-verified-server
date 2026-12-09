-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: saatvik-viniak (proof #469)

import Spec

theorem solution : Autoprize.Statement := by
  intro r conf hr hconf
  have ht : (r.take 24).length = 24 := by simp [hr]
  refine ⟨by simp [Autoprize.setLast8, ht, hconf], ?_⟩
  unfold Autoprize.zeroLast8 Autoprize.setLast8
  rw [List.take_left' ht]
