-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: tcb_dna (proof #690)

import Spec
open Autoprize

theorem ctb_or_eq_zero (a b : UInt8) : (a ||| b) = 0 ↔ a = 0 ∧ b = 0 := by
  constructor
  · intro h
    have h' := congrArg UInt8.toBitVec h
    simp only [UInt8.toBitVec_or, UInt8.toBitVec_zero] at h'
    constructor
    · apply UInt8.toBitVec_inj.mp
      apply BitVec.eq_of_getLsbD_eq
      intro i hi
      have := congrArg (fun v => BitVec.getLsbD v i) h'
      simp only [BitVec.getLsbD_or, BitVec.getLsbD_zero, Bool.or_eq_false_iff] at this
      simp [this.1]
    · apply UInt8.toBitVec_inj.mp
      apply BitVec.eq_of_getLsbD_eq
      intro i hi
      have := congrArg (fun v => BitVec.getLsbD v i) h'
      simp only [BitVec.getLsbD_or, BitVec.getLsbD_zero, Bool.or_eq_false_iff] at this
      simp [this.2]
  · rintro ⟨rfl, rfl⟩
    decide

theorem ctb_xor_eq_zero (a b : UInt8) : (a ^^^ b) = 0 ↔ a = b := by
  constructor
  · intro h
    have h' := congrArg UInt8.toBitVec h
    simp only [UInt8.toBitVec_xor, UInt8.toBitVec_zero] at h'
    apply UInt8.toBitVec_inj.mp
    apply BitVec.eq_of_getLsbD_eq
    intro i hi
    have := congrArg (fun v => BitVec.getLsbD v i) h'
    simp only [BitVec.getLsbD_xor, BitVec.getLsbD_zero] at this
    revert this
    cases a.toBitVec.getLsbD i <;> cases b.toBitVec.getLsbD i <;> simp
  · rintro rfl
    apply UInt8.toBitVec_inj.mp
    simp

theorem ctb_xorAcc (a : List UInt8) : ∀ (b : List UInt8) (acc : UInt8),
    xorAcc a b acc = 0 ↔ acc = 0 ∧ a = b := by
  induction a with
  | nil =>
    intro b acc
    cases b with
    | nil => simp [xorAcc]
    | cons y ys => simp [xorAcc]
  | cons x xs ih =>
    intro b acc
    cases b with
    | nil => simp [xorAcc]
    | cons y ys =>
      simp only [xorAcc, ih, ctb_or_eq_zero, ctb_xor_eq_zero, List.cons.injEq]
      constructor
      · rintro ⟨⟨h1, h2⟩, h3⟩; exact ⟨h1, h2, h3⟩
      · rintro ⟨h1, h2, h3⟩; exact ⟨⟨h1, h2⟩, h3⟩

theorem solution : Statement := by
  intro a b
  unfold ctEq
  simp only [Bool.and_eq_true, beq_iff_eq, ctb_xorAcc]
  constructor
  · rintro ⟨_, _, h⟩; exact h
  · rintro rfl; simp
