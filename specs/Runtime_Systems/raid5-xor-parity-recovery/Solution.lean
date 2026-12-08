-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: thijsmissiaen (proof #164)

import Spec

open Autoprize

private theorem uint8_xor_cancel_right (a b : UInt8) : (a ^^^ b) ^^^ b = a := by
  rw [UInt8.xor_assoc, UInt8.xor_self, UInt8.xor_zero]

private theorem uint8_xor_cancel_left (a b c : UInt8) : (a ^^^ b) ^^^ (a ^^^ c) = b ^^^ c := by
  rw [UInt8.xor_assoc, ← UInt8.xor_assoc b a c, UInt8.xor_comm b a, UInt8.xor_assoc a b c]
  rw [← UInt8.xor_assoc a a (b ^^^ c), UInt8.xor_self, UInt8.zero_xor]

theorem solution : Autoprize.Statement := by
  intro stripe i lost h
  induction stripe generalizing i with
  | nil => simp at h
  | cons b bs ih =>
    cases i with
    | zero =>
      simp at h
      subst h
      simp [xorAll, removeAt, uint8_xor_cancel_right]
    | succ j =>
      simp at h
      simp only [xorAll, removeAt]
      rw [uint8_xor_cancel_left]
      exact ih j h

#print axioms solution
