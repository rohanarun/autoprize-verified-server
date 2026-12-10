-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1815)

import Spec
open Autoprize

theorem ratchet_gen_add : ∀ n g : Nat, PTls13ServerAts8RatchetGen n g = g + n := by
  intro n
  induction n with
  | zero =>
    intro g
    simp only [PTls13ServerAts8RatchetGen] <;> omega
  | succ k ih =>
    intro g
    have h1 : PTls13ServerAts8RatchetGen (k + 1) g = PTls13ServerAts8RatchetGen k (g + 1) := by
      simp only [PTls13ServerAts8RatchetGen]
    rw [h1, ih (g + 1)]
    omega

theorem solution : Statement := by
  intro n g
  exact ratchet_gen_add n g
