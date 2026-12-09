-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #492)

import Spec
open Autoprize

theorem normalizeSalt_nil_length (n : Nat) :
    (normalizeSalt n []).length = n := by
  simp [normalizeSalt]

theorem normalizeSalt_cons (n : Nat) (a : UInt8) (l : List UInt8) :
    normalizeSalt n (a :: l) = a :: l := by
  simp [normalizeSalt]

theorem normalizeSalt_nil_succ (n : Nat) :
    normalizeSalt (n + 1) [] = (0 : UInt8) :: List.replicate n 0 := by
  simp [normalizeSalt, List.replicate_succ]

theorem normalizeSalt_idem_succ (n : Nat) (salt : List UInt8) :
    normalizeSalt (n + 1) (normalizeSalt (n + 1) salt) = normalizeSalt (n + 1) salt := by
  cases salt with
  | nil => rw [normalizeSalt_nil_succ, normalizeSalt_cons]
  | cons a l => rw [normalizeSalt_cons, normalizeSalt_cons]

theorem normalizeSalt_pos_succ (n : Nat) (salt : List UInt8) :
    (normalizeSalt (n + 1) salt).length > 0 := by
  cases salt with
  | nil => rw [normalizeSalt_nil_succ]; simp
  | cons a l => rw [normalizeSalt_cons]; simp

theorem solution : Statement := by
  intro hashLen salt h
  obtain ⟨n, rfl⟩ : ∃ n, hashLen = n + 1 := ⟨hashLen - 1, by omega⟩
  exact ⟨normalizeSalt_nil_length (n + 1), normalizeSalt_idem_succ n salt,
    normalizeSalt_pos_succ n salt⟩
