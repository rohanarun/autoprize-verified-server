-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1790)

import Spec
open Autoprize

theorem noiseSum_le (e1 e2 bound : Nat) (h1 : e1 ≤ bound) (h2 : e2 ≤ bound) :
    PHpkePqCombiner3NoiseSum e1 e2 ≤ 2 * bound := by
  unfold PHpkePqCombiner3NoiseSum
  omega

theorem noiseSum_scaled_le (e1 e2 bound : Nat) (h1 : e1 ≤ bound) (h2 : e2 ≤ bound) :
    PHpkePqCombiner3NoiseSum e1 e2 * 4 ≤ 2 * 4 * bound := by
  unfold PHpkePqCombiner3NoiseSum
  omega

theorem solution : Statement := by
  intro e1 e2 bound h1 h2
  exact ⟨noiseSum_le e1 e2 bound h1 h2, noiseSum_scaled_le e1 e2 bound h1 h2⟩
