-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1565)

import Spec
open Autoprize

theorem combine_inj (c1 c2 p1 p2 : Nat) (h1 : p1 < 257) (h2 : p2 < 257)
    (h : c1 * 257 + p1 = c2 * 257 + p2) : c1 = c2 ∧ p1 = p2 := by
  constructor <;> omega

theorem solution : Statement := by
  intro c1 c2 p1 p2 h1 h2 h
  unfold PBikeL16Combine at h
  exact combine_inj c1 c2 p1 p2 h1 h2 h
