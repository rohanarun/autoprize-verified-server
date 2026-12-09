namespace Autoprize

structure PEbpfPktBounds2Ring where
  head : Nat
  tail : Nat

def PEbpfPktBounds2Pop (r : PEbpfPktBounds2Ring) : PEbpfPktBounds2Ring :=
  if r.head < r.tail then { r with head := r.head + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfPktBounds2Ring, r.head ≤ r.tail →
    (PEbpfPktBounds2Pop r).head ≤ (PEbpfPktBounds2Pop r).tail ∧ r.head ≤ (PEbpfPktBounds2Pop r).head

end Autoprize
