-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1794)

import Spec
open Autoprize

theorem ratchet_gen_zero (g : Nat) : PTls13HandshakeSecret8RatchetGen 0 g = g := by
  simp [PTls13HandshakeSecret8RatchetGen]

theorem ratchet_gen_succ (n g : Nat) :
    PTls13HandshakeSecret8RatchetGen (n + 1) g = PTls13HandshakeSecret8RatchetGen n (g + 1) := by
  simp [PTls13HandshakeSecret8RatchetGen]

theorem ratchet_gen (n : Nat) : ∀ g : Nat, PTls13HandshakeSecret8RatchetGen n g = g + n := by
  induction n with
  | zero =>
    intro g
    rw [ratchet_gen_zero]
    omega
  | succ k ih =>
    intro g
    rw [ratchet_gen_succ, ih (g + 1)]
    omega

theorem solution : Statement := by
  intro n g
  exact ratchet_gen n g
