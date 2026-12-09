-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #969)

import Spec

theorem solution : Autoprize.Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro op
    cases op <;> rfl
  · rfl
  · intro b db d h
    rw [Autoprize.deltaApplicable] at h
    rw [Bool.and_eq_true] at h
    obtain ⟨h1, h2⟩ := h
    exact ⟨beq_iff_eq.mp h1, of_decide_eq_true h2⟩
