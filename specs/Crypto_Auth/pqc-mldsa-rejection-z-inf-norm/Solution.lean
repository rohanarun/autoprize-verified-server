-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #558)

import Spec
open Autoprize

theorem check_iff (B : Int) (cs : List Int) :
    checkInfBound B cs = true ↔ ∀ c ∈ cs, -B < c ∧ c < B := by
  induction cs with
  | nil => simp [checkInfBound]
  | cons c cs ih => simp [checkInfBound, ih]

theorem check_mono (B1 B2 : Int) (cs : List Int) (hle : B1 ≤ B2)
    (h : checkInfBound B1 cs = true) : checkInfBound B2 cs = true := by
  rw [check_iff] at h ⊢
  intro c hc
  have h1 := h c hc
  omega

theorem solution : Statement := by
  intro B1 B2 cs
  exact ⟨check_iff B1 cs, fun hle h => check_mono B1 B2 cs hle h⟩
