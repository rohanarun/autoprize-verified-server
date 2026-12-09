-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #716)

import Spec
open Autoprize

theorem solution : Statement := by
  intro k now reqScope h
  simp only [authorizeKey, Bool.and_eq_true, Bool.not_eq_true', decide_eq_true_eq,
    List.contains_iff_mem] at h
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  exact ⟨h1, h2, h3⟩
