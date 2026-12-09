-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #478)

import Spec

theorem solution : Autoprize.Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro a b r; unfold Autoprize.mergeGC; exact Nat.max_comm _ _
  · intro a b c r; unfold Autoprize.mergeGC; exact Nat.max_assoc _ _ _
  · intro a r; unfold Autoprize.mergeGC; exact Nat.max_self _
