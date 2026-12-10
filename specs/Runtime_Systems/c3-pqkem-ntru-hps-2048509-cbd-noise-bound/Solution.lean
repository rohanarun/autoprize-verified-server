-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1891)

import Spec
open Autoprize

theorem noiseSum_le (e1 e2 bound : Nat) (h1 : e1 ≤ bound) (h2 : e2 ≤ bound) :
    PNtruHps20485093NoiseSum e1 e2 ≤ 2 * bound := by
  unfold PNtruHps20485093NoiseSum
  omega

theorem noiseSum_mul_le (e1 e2 bound : Nat) (h1 : e1 ≤ bound) (h2 : e2 ≤ bound) :
    PNtruHps20485093NoiseSum e1 e2 * 3 ≤ 2 * 3 * bound := by
  unfold PNtruHps20485093NoiseSum
  omega

theorem solution : Statement := by
  intro e1 e2 bound h1 h2
  exact ⟨noiseSum_le e1 e2 bound h1 h2, noiseSum_mul_le e1 e2 bound h1 h2⟩
