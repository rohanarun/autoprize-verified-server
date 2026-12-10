-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1826)

import Spec
open Autoprize

theorem combine_div (c p : Nat) (hp : p < 32768) :
    (c * 32768 + p) / 32768 = c := by
  omega

theorem combine_mod (c p : Nat) (hp : p < 32768) :
    (c * 32768 + p) % 32768 = p := by
  omega

theorem solution : Statement := by
  intro c1 c2 p1 p2 h1 h2 h
  unfold PFrodokem6406Combine at h
  constructor
  · have e1 := combine_div c1 p1 h1
    have e2 := combine_div c2 p2 h2
    rw [h] at e1
    omega
  · have e1 := combine_mod c1 p1 h1
    have e2 := combine_mod c2 p2 h2
    rw [h] at e1
    omega
