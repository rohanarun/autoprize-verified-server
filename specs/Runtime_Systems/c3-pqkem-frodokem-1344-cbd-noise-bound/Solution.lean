-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1828)

import Spec
open Autoprize

theorem noise_sum_le (e1 e2 bound : Nat) (h1 : e1 ≤ bound) (h2 : e2 ≤ bound) :
    e1 + e2 ≤ 2 * bound := by
  omega

theorem noise_sum_scaled_le (e1 e2 bound : Nat) (h1 : e1 ≤ bound) (h2 : e2 ≤ bound) :
    (e1 + e2) * 12 ≤ 2 * 12 * bound := by
  omega

theorem solution : Statement := by
  intro e1 e2 bound h1 h2
  unfold PFrodokem13443NoiseSum
  exact ⟨noise_sum_le e1 e2 bound h1 h2, noise_sum_scaled_le e1 e2 bound h1 h2⟩
