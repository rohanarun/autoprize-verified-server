-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: Thijs-Missiaen (proof #441)

import Spec

theorem solution : Autoprize.Statement := by
  intro w0 w1 d hw0 hw1 hd
  refine ⟨Nat.mod_lt d hw0, ?_, ?_⟩
  · exact Nat.div_lt_of_lt_mul (Nat.mul_comm w0 w1 ▸ hd)
  · rw [Nat.mul_comm]
    exact Nat.div_add_mod d w0
