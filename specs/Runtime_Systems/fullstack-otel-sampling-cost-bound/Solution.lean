-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #871)

import Spec
open Autoprize

theorem step_inv (m : Nat) (acc : List SpanRec) (sp : SpanRec)
    (h1 : acc.length ≤ m) (h2 : ∀ x, x ∈ acc → x.sampled = true) :
    (stepExport m acc sp).length ≤ m ∧
      ∀ x, x ∈ stepExport m acc sp → x.sampled = true := by
  unfold stepExport
  by_cases h : (sp.sampled && decide (acc.length < m)) = true
  · rw [if_pos h]
    simp at h
    refine ⟨?_, ?_⟩
    · simp
      omega
    · intro x hx
      simp at hx
      rcases hx with hx | hx
      · rw [hx]; exact h.1
      · exact h2 x hx
  · rw [if_neg h]
    exact ⟨h1, h2⟩

theorem fold_inv (m : Nat) (spans : List SpanRec) : ∀ (acc : List SpanRec),
    acc.length ≤ m → (∀ x, x ∈ acc → x.sampled = true) →
    (spans.foldl (stepExport m) acc).length ≤ m ∧
      ∀ x, x ∈ spans.foldl (stepExport m) acc → x.sampled = true := by
  induction spans with
  | nil => intro acc h1 h2; exact ⟨h1, h2⟩
  | cons sp rest ih =>
    intro acc h1 h2
    have hs := step_inv m acc sp h1 h2
    simp only [List.foldl_cons]
    exact ih (stepExport m acc sp) hs.1 hs.2

theorem solution : Statement := by
  intro m spans
  exact fold_inv m spans [] (by simp) (by simp)
