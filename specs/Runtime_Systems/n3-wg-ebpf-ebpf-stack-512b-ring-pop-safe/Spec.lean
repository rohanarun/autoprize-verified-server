namespace Autoprize

structure PEbpfStack512b2Ring where
  head : Nat
  tail : Nat

def PEbpfStack512b2Pop (r : PEbpfStack512b2Ring) : PEbpfStack512b2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfStack512b2Ring, r.head ≤ r.tail →
    (PEbpfStack512b2Pop r).head ≤ (PEbpfStack512b2Pop r).tail ∧ r.head ≤ (PEbpfStack512b2Pop r).head

end Autoprize
