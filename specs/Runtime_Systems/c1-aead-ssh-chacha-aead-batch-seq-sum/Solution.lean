-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1467)

import Spec
open Autoprize

theorem inRange_lt (base n1 x : Nat) (h : PSshChachaAead8InRange base n1 x) : x < base + n1 := by
  unfold PSshChachaAead8InRange at h
  omega

theorem not_inRange_of_lt (lo n2 x : Nat) (h : x < lo) : ¬ PSshChachaAead8InRange lo n2 x := by
  unfold PSshChachaAead8InRange
  omega

theorem solution : Statement := by
  intro base n1 n2 x h1
  exact not_inRange_of_lt (base + n1) n2 x (inRange_lt base n1 x h1)
