-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1721)

import Spec
open Autoprize

theorem ratchet_gen_eq : ∀ n g : Nat, PNoiseIkpsk2Mix8RatchetGen n g = g + n
  | 0, g => by simp [PNoiseIkpsk2Mix8RatchetGen]
  | n + 1, g => by
    rw [PNoiseIkpsk2Mix8RatchetGen, ratchet_gen_eq n (g + 1)]
    omega

theorem solution : Statement := by
  intro n g
  exact ratchet_gen_eq n g
