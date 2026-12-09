-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: saatvik-viniak (proof #465)

import Spec

theorem solution : Autoprize.Statement := by
  intro b0 b31
  have h248 : (248 : UInt8).toNat = 248 := rfl
  have h127 : (127 : UInt8).toNat = 127 := rfl
  have h64 : (64 : UInt8).toNat = 64 := rfl
  simp only [Autoprize.clampLow, Autoprize.clampHigh, UInt8.toNat_and, UInt8.toNat_or,
    h248, h127, h64]
  refine ⟨?_, ?_, ?_⟩
  · have h := Nat.and_mod_two_pow (a := b0.toNat) (b := 248) (n := 3)
    simpa using h
  · exact Nat.right_le_or
  · have hle : b31.toNat &&& 127 ≤ 127 := Nat.and_le_right
    have hlt : b31.toNat &&& 127 < 128 := by omega
    have hlt7 : b31.toNat &&& 127 < 2 ^ 7 := hlt
    exact Nat.or_lt_two_pow (x := b31.toNat &&& 127) (y := 64) (n := 7) hlt7 (by decide)
