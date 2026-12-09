-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #482)

import Spec

theorem solution : Autoprize.Statement := by
  intro qPrep maxAcc b a ha hb
  induction qPrep with
  | nil => contradiction
  | cons x xs ih =>
    simp only [Autoprize.maxOver]
    rcases List.mem_cons.mp ha with rfl | hmem
    · exact Nat.le_trans hb (Nat.le_max_left _ _)
    · exact Nat.le_trans (ih hmem) (Nat.le_max_right _ _)
