namespace Autoprize

structure PEbpfStack512b1Ring where
  head : Nat
  tail : Nat

def PEbpfStack512b1Push (r : PEbpfStack512b1Ring) : PEbpfStack512b1Ring :=
  if r.tail - r.head < 512 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfStack512b1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 512 →
    (PEbpfStack512b1Push r).head ≤ (PEbpfStack512b1Push r).tail ∧
    (PEbpfStack512b1Push r).tail - (PEbpfStack512b1Push r).head ≤ 512

end Autoprize
