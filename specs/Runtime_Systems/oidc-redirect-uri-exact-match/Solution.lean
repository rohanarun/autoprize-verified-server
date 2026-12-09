-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #714)

import Spec
open Autoprize

theorem solution : Statement := by
  refine ⟨?_, ?_⟩
  · intro registered reqUri
    simp [allowRedirect]
  · intro base extra hne
    unfold allowRedirect
    rw [decide_eq_false_iff_not]
    intro hmem
    rw [List.mem_singleton] at hmem
    have h := congrArg List.length hmem
    rw [List.length_append] at h
    have : extra.length = 0 := by omega
    exact hne (List.length_eq_zero_iff.mp this)
