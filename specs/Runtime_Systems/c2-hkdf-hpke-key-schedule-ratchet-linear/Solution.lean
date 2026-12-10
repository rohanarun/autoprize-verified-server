-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1488)

import Spec
open Autoprize

theorem ratchet_gen_eq : ∀ n g : Nat, PHpkeKeySchedule8RatchetGen n g = g + n
  | 0, g => by simp [PHpkeKeySchedule8RatchetGen]
  | n + 1, g => by
    rw [PHpkeKeySchedule8RatchetGen, ratchet_gen_eq n (g + 1)]
    omega

theorem solution : Statement := by
  intro n g
  exact ratchet_gen_eq n g
