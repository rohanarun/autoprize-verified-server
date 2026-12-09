-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #432)

import Spec
open Autoprize

theorem alignUp_core (off a : Nat) (ha : a > 0) :
    (a * ((off + a - 1) / a)) % a = 0 ∧
    off ≤ a * ((off + a - 1) / a) ∧
    a * ((off + a - 1) / a) < off + a := by
  have h1 := Nat.div_add_mod (off + a - 1) a
  have h2 := Nat.mod_lt (off + a - 1) ha
  generalize (off + a - 1) / a = q at h1 ⊢
  generalize (off + a - 1) % a = r at h1 h2
  refine ⟨by simp [Nat.mul_mod_right, Nat.mul_mod_left], ?_⟩
  generalize a * q = m at h1 ⊢
  omega

theorem solution : Statement := by
  intro off a ha
  unfold alignUp
  rw [Nat.mul_comm ((off + a - 1) / a) a]
  exact alignUp_core off a ha
