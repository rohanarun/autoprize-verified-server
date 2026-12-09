-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #535)

import Spec
open Autoprize

theorem verify_none (hrrC : List UInt8) :
    verifyCh2Cookie hrrC none = false := by
  rfl

theorem verify_nil (c : List UInt8) :
    verifyCh2Cookie [] (some c) = false := by
  simp [verifyCh2Cookie]

theorem verify_cons (a : UInt8) (l c : List UInt8) :
    verifyCh2Cookie (a :: l) (some c) = (c == a :: l) := by
  simp [verifyCh2Cookie]

theorem verify_some_eq (hrrC c : List UInt8)
    (h : verifyCh2Cookie hrrC (some c) = true) : c = hrrC := by
  cases hrrC with
  | nil =>
    rw [verify_nil] at h
    exact absurd h (by decide)
  | cons a l =>
    rw [verify_cons] at h
    first
      | exact beq_iff_eq.mp h
      | exact eq_of_beq h
      | simpa using h

theorem verify_some_nonempty (hrrC c : List UInt8)
    (h : verifyCh2Cookie hrrC (some c) = true) : hrrC.length > 0 := by
  cases hrrC with
  | nil =>
    rw [verify_nil] at h
    exact absurd h (by decide)
  | cons a l =>
    simp

theorem solution : Statement := by
  intro hrrC ch2C h
  cases ch2C with
  | none =>
    exact absurd (h.symm.trans (verify_none hrrC)) (by decide)
  | some c =>
    exact ⟨congrArg some (verify_some_eq hrrC c h), verify_some_nonempty hrrC c h⟩
