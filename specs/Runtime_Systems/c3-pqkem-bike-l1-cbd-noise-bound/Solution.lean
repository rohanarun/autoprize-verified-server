-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1808)

import Spec
open Autoprize

theorem noise_sum_le (e1 e2 bound : Nat) (h1 : e1 ≤ bound) (h2 : e2 ≤ bound) :
    PBikeL13NoiseSum e1 e2 ≤ 2 * bound := by
  unfold PBikeL13NoiseSum
  omega

theorem noise_sum_double_le (e1 e2 bound : Nat) (h1 : e1 ≤ bound) (h2 : e2 ≤ bound) :
    PBikeL13NoiseSum e1 e2 * 2 ≤ 2 * 2 * bound := by
  unfold PBikeL13NoiseSum
  omega

theorem solution : Statement := by
  intro e1 e2 bound h1 h2
  exact ⟨noise_sum_le e1 e2 bound h1 h2, noise_sum_double_le e1 e2 bound h1 h2⟩
