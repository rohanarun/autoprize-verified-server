-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #764)

import Spec
open Autoprize

theorem lookup_zero (st dyn : List Nat) : hpackLookup st dyn 0 = none := by
  simp [hpackLookup]

theorem lookup_static (st dyn : List Nat) (e idx : Nat)
    (h1 : 1 <= idx) (h2 : idx <= staticSize) :
    hpackLookup st (e :: dyn) idx = hpackLookup st dyn idx := by
  have h0 : idx ≠ 0 := by omega
  unfold hpackLookup
  rw [if_neg h0, if_pos h2, if_neg h0, if_pos h2]

theorem lookup_new (st dyn : List Nat) (e : Nat) :
    hpackLookup st (e :: dyn) (staticSize + 1) = some e := by
  simp [hpackLookup, staticSize]

theorem lookup_shift (st dyn : List Nat) (e idx : Nat)
    (h : staticSize + 1 <= idx) :
    hpackLookup st (e :: dyn) (idx + 1) = hpackLookup st dyn idx := by
  have h0 : idx ≠ 0 := by omega
  have h0' : idx + 1 ≠ 0 := by omega
  have h1 : ¬ idx <= staticSize := by omega
  have h1' : ¬ idx + 1 <= staticSize := by omega
  have h2 : idx + 1 - staticSize - 1 = (idx - staticSize - 1) + 1 := by omega
  unfold hpackLookup
  rw [if_neg h0', if_neg h1', if_neg h0, if_neg h1, h2]
  simp

theorem solution : Statement :=
  ⟨lookup_zero, lookup_static, lookup_new, lookup_shift⟩
