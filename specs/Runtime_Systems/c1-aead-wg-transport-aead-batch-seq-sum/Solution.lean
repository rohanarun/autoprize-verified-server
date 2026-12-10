-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1487)

import Spec
open Autoprize

theorem inRange_lt (base len x : Nat) (h : PWgTransportAead8InRange base len x) : x < base + len := by
  unfold PWgTransportAead8InRange at h
  exact h.2

theorem inRange_ge (base len x : Nat) (h : PWgTransportAead8InRange base len x) : base ≤ x := by
  unfold PWgTransportAead8InRange at h
  exact h.1

theorem solution : Statement := by
  intro base n1 n2 x h1 h2
  have a := inRange_lt base n1 x h1
  have b := inRange_ge (base + n1) n2 x h2
  omega
