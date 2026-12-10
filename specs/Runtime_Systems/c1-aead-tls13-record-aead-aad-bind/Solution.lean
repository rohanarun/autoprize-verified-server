-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1469)

import Spec
open Autoprize

theorem tag_input_expand (e a c : Nat) :
    PTls13RecordAead3TagInput e a c = e * 221 + a * 17 + c := by
  unfold PTls13RecordAead3TagInput
  omega

theorem tag_input_injective (e1 e2 a1 a2 c1 c2 : Nat)
    (ha1 : a1 < 13) (ha2 : a2 < 13) (hc1 : c1 < 17) (hc2 : c2 < 17)
    (h : e1 * 221 + a1 * 17 + c1 = e2 * 221 + a2 * 17 + c2) :
    e1 = e2 ∧ a1 = a2 ∧ c1 = c2 := by
  omega

theorem solution : Statement := by
  intro e1 e2 a1 a2 c1 c2 ha1 ha2 hc1 hc2 h
  rw [tag_input_expand, tag_input_expand] at h
  exact tag_input_injective e1 e2 a1 a2 c1 c2 ha1 ha2 hc1 hc2 h
