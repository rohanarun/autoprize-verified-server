-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #454)

import Spec
open Autoprize

theorem xorAll_append (l1 l2 : List (BitVec 64)) :
    xorAll (l1 ++ l2) = xorAll l1 ^^^ xorAll l2 := by
  induction l1 with
  | nil =>
    first
      | simp [xorAll]
      | (show xorAll l2 = 0 ^^^ xorAll l2
         grind)
  | cons b bs ih =>
    first
      | simp [xorAll, ih, BitVec.xor_assoc]
      | (show b ^^^ xorAll (bs ++ l2) = (b ^^^ xorAll bs) ^^^ xorAll l2
         rw [ih]
         grind)

theorem xorAll_cons (e : BitVec 64) (r : List (BitVec 64)) :
    xorAll (e :: r) = e ^^^ xorAll r := by
  rfl

theorem xor_cancel_lemma (L R e : BitVec 64) :
    (L ^^^ R) ^^^ (L ^^^ (e ^^^ R)) = e := by
  first
    | (ext i hi
       simp only [BitVec.getElem_xor]
       cases L[i] <;> cases R[i] <;> cases e[i] <;> rfl)
    | (ext i hi
       simp [BitVec.getElem_xor]
       cases L[i] <;> cases R[i] <;> cases e[i] <;> simp)
    | (rw [BitVec.xor_comm e R, ← BitVec.xor_assoc L R e, ← BitVec.xor_assoc,
        BitVec.xor_self, BitVec.zero_xor])
    | grind

theorem solution : Statement := by
  intro left right erased
  show xorAll (left ++ right) ^^^ xorAll (left ++ erased :: right) = erased
  rw [xorAll_append, xorAll_append, xorAll_cons]
  exact xor_cancel_lemma _ _ _
