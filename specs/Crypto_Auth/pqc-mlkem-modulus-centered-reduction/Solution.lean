-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #692)

import Spec
open Autoprize

theorem solution : Statement := by
  intro x
  have h : x % 3329 < 3329 := Nat.mod_lt x (by decide)
  unfold center3329 qMlkem
  simp only [Int.ofNat_eq_natCast]
  split
  · rename_i hr
    have hr' : x % 3329 ≤ 1664 := by omega
    refine ⟨by omega, by omega, 0, by omega⟩
  · rename_i hr
    have hr' : 1664 < x % 3329 := by omega
    refine ⟨by omega, by omega, 1, by omega⟩
