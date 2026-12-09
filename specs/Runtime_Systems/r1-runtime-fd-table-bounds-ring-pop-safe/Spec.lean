namespace Autoprize

structure PFdTableBounds2Ring where
  head : Nat
  tail : Nat

def PFdTableBounds2Pop (r : PFdTableBounds2Ring) : PFdTableBounds2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PFdTableBounds2Ring, r.head ≤ r.tail →
    (PFdTableBounds2Pop r).head ≤ (PFdTableBounds2Pop r).tail ∧ r.head ≤ (PFdTableBounds2Pop r).head

end Autoprize
