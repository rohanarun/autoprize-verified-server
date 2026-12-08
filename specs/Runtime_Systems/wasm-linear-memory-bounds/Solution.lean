-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #171)

import Spec

theorem solution : Autoprize.Statement := by
  intro mem base offset width
  unfold Autoprize.checkedLoad
  constructor
  · intro out h
    split at h
    · rename_i hle
      injection h with hEq
      subst hEq
      refine ⟨hle, ?_⟩
      rw [List.length_take, List.length_drop]
      omega
    · contradiction
  · intro hgt
    split
    · omega
    · rfl
