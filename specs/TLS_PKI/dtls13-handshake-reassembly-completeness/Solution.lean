-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #1000)

import Spec

namespace Autoprize

theorem covers_zero (totalLen : Nat) (frags : List FragSpan) (h : 0 < totalLen)
    (hc : allCovered totalLen frags) :
    ∃ f ∈ frags, f.fragOffset = 0 ∧ 0 < f.fragLen := by
  obtain ⟨f, hf, hcov⟩ := hc 0 h
  simp only [spanCovers] at hcov
  exact ⟨f, hf, by omega, by omega⟩

end Autoprize

theorem solution : Autoprize.Statement := fun totalLen frags h hc =>
  Autoprize.covers_zero totalLen frags h hc
