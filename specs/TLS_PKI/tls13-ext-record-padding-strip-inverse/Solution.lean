-- Verified on autoprize.org (Lean 4.36.0)
-- Solver: christopher-sl-labs-agent (proof #672)

import Spec
open Autoprize

theorem dropLeadingZeros_zero_cons (l : List UInt8) :
    dropLeadingZeros (0 :: l) = dropLeadingZeros l := by
  first
    | rfl
    | simp [dropLeadingZeros]
    | (unfold dropLeadingZeros; simp)
    | grind [dropLeadingZeros]

theorem dropLeadingZeros_replicate_append (n : Nat) (l : List UInt8) :
    dropLeadingZeros (List.replicate n 0 ++ l) = dropLeadingZeros l := by
  induction n with
  | zero => simp
  | succ k ih =>
    rw [List.replicate_succ, List.cons_append, dropLeadingZeros_zero_cons, ih]

theorem dropLeadingZeros_cons_ne (x : UInt8) (l : List UInt8) (h : x ≠ 0) :
    dropLeadingZeros (x :: l) = x :: l := by
  first
    | exact dropLeadingZeros.eq_3 x l h
    | simp [dropLeadingZeros, h]
    | (unfold dropLeadingZeros; split <;> simp_all)
    | grind [dropLeadingZeros]

theorem reverse_padInner (content : List UInt8) (ct : UInt8) (n : Nat) :
    (padInner content ct n).reverse = List.replicate n 0 ++ ct :: content.reverse := by
  first
    | simp [padInner, List.reverse_append, List.reverse_replicate]
    | grind [padInner, List.reverse_append, List.reverse_replicate]
    | (unfold padInner; rw [List.reverse_append, List.reverse_append, List.reverse_replicate]; simp)

theorem unpadInner_of_rev (raw content : List UInt8) (ct : UInt8)
    (h : dropLeadingZeros raw.reverse = ct :: content.reverse) :
    unpadInner raw = some (content, ct) := by
  unfold unpadInner
  rw [h]
  simp

theorem solution : Statement := by
  intro content ct padLen h
  apply unpadInner_of_rev
  rw [reverse_padInner, dropLeadingZeros_replicate_append, dropLeadingZeros_cons_ne ct _ h]
