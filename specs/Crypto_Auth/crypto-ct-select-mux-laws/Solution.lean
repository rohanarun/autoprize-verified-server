-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #550)

import Spec
open Autoprize

theorem ctSel_idem (mask a : UInt8) : ctSelect mask a a = a := by
  unfold ctSelect
  apply UInt8.toBitVec_inj.mp
  simp only [UInt8.toBitVec_or, UInt8.toBitVec_and, UInt8.toBitVec_not]
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  simp only [BitVec.getLsbD_or, BitVec.getLsbD_and, BitVec.getLsbD_not]
  cases a.toBitVec.getLsbD i <;> cases mask.toBitVec.getLsbD i <;> simp [hi]

theorem ctSel_swap (mask a b : UInt8) : ctSelect (~~~mask) a b = ctSelect mask b a := by
  unfold ctSelect
  apply UInt8.toBitVec_inj.mp
  simp only [UInt8.toBitVec_or, UInt8.toBitVec_and, UInt8.toBitVec_not]
  apply BitVec.eq_of_getLsbD_eq
  intro i hi
  simp only [BitVec.getLsbD_or, BitVec.getLsbD_and, BitVec.getLsbD_not]
  cases a.toBitVec.getLsbD i <;> cases b.toBitVec.getLsbD i <;>
    cases mask.toBitVec.getLsbD i <;> simp [hi]

theorem ctSel_and_ff : ∀ a : UInt8, a &&& 0xff = a := by decide
theorem ctSel_and_00 : ∀ a : UInt8, a &&& 0x00 = 0 := by decide
theorem ctSel_or_00 : ∀ a : UInt8, a ||| 0x00 = a := by decide
theorem ctSel_00_or : ∀ a : UInt8, 0x00 ||| a = a := by decide
theorem ctSel_not_ff : (~~~(0xff : UInt8)) = 0x00 := by decide
theorem ctSel_not_00 : (~~~(0x00 : UInt8)) = 0xff := by decide

theorem ctSel_ff (a b : UInt8) : ctSelect 0xff a b = a := by
  unfold ctSelect
  rw [ctSel_not_ff, ctSel_and_ff, ctSel_and_00, ctSel_or_00]

theorem ctSel_00 (a b : UInt8) : ctSelect 0x00 a b = b := by
  unfold ctSelect
  rw [ctSel_not_00, ctSel_and_ff, ctSel_and_00, ctSel_00_or]

theorem solution : Statement := by
  intro mask a b
  exact ⟨ctSel_ff a b, ctSel_00 a b, ctSel_idem mask a, ctSel_swap mask a b⟩
