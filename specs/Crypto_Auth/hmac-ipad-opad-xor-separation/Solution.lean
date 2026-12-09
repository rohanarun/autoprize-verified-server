-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #500)

import Spec
open Autoprize

theorem pad_byte_ne (b : UInt8) : b ^^^ (0x36 : UInt8) ≠ b ^^^ (0x5c : UInt8) := by
  intro h
  first
  | (simp at h)
  | bv_decide
  | (have h2 := congrArg UInt8.toBitVec h
     simp at h2 <;> bv_decide)
  | (have h2 := congrArg UInt8.toBitVec h
     simp at h2 <;> grind)
  | (have h2 : (b ^^^ (0x36 : UInt8)) ^^^ b = (b ^^^ (0x5c : UInt8)) ^^^ b := by rw [h]
     simp [UInt8.xor_comm b, UInt8.xor_assoc, UInt8.xor_self, UInt8.xor_zero] at h2)
  | grind

theorem pad_xor_value : ipadByte ^^^ opadByte = (0x6a : UInt8) := by
  first
  | decide
  | rfl
  | (unfold ipadByte opadByte; decide)

theorem xor_lists_ne (k : List UInt8) (hk : k.length > 0) :
    xorWithByte k ipadByte ≠ xorWithByte k opadByte := by
  intro heq
  cases k with
  | nil => simp at hk
  | cons b t =>
    simp only [xorWithByte, List.map_cons, List.cons.injEq] at heq
    exact pad_byte_ne b heq.1

theorem solution : Statement := by
  refine ⟨pad_xor_value, ?_⟩
  intro k hk
  exact xor_lists_ne k hk
