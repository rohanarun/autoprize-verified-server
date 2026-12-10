-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1506)

import Spec
open Autoprize

theorem inRange_upper (base len x : Nat) (h : PQuic1rttAead8InRange base len x) : x < base + len := by
  unfold PQuic1rttAead8InRange at h
  exact h.2

theorem inRange_lower (base len x : Nat) (h : PQuic1rttAead8InRange base len x) : base ≤ x := by
  unfold PQuic1rttAead8InRange at h
  exact h.1

theorem solution : Statement := by
  intro base n1 n2 x h1 h2
  have a := inRange_upper base n1 x h1
  have b := inRange_lower (base + n1) n2 x h2
  omega
