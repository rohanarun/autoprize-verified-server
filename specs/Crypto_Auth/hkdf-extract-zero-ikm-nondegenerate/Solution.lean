-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: saatvik-viniak (proof #439)

import Spec

theorem solution : Autoprize.Statement := by
  intro hashLen s
  refine ⟨by simp [Autoprize.zeroIkm], ?_, ?_⟩
  · intro b hb
    simp [Autoprize.zeroIkm] at hb
    rcases hb with ⟨-, rfl⟩
    rfl
  · rintro ⟨b, hb, hb0⟩ rfl
    simp [Autoprize.zeroIkm] at hb
    rcases hb with ⟨-, rfl⟩
    exact hb0 rfl
