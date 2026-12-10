-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #1431)

import Spec
open Autoprize

theorem tagInput_inj (e1 e2 a1 a2 c1 c2 : Nat)
    (h1 : a1 < 17) (h2 : a2 < 17) (h3 : c1 < 17) (h4 : c2 < 17)
    (h : (e1 * 17 + a1) * 17 + c1 = (e2 * 17 + a2) * 17 + c2) :
    e1 = e2 ∧ a1 = a2 ∧ c1 = c2 := by
  refine ⟨?_, ?_, ?_⟩ <;> omega

theorem solution : Statement := by
  intro e1 e2 a1 a2 c1 c2 h1 h2 h3 h4 h
  unfold PAscon128a3TagInput at h
  exact tagInput_inj e1 e2 a1 a2 c1 c2 h1 h2 h3 h4 h
