-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1822)

import Spec
open Autoprize

theorem combine_mod (c p : Nat) (hp : p < 65536) :
    (c * 65536 + p) % 65536 = p := by
  omega

theorem combine_div (c p : Nat) (hp : p < 65536) :
    (c * 65536 + p) / 65536 = c := by
  omega

theorem combine_fst (c1 c2 p1 p2 : Nat) (h1 : p1 < 65536) (h2 : p2 < 65536)
    (h : c1 * 65536 + p1 = c2 * 65536 + p2) : c1 = c2 := by
  have e1 := combine_div c1 p1 h1
  have e2 := combine_div c2 p2 h2
  rw [h] at e1
  rw [← e1, e2]

theorem combine_snd (c1 c2 p1 p2 : Nat) (h1 : p1 < 65536) (h2 : p2 < 65536)
    (h : c1 * 65536 + p1 = c2 * 65536 + p2) : p1 = p2 := by
  have m1 := combine_mod c1 p1 h1
  have m2 := combine_mod c2 p2 h2
  rw [h] at m1
  rw [← m1, m2]

theorem solution : Statement := by
  intro c1 c2 p1 p2 h1 h2 h
  unfold PFrodokem13446Combine at h
  exact ⟨combine_fst c1 c2 p1 p2 h1 h2 h, combine_snd c1 c2 p1 p2 h1 h2 h⟩
