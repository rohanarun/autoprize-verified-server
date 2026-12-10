-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1814)

import Spec
open Autoprize

theorem combine_div (c p : Nat) (hp : p < 3329) : PMlKem10246Combine c p / 3329 = c := by
  unfold PMlKem10246Combine
  first
  | omega
  | grind

theorem combine_mod (c p : Nat) (hp : p < 3329) : PMlKem10246Combine c p % 3329 = p := by
  unfold PMlKem10246Combine
  first
  | omega
  | grind

theorem solution : Statement := by
  intro c1 c2 p1 p2 h1 h2 h
  constructor
  · rw [← combine_div c1 p1 h1, ← combine_div c2 p2 h2, h]
  · rw [← combine_mod c1 p1 h1, ← combine_mod c2 p2 h2, h]
