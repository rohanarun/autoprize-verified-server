namespace Autoprize

structure PRwlockWriterExcl2Ring where
  head : Nat
  tail : Nat

def PRwlockWriterExcl2Pop (r : PRwlockWriterExcl2Ring) : PRwlockWriterExcl2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PRwlockWriterExcl2Ring, r.head ≤ r.tail →
    (PRwlockWriterExcl2Pop r).head ≤ (PRwlockWriterExcl2Pop r).tail ∧ r.head ≤ (PRwlockWriterExcl2Pop r).head

end Autoprize
