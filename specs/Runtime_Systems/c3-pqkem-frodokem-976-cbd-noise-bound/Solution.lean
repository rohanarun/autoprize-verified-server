-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1582)

import Spec
open Autoprize

theorem noise_sum_le (e1 e2 bound : Nat) (h1 : e1 ≤ bound) (h2 : e2 ≤ bound) :
    PFrodokem9763NoiseSum e1 e2 ≤ 2 * bound := by
  unfold PFrodokem9763NoiseSum
  omega

theorem noise_sum_scaled_le (e1 e2 bound : Nat) (h1 : e1 ≤ bound) (h2 : e2 ≤ bound) :
    PFrodokem9763NoiseSum e1 e2 * 10 ≤ 2 * 10 * bound := by
  unfold PFrodokem9763NoiseSum
  omega

theorem solution : Statement := by
  intro e1 e2 bound h1 h2
  exact ⟨noise_sum_le e1 e2 bound h1 h2, noise_sum_scaled_le e1 e2 bound h1 h2⟩
