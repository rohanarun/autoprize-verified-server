-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1391)

import Spec
open Autoprize

theorem inRange_lt (base n x : Nat) (h : PChacha20Poly13058InRange base n x) : x < base + n := by
  unfold PChacha20Poly13058InRange at h
  exact h.2

theorem inRange_ge (base n x : Nat) (h : PChacha20Poly13058InRange base n x) : base ≤ x := by
  unfold PChacha20Poly13058InRange at h
  exact h.1

theorem solution : Statement := by
  intro base n1 n2 x h1 h2
  have a := inRange_lt base n1 x h1
  have b := inRange_ge (base + n1) n2 x h2
  omega
