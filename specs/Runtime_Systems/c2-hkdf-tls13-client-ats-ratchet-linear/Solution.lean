-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1764)

import Spec
open Autoprize

theorem ratchet_zero (g : Nat) : PTls13ClientAts8RatchetGen 0 g = g := rfl

theorem ratchet_succ (n g : Nat) :
    PTls13ClientAts8RatchetGen (n + 1) g = PTls13ClientAts8RatchetGen n (g + 1) := rfl

theorem ratchet_gen (n : Nat) : ∀ g : Nat, PTls13ClientAts8RatchetGen n g = g + n := by
  induction n with
  | zero =>
    intro g
    rw [ratchet_zero]
    omega
  | succ k ih =>
    intro g
    rw [ratchet_succ, ih (g + 1)]
    omega

theorem solution : Statement := by
  intro n g
  exact ratchet_gen n g
