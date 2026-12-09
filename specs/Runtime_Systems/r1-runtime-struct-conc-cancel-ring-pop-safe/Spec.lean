namespace Autoprize

structure PStructConcCancel2Ring where
  head : Nat
  tail : Nat

def PStructConcCancel2Pop (r : PStructConcCancel2Ring) : PStructConcCancel2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PStructConcCancel2Ring, r.head ≤ r.tail →
    (PStructConcCancel2Pop r).head ≤ (PStructConcCancel2Pop r).tail ∧ r.head ≤ (PStructConcCancel2Pop r).head

end Autoprize
