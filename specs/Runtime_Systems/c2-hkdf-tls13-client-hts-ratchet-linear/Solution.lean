-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1604)

import Spec
open Autoprize

theorem ratchet_gen_eq : ∀ n g : Nat, PTls13ClientHts8RatchetGen n g = g + n
  | 0, g => by simp [PTls13ClientHts8RatchetGen]
  | n + 1, g => by
    simp only [PTls13ClientHts8RatchetGen]
    rw [ratchet_gen_eq n (g + 1)]
    omega

theorem solution : Statement := by
  intro n g
  exact ratchet_gen_eq n g
