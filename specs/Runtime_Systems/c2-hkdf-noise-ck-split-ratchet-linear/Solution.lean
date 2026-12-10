-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1700)

import Spec
open Autoprize

namespace Autoprize

theorem ratchetGen_zero (g : Nat) : PNoiseCkSplit8RatchetGen 0 g = g := by
  simp [PNoiseCkSplit8RatchetGen]

theorem ratchetGen_succ (n g : Nat) :
    PNoiseCkSplit8RatchetGen (n + 1) g = PNoiseCkSplit8RatchetGen n (g + 1) := by
  simp [PNoiseCkSplit8RatchetGen]

theorem ratchetGen_eq : ∀ n g : Nat, PNoiseCkSplit8RatchetGen n g = g + n
  | 0, g => by
    rw [ratchetGen_zero]
    omega
  | n + 1, g => by
    rw [ratchetGen_succ, ratchetGen_eq n (g + 1)]
    omega

end Autoprize

theorem solution : Statement := by
  intro n g
  exact Autoprize.ratchetGen_eq n g
