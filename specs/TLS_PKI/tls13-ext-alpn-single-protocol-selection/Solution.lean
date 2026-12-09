-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: saatvik-viniak (proof #466)

import Spec

theorem solution : Autoprize.Statement := by
  intro sAlpn cAlpn p h
  have hmem : p ∈ sAlpn := List.mem_of_find?_eq_some h
  have hcond := List.find?_some h
  simp only [Bool.and_eq_true] at hcond
  refine ⟨?_, hmem, List.contains_iff_mem.mp hcond.2⟩
  intro hp
  subst hp
  simp at hcond
