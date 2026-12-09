namespace Autoprize

structure PStructConcCancel1Ring where
  head : Nat
  tail : Nat

def PStructConcCancel1Push (r : PStructConcCancel1Ring) : PStructConcCancel1Ring :=
  if r.tail - r.head < 256 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PStructConcCancel1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 256 →
    (PStructConcCancel1Push r).head ≤ (PStructConcCancel1Push r).tail ∧
    (PStructConcCancel1Push r).tail - (PStructConcCancel1Push r).head ≤ 256

end Autoprize
