-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #842)

import Spec
open Autoprize

theorem allow_sound (sc : Scheme) (p : Nat) (h : allowFetch sc p = true) :
    (sc = .http ∧ p = 80) ∨ (sc = .https ∧ p = 443) := by
  cases sc <;> first
    | (simp_all [allowFetch]; done)
    | (simp [allowFetch] at h; omega)
    | (simp [allowFetch] at h ⊢; omega)
    | (revert h; simp [allowFetch])

theorem internal_ports_rejected (sc : Scheme) :
    allowFetch sc 22 = false ∧ allowFetch sc 6379 = false ∧ allowFetch sc 2375 = false := by
  cases sc <;> first
    | decide
    | (simp [allowFetch]; done)
    | rfl
    | exact ⟨rfl, rfl, rfl⟩

theorem nonhttp_rejected (p : Nat) :
    allowFetch .fileUri p = false ∧ allowFetch .gopher p = false ∧ allowFetch .dict p = false := by
  first
    | exact ⟨rfl, rfl, rfl⟩
    | (simp [allowFetch]; done)

theorem solution : Statement := by
  refine ⟨?_, ?_, ?_⟩
  · intro sc p h
    exact allow_sound sc p h
  · intro sc
    exact internal_ports_rejected sc
  · intro p
    exact nonhttp_rejected p
