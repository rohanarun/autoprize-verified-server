namespace Autoprize

structure PRwlockWriterExcl1Ring where
  head : Nat
  tail : Nat

def PRwlockWriterExcl1Push (r : PRwlockWriterExcl1Ring) : PRwlockWriterExcl1Ring :=
  if r.tail - r.head < 64 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PRwlockWriterExcl1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 64 →
    (PRwlockWriterExcl1Push r).head ≤ (PRwlockWriterExcl1Push r).tail ∧
    (PRwlockWriterExcl1Push r).tail - (PRwlockWriterExcl1Push r).head ≤ 64

end Autoprize
