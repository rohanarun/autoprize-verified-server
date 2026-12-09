namespace Autoprize

structure PFdTableBounds1Ring where
  head : Nat
  tail : Nat

def PFdTableBounds1Push (r : PFdTableBounds1Ring) : PFdTableBounds1Ring :=
  if r.tail - r.head < 1024 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PFdTableBounds1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1024 →
    (PFdTableBounds1Push r).head ≤ (PFdTableBounds1Push r).tail ∧
    (PFdTableBounds1Push r).tail - (PFdTableBounds1Push r).head ≤ 1024

end Autoprize
