-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #2053)

import Spec
open Autoprize

theorem combine_eq_unfold (c1 c2 p1 p2 : Nat)
    (h : PKyberFoTransform6Combine c1 p1 = PKyberFoTransform6Combine c2 p2) :
    c1 * 3329 + p1 = c2 * 3329 + p2 := by
  unfold PKyberFoTransform6Combine at h
  exact h

theorem combine_fst_eq (c1 c2 p1 p2 : Nat) (h1 : p1 < 3329) (h2 : p2 < 3329)
    (h : c1 * 3329 + p1 = c2 * 3329 + p2) : c1 = c2 := by
  omega

theorem combine_snd_eq (c1 c2 p1 p2 : Nat) (h1 : p1 < 3329) (h2 : p2 < 3329)
    (h : c1 * 3329 + p1 = c2 * 3329 + p2) : p1 = p2 := by
  omega

theorem solution : Statement := by
  intro c1 c2 p1 p2 h1 h2 h
  have h' := combine_eq_unfold c1 c2 p1 p2 h
  exact ⟨combine_fst_eq c1 c2 p1 p2 h1 h2 h', combine_snd_eq c1 c2 p1 p2 h1 h2 h'⟩
