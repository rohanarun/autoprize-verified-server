-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #918)

import Spec
open Autoprize

theorem cover_zero (i : Nat) (fs : List Frag) : ∀ (start : Nat), contiguousFrom start fs →
    (i < start ∨ start + sumLens fs ≤ i) → coverCount i fs = 0 := by
  induction fs with
  | nil =>
    intro start _ _
    rfl
  | cons f fs ih =>
    intro start h hi
    obtain ⟨h1, h2, h3⟩ := h
    simp only [sumLens] at hi
    have e : coverCount i fs = 0 := ih (start + f.len) h3 (by omega)
    simp only [coverCount]
    rw [e]
    split <;> omega

theorem cover_one (i : Nat) (fs : List Frag) : ∀ (start : Nat), contiguousFrom start fs →
    start ≤ i → i < start + sumLens fs → coverCount i fs = 1 := by
  induction fs with
  | nil =>
    intro start _ ha hb
    simp only [sumLens] at hb
    omega
  | cons f fs ih =>
    intro start h ha hb
    obtain ⟨h1, h2, h3⟩ := h
    simp only [sumLens] at hb
    simp only [coverCount]
    by_cases c : i < start + f.len
    · have e : coverCount i fs = 0 := cover_zero i fs (start + f.len) h3 (Or.inl c)
      rw [e]
      split <;> omega
    · have e : coverCount i fs = 1 := ih (start + f.len) h3 (by omega) (by omega)
      rw [e]
      split <;> omega

theorem solution : Statement := by
  intro fs start i h
  constructor
  · intro hi
    exact cover_one i fs start h hi.1 hi.2
  · intro hi
    exact cover_zero i fs start h hi
