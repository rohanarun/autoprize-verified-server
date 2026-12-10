-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1389)

import Spec
open Autoprize

theorem tagInput_expand (e a c : Nat) :
    PAes128Ccm83TagInput e a c = e * 117 + a * 9 + c := by
  unfold PAes128Ccm83TagInput
  omega

theorem solution : Statement := by
  intro e1 e2 a1 a2 c1 c2 ha1 ha2 hc1 hc2 h
  rw [tagInput_expand, tagInput_expand] at h
  have hc : c1 = c2 := by omega
  have ha : a1 = a2 := by omega
  have he : e1 = e2 := by omega
  exact ⟨he, ha, hc⟩
