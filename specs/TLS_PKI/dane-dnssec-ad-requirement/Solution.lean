-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: daniel (proof #983)

import Spec

namespace Autoprize

theorem dane_decided (s : DNSSECStatus) (t p : Bool) (h : daneDecision s t p = true) :
    s ≠ DNSSECStatus.bogus ∧
      ((s = DNSSECStatus.secure ∧ t = true) ∨ (s = DNSSECStatus.insecure ∧ p = true)) := by
  cases s with
  | bogus =>
      simp only [daneDecision] at h
      exact absurd h (by decide)
  | secure =>
      simp only [daneDecision] at h
      exact ⟨by decide, Or.inl ⟨rfl, h⟩⟩
  | insecure =>
      simp only [daneDecision] at h
      exact ⟨by decide, Or.inr ⟨rfl, h⟩⟩

end Autoprize

theorem solution : Autoprize.Statement :=
  ⟨Autoprize.dane_decided,
   fun t1 t2 p => rfl,
   fun t p1 p2 => rfl⟩
