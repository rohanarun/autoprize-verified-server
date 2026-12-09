namespace Autoprize

structure PEbpfPktBounds1Ring where
  head : Nat
  tail : Nat

def PEbpfPktBounds1Push (r : PEbpfPktBounds1Ring) : PEbpfPktBounds1Ring :=
  if r.tail - r.head < 1500 then { r with tail := r.tail + 1 } else r

def Statement : Prop :=
  ∀ r : PEbpfPktBounds1Ring, r.head ≤ r.tail → r.tail - r.head ≤ 1500 →
    (PEbpfPktBounds1Push r).head ≤ (PEbpfPktBounds1Push r).tail ∧
    (PEbpfPktBounds1Push r).tail - (PEbpfPktBounds1Push r).head ≤ 1500

end Autoprize
