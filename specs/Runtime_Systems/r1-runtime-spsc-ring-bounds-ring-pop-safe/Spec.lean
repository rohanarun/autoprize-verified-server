namespace Autoprize

structure PSpscRingBounds2Ring where
  head : Nat
  tail : Nat

def PSpscRingBounds2Pop (r : PSpscRingBounds2Ring) : PSpscRingBounds2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PSpscRingBounds2Ring, r.head ≤ r.tail →
    (PSpscRingBounds2Pop r).head ≤ (PSpscRingBounds2Pop r).tail ∧ r.head ≤ (PSpscRingBounds2Pop r).head

end Autoprize
