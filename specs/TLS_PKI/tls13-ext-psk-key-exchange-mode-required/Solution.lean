-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #735)

import Spec
open Autoprize

theorem solution : Statement := by
  intro offered cModes sModes m
  refine ⟨?_, ?_⟩
  · intro h
    unfold negotiatePsk at h
    cases offered with
    | false => simp at h
    | true =>
      simp only [ite_true] at h
      have h1 := List.find?_some h
      have h2 := List.mem_of_find?_eq_some h
      refine ⟨rfl, ?_, h2⟩
      simpa using h1
  · intro hc
    subst hc
    unfold negotiatePsk
    cases offered with
    | false => rfl
    | true =>
      simp only [ite_true]
      rw [List.find?_eq_none]
      intro x _
      simp
