-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #834)

import Spec
open Autoprize

theorem add_part (x y : Nat) (a b : RegInterval)
    (ha : inInterval x a) (hb : inInterval y b) :
    inInterval (x + y) (addIntervals a b) := by
  unfold inInterval at ha hb
  obtain ⟨h1, h2⟩ := ha
  obtain ⟨h3, h4⟩ := hb
  unfold inInterval addIntervals
  constructor
  · show a.umin + b.umin ≤ x + y
    omega
  · show x + y ≤ a.umax + b.umax
    omega

theorem clamp_part (x cap : Nat) (a : RegInterval)
    (ha : inInterval x a) :
    inInterval (min x cap) (clampUpper a cap) := by
  unfold inInterval at ha
  obtain ⟨h1, h2⟩ := ha
  unfold inInterval clampUpper
  constructor
  · show min a.umin cap ≤ min x cap
    omega
  · show min x cap ≤ min a.umax cap
    omega

theorem solution : Statement :=
  ⟨fun x y a b ha hb => add_part x y a b ha hb,
   fun x cap a ha => clamp_part x cap a ha⟩
