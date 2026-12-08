-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #140)

import Spec
open Autoprize

theorem accept_late (now serial certNotAfter : Nat) (st : Option Staple)
    (hc : now > certNotAfter) :
    acceptStapledCert now serial certNotAfter st = false := by
  unfold acceptStapledCert
  simp only [if_pos hc]

theorem accept_none (now serial certNotAfter : Nat)
    (hc : ¬ now > certNotAfter) :
    acceptStapledCert now serial certNotAfter none = false := by
  unfold acceptStapledCert
  simp only [if_neg hc]
  try rfl

theorem accept_some (now serial certNotAfter : Nat) (s : Staple)
    (hc : ¬ now > certNotAfter) :
    acceptStapledCert now serial certNotAfter (some s) =
      (decide (s.serial = serial) && s.sigValid && decide (now ≤ s.nextUpdate) &&
        decide (s.status = .good)) := by
  unfold acceptStapledCert
  simp only [if_neg hc]
  try rfl

theorem accept_time (now serial certNotAfter : Nat) (st : Option Staple)
    (h : acceptStapledCert now serial certNotAfter st = true) : now ≤ certNotAfter := by
  by_cases hc : now > certNotAfter
  · rw [accept_late now serial certNotAfter st hc] at h
    exact absurd h (by decide)
  · omega

theorem accept_staple (now serial certNotAfter : Nat) (st : Option Staple)
    (h : acceptStapledCert now serial certNotAfter st = true) :
    ∃ s, st = some s ∧ s.serial = serial ∧ s.sigValid = true ∧ now ≤ s.nextUpdate ∧
      s.status = .good := by
  by_cases hc : now > certNotAfter
  · rw [accept_late now serial certNotAfter st hc] at h
    exact absurd h (by decide)
  · cases st with
    | none =>
      rw [accept_none now serial certNotAfter hc] at h
      exact absurd h (by decide)
    | some s =>
      rw [accept_some now serial certNotAfter s hc] at h
      simp only [Bool.and_eq_true, decide_eq_true_eq] at h
      obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
      exact ⟨s, rfl, h1, h2, h3, h4⟩

theorem solution : Statement := by
  intro now serial certNotAfter st h
  exact ⟨accept_time now serial certNotAfter st h, accept_staple now serial certNotAfter st h⟩
