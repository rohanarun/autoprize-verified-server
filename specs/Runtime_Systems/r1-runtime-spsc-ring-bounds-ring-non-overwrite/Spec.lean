namespace Autoprize

structure PSpscRingBounds1Ring where
  head : Nat
  tail : Nat

def PSpscRingBounds1Push (r : PSpscRingBounds1Ring) : PSpscRingBounds1Ring :=
  if r.tail - r.head < 1024 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PSpscRingBounds1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1024 →
    (PSpscRingBounds1Push r).head ≤ (PSpscRingBounds1Push r).tail ∧
    (PSpscRingBounds1Push r).tail - (PSpscRingBounds1Push r).head ≤ 1024

end Autoprize
