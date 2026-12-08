-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: LegatronX (proof #17)

import Spec

open Autoprize

private theorem mask_bit (i : Nat) (hi : i < 32) :
    (4294967295#32 : BitVec 32)[i]'hi = true := by
  have h : ∀ j : Fin 32, (4294967295#32 : BitVec 32)[j.val]'j.isLt = true := by decide
  exact h ⟨i, hi⟩

private theorem ui32_eq_of_getLsbD {x y : UInt32}
    (h : ∀ i, i < 32 → x.toBitVec.getLsbD i = y.toBitVec.getLsbD i) : x = y := by
  cases x
  cases y
  congr 1
  exact BitVec.eq_of_getLsbD_eq h

theorem solution : Statement := by
  constructor
  · intro cond a b
    cases cond <;> dsimp [ctSelect32, ctMask32]
    · apply ui32_eq_of_getLsbD
      intro i hi
      simp
    · apply ui32_eq_of_getLsbD
      intro i hi
      simp [mask_bit, hi]
  · intro cond a b
    cases cond <;> dsimp [ctSwap32, ctMask32]
    · refine Prod.ext ?_ ?_ <;> (
        apply ui32_eq_of_getLsbD
        intro i hi
        simp)
    · refine Prod.ext ?_ ?_
      · apply ui32_eq_of_getLsbD
        intro i hi
        simp [mask_bit, hi]
      · apply ui32_eq_of_getLsbD
        intro i hi
        simp [mask_bit, hi]
        cases a.toBitVec[i] <;> cases b.toBitVec[i] <;> rfl
